-- Reconstruída a partir dos statements registrados no histórico remoto do
-- Supabase (versão 20260803005547). Esta migração foi aplicada por outra
-- sessão/agente e não tinha arquivo no repositório; o SQL abaixo é cópia
-- fiel do que o banco registrou, trazido para cá apenas para reconciliar o
-- histórico (OPS-01). Nenhuma lógica foi alterada.

-- Backend-only access for the administrative review UI.
--
-- The research schema remains unavailable to anon/authenticated. It must be
-- added manually to the Data API exposed schemas after this migration is
-- approved; only service_role receives privileges below.

begin;

grant usage on schema research to service_role;

grant select on table
  research.batches,
  research.saint_candidates,
  research.ecclesiastical_import_rows,
  research.saint_revision_drafts,
  research.saint_reviews
to service_role;

grant update on table
  research.saint_candidates,
  research.ecclesiastical_import_rows,
  research.saint_revision_drafts,
  research.saint_reviews
to service_role;

-- The invoker functions below write only to these published tables.
grant select, insert, update on table
  public.saints,
  public.ecclesiastical_jurisdictions,
  public.ecclesiastical_sites
to service_role;

grant usage, select on all sequences in schema public to service_role;

revoke all on schema research from anon, authenticated;
revoke all on all tables in schema research from anon, authenticated;
revoke all on all sequences in schema research from anon, authenticated;

create or replace view research.admin_batch_overview
with (security_invoker = true)
as
select
  batch.id,
  batch.slug,
  batch.dataset,
  batch.title,
  batch.scope_description,
  batch.sequence_order,
  batch.status,
  batch.target_count,
  batch.source_strategy,
  batch.started_at,
  batch.completed_at,
  case batch.dataset
    when 'saints' then (
      select count(*)
      from research.saint_candidates as candidate
      where candidate.batch_id = batch.id
    )
    when 'ecclesiastical_jurisdictions' then (
      select count(*)
      from research.ecclesiastical_import_rows as import_row
      where import_row.batch_id = batch.id
    )
    else 0
  end as item_count
from research.batches as batch;

create or replace view research.admin_revision_draft_overview
with (security_invoker = true)
as
select
  draft.id,
  draft.saint_id,
  draft.batch_id,
  draft.field_name,
  draft.proposed_value,
  draft.rationale,
  draft.status,
  saint.name as saint_name,
  case draft.field_name
    when 'name' then to_jsonb(saint.name)
    when 'birth_year' then to_jsonb(saint.birth_year)
    when 'death_year' then to_jsonb(saint.death_year)
    when 'birth_place' then to_jsonb(saint.birth_place)
    when 'death_place' then to_jsonb(saint.death_place)
    when 'short_description' then to_jsonb(saint.short_description)
    when 'biography' then to_jsonb(saint.biography)
    when 'feast_day' then to_jsonb(saint.feast_day)
    when 'canonization_year' then to_jsonb(saint.canonization_year)
    when 'canonization_note' then to_jsonb(saint.canonization_note)
    when 'patron_of' then to_jsonb(saint.patron_of)
    when 'religious_order' then to_jsonb(saint.religious_order)
    when 'category' then to_jsonb(saint.category)
    when 'famous_quote' then to_jsonb(saint.famous_quote)
    when 'historical_importance' then to_jsonb(saint.historical_importance)
    when 'image_url' then to_jsonb(saint.image_url)
    when 'birth_year_note' then to_jsonb(saint.birth_year_note)
    when 'death_year_note' then to_jsonb(saint.death_year_note)
    else null::jsonb
  end as current_value
from research.saint_revision_drafts as draft
join public.saints as saint
  on saint.id = draft.saint_id;

revoke all on research.admin_batch_overview from public, anon, authenticated;
revoke all on research.admin_revision_draft_overview from public, anon, authenticated;
grant select on research.admin_batch_overview to service_role;
grant select on research.admin_revision_draft_overview to service_role;

create or replace function research.admin_promote_saint_candidate(
  p_candidate_id bigint,
  p_payload jsonb,
  p_proposed_name text,
  p_source_url text
)
returns bigint
language plpgsql
security invoker
set search_path = ''
as $function$
declare
  candidate research.saint_candidates%rowtype;
  saint_id bigint;
  saint_name text;
  saint_slug text;
begin
  select *
  into candidate
  from research.saint_candidates
  where id = p_candidate_id
  for update;

  if not found then
    raise exception 'Candidato % não encontrado.', p_candidate_id;
  end if;

  if candidate.status not in ('raw', 'normalized') then
    raise exception 'Somente candidatos raw/normalized podem ser publicados (status atual: %).', candidate.status;
  end if;

  if p_payload is null or jsonb_typeof(p_payload) <> 'object' then
    raise exception 'O payload do candidato deve ser um objeto JSON.';
  end if;

  saint_name := nullif(trim(coalesce(p_proposed_name, p_payload->>'name')), '');
  if saint_name is null then
    raise exception 'O nome do santo é obrigatório.';
  end if;

  if nullif(trim(p_source_url), '') is null then
    raise exception 'A URL da fonte é obrigatória.';
  end if;

  saint_slug := nullif(trim(p_payload->>'slug'), '');
  if saint_slug is null then
    saint_slug := regexp_replace(
      public.normalize_catalog_text(saint_name),
      ' ',
      '-',
      'g'
    );
  end if;

  if saint_slug !~ '^[a-z0-9]+(?:-[a-z0-9]+)*$' then
    raise exception 'Slug inválido: %.', saint_slug;
  end if;

  if exists (select 1 from public.saints where slug = saint_slug) then
    raise exception 'O slug % já pertence a um santo publicado. Verifique duplicidade ou edite o slug.', saint_slug;
  end if;

  insert into public.saints (
    name,
    birth_year,
    death_year,
    birth_place,
    death_place,
    short_description,
    biography,
    feast_day,
    canonization_year,
    patron_of,
    image_url,
    religious_order,
    category,
    famous_quote,
    canonization_note,
    historical_importance,
    sources,
    birth_year_note,
    death_year_note,
    slug,
    is_published
  )
  values (
    saint_name,
    nullif(p_payload->>'birth_year', '')::integer,
    nullif(p_payload->>'death_year', '')::integer,
    nullif(trim(p_payload->>'birth_place'), ''),
    nullif(trim(p_payload->>'death_place'), ''),
    nullif(trim(p_payload->>'short_description'), ''),
    nullif(trim(p_payload->>'biography'), ''),
    nullif(trim(p_payload->>'feast_day'), ''),
    nullif(p_payload->>'canonization_year', '')::integer,
    nullif(trim(p_payload->>'patron_of'), ''),
    nullif(trim(p_payload->>'image_url'), ''),
    nullif(trim(p_payload->>'religious_order'), ''),
    nullif(trim(p_payload->>'category'), ''),
    nullif(trim(p_payload->>'famous_quote'), ''),
    nullif(trim(p_payload->>'canonization_note'), ''),
    nullif(trim(p_payload->>'historical_importance'), ''),
    nullif(trim(p_payload->>'sources'), ''),
    nullif(trim(p_payload->>'birth_year_note'), ''),
    nullif(trim(p_payload->>'death_year_note'), ''),
    saint_slug,
    true
  )
  returning id into saint_id;

  update research.saint_candidates
  set
    proposed_name = saint_name,
    source_url = trim(p_source_url),
    payload = jsonb_set(p_payload, '{name}', to_jsonb(saint_name), true),
    status = 'promoted',
    linked_saint_id = saint_id,
    updated_at = now()
  where id = candidate.id;

  return saint_id;
end
$function$;

create or replace function research.admin_promote_saint_candidates(
  p_candidate_ids bigint[]
)
returns bigint[]
language plpgsql
security invoker
set search_path = ''
as $function$
declare
  candidate research.saint_candidates%rowtype;
  candidate_id bigint;
  promoted_id bigint;
  promoted_ids bigint[] := '{}'::bigint[];
begin
  if coalesce(cardinality(p_candidate_ids), 0) = 0 then
    raise exception 'Selecione ao menos um candidato.';
  end if;

  if cardinality(p_candidate_ids) > 50 then
    raise exception 'A promoção em lote aceita no máximo 50 candidatos.';
  end if;

  for candidate_id in
    select distinct selected_id
    from unnest(p_candidate_ids) as selected(selected_id)
    order by selected_id
  loop
    select *
    into candidate
    from research.saint_candidates
    where id = candidate_id;

    if not found then
      raise exception 'Candidato % não encontrado.', candidate_id;
    end if;

    promoted_id := research.admin_promote_saint_candidate(
      candidate.id,
      candidate.payload,
      candidate.proposed_name,
      candidate.source_url
    );
    promoted_ids := array_append(promoted_ids, promoted_id);
  end loop;

  return promoted_ids;
end
$function$;

create or replace function research.admin_promote_ecclesiastical_row(
  p_row_id bigint,
  p_source_record_key text,
  p_raw_name text,
  p_canonical_type text,
  p_parent_source_record_key text,
  p_country_code text,
  p_address_text text,
  p_latitude double precision,
  p_longitude double precision,
  p_payload jsonb
)
returns bigint
language plpgsql
security invoker
set search_path = ''
as $function$
declare
  import_row research.ecclesiastical_import_rows%rowtype;
  public_id bigint;
  jurisdiction_id bigint;
  public_name text;
  public_slug text;
  public_country_code text;
  public_canonical_type text;
begin
  select *
  into import_row
  from research.ecclesiastical_import_rows
  where id = p_row_id
  for update;

  if not found then
    raise exception 'Linha % não encontrada.', p_row_id;
  end if;

  if import_row.status not in ('raw', 'normalized', 'geocoded', 'validated') then
    raise exception 'A linha não pode ser publicada no status %.', import_row.status;
  end if;

  if p_payload is null or jsonb_typeof(p_payload) <> 'object' then
    raise exception 'O payload da linha deve ser um objeto JSON.';
  end if;

  public_name := nullif(trim(coalesce(p_payload->>'name', p_raw_name)), '');
  public_slug := nullif(trim(p_payload->>'slug'), '');
  public_country_code := upper(nullif(trim(coalesce(p_payload->>'country_code', p_country_code)), ''));

  if public_name is null or public_slug is null then
    raise exception 'Nome e slug são obrigatórios para publicação.';
  end if;

  if public_slug !~ '^[a-z0-9]+(?:-[a-z0-9]+)*$' then
    raise exception 'Slug inválido: %.', public_slug;
  end if;

  if public_country_code is not null and public_country_code !~ '^[A-Z]{2}$' then
    raise exception 'Código de país inválido: %.', public_country_code;
  end if;

  if import_row.entity_scope = 'jurisdiction' then
    public_canonical_type := nullif(trim(coalesce(
      p_payload->>'canonical_type',
      p_canonical_type
    )), '');

    if public_canonical_type is null then
      raise exception 'Tipo canônico é obrigatório para uma jurisdição.';
    end if;

    insert into public.ecclesiastical_jurisdictions (
      slug,
      name,
      canonical_type,
      tradition,
      church_sui_iuris,
      country_code,
      status,
      erected_year,
      suppressed_year,
      description,
      official_url,
      primary_source_id,
      is_published
    )
    values (
      public_slug,
      public_name,
      public_canonical_type,
      coalesce(nullif(p_payload->>'tradition', ''), 'latin'),
      nullif(trim(p_payload->>'church_sui_iuris'), ''),
      public_country_code,
      coalesce(nullif(p_payload->>'status', ''), 'active'),
      nullif(p_payload->>'erected_year', '')::integer,
      nullif(p_payload->>'suppressed_year', '')::integer,
      nullif(trim(p_payload->>'description'), ''),
      nullif(trim(p_payload->>'official_url'), ''),
      nullif(p_payload->>'primary_source_id', '')::bigint,
      coalesce(nullif(p_payload->>'is_published', '')::boolean, true)
    )
    returning id into public_id;

    update research.ecclesiastical_import_rows
    set
      source_record_key = trim(p_source_record_key),
      raw_name = trim(p_raw_name),
      canonical_type = public_canonical_type,
      parent_source_record_key = nullif(trim(p_parent_source_record_key), ''),
      country_code = public_country_code,
      address_text = nullif(trim(p_address_text), ''),
      latitude = p_latitude,
      longitude = p_longitude,
      payload = p_payload,
      status = 'promoted',
      promoted_jurisdiction_id = public_id,
      promoted_site_id = null,
      updated_at = now()
    where id = import_row.id;
  elsif import_row.entity_scope = 'site' then
    jurisdiction_id := nullif(p_payload->>'jurisdiction_id', '')::bigint;

    if jurisdiction_id is null and nullif(trim(p_parent_source_record_key), '') is not null then
      select parent.promoted_jurisdiction_id
      into jurisdiction_id
      from research.ecclesiastical_import_rows as parent
      where parent.batch_id = import_row.batch_id
        and parent.source_record_key = trim(p_parent_source_record_key)
        and parent.promoted_jurisdiction_id is not null
      order by parent.id
      limit 1;
    end if;

    if jurisdiction_id is null then
      raise exception 'Informe jurisdiction_id ou uma chave de origem pai já promovida.';
    end if;

    if p_latitude is null or p_longitude is null then
      raise exception 'Latitude e longitude são obrigatórias para um local.';
    end if;

    if public_country_code is null then
      raise exception 'Código de país é obrigatório para um local.';
    end if;

    insert into public.ecclesiastical_sites (
      jurisdiction_id,
      slug,
      name,
      site_type,
      address,
      locality,
      admin_area,
      country_code,
      location,
      min_zoom,
      display_rank,
      valid_from_year,
      valid_to_year,
      official_url,
      location_accuracy,
      primary_source_id,
      is_primary,
      is_published
    )
    values (
      jurisdiction_id,
      public_slug,
      public_name,
      nullif(trim(p_payload->>'site_type'), ''),
      coalesce(nullif(trim(p_payload->>'address'), ''), nullif(trim(p_address_text), '')),
      nullif(trim(p_payload->>'locality'), ''),
      nullif(trim(p_payload->>'admin_area'), ''),
      public_country_code,
      extensions.st_point(p_longitude, p_latitude)::extensions.geography,
      coalesce(nullif(p_payload->>'min_zoom', '')::real, 8),
      coalesce(nullif(p_payload->>'display_rank', '')::smallint, 100),
      nullif(p_payload->>'valid_from_year', '')::integer,
      nullif(p_payload->>'valid_to_year', '')::integer,
      nullif(trim(p_payload->>'official_url'), ''),
      coalesce(nullif(p_payload->>'location_accuracy', ''), 'exact'),
      nullif(p_payload->>'primary_source_id', '')::bigint,
      coalesce(nullif(p_payload->>'is_primary', '')::boolean, false),
      coalesce(nullif(p_payload->>'is_published', '')::boolean, true)
    )
    returning id into public_id;

    update research.ecclesiastical_import_rows
    set
      source_record_key = trim(p_source_record_key),
      raw_name = trim(p_raw_name),
      canonical_type = nullif(trim(p_canonical_type), ''),
      parent_source_record_key = nullif(trim(p_parent_source_record_key), ''),
      country_code = public_country_code,
      address_text = nullif(trim(p_address_text), ''),
      latitude = p_latitude,
      longitude = p_longitude,
      payload = p_payload,
      status = 'promoted',
      promoted_jurisdiction_id = null,
      promoted_site_id = public_id,
      updated_at = now()
    where id = import_row.id;
  else
    raise exception 'Escopo de entidade inválido: %.', import_row.entity_scope;
  end if;

  return public_id;
end
$function$;

create or replace function research.admin_review_saint_draft(
  p_draft_id bigint,
  p_decision text
)
returns void
language plpgsql
security invoker
set search_path = ''
as $function$
declare
  draft research.saint_revision_drafts%rowtype;
  integer_value integer;
  text_value text;
begin
  select *
  into draft
  from research.saint_revision_drafts
  where id = p_draft_id
  for update;

  if not found then
    raise exception 'Rascunho % não encontrado.', p_draft_id;
  end if;

  if draft.status not in ('draft', 'researched') then
    raise exception 'O rascunho não pode ser revisado no status %.', draft.status;
  end if;

  if p_decision = 'reject' then
    update research.saint_revision_drafts
    set status = 'rejected', updated_at = now()
    where id = draft.id;
    return;
  end if;

  if p_decision <> 'accept' then
    raise exception 'Decisão inválida: %.', p_decision;
  end if;

  if draft.field_name in ('birth_year', 'death_year', 'canonization_year') then
    integer_value := nullif(draft.proposed_value #>> '{}', '')::integer;
    execute format(
      'update public.saints set %I = $1 where id = $2',
      draft.field_name
    )
    using integer_value, draft.saint_id;
  elsif draft.field_name in (
    'name',
    'birth_place',
    'death_place',
    'short_description',
    'biography',
    'feast_day',
    'canonization_note',
    'patron_of',
    'religious_order',
    'category',
    'famous_quote',
    'historical_importance',
    'image_url',
    'birth_year_note',
    'death_year_note'
  ) then
    text_value := draft.proposed_value #>> '{}';
    execute format(
      'update public.saints set %I = $1 where id = $2',
      draft.field_name
    )
    using text_value, draft.saint_id;
  else
    raise exception 'Campo de revisão não permitido: %.', draft.field_name;
  end if;

  if not found then
    raise exception 'Santo % não encontrado.', draft.saint_id;
  end if;

  update research.saint_revision_drafts
  set status = 'promoted', updated_at = now()
  where id = draft.id;
end
$function$;

revoke execute on function research.admin_promote_saint_candidate(bigint, jsonb, text, text)
  from public, anon, authenticated;
revoke execute on function research.admin_promote_saint_candidates(bigint[])
  from public, anon, authenticated;
revoke execute on function research.admin_promote_ecclesiastical_row(
  bigint, text, text, text, text, text, text, double precision, double precision, jsonb
) from public, anon, authenticated;
revoke execute on function research.admin_review_saint_draft(bigint, text)
  from public, anon, authenticated;

grant execute on function research.admin_promote_saint_candidate(bigint, jsonb, text, text)
  to service_role;
grant execute on function research.admin_promote_saint_candidates(bigint[])
  to service_role;
grant execute on function research.admin_promote_ecclesiastical_row(
  bigint, text, text, text, text, text, text, double precision, double precision, jsonb
) to service_role;
grant execute on function research.admin_review_saint_draft(bigint, text)
  to service_role;

comment on view research.admin_batch_overview is
  'Resumo paginável de batches para o backend administrativo.';
comment on view research.admin_revision_draft_overview is
  'Diff de rascunhos de santos, disponível somente ao backend com service role.';
comment on function research.admin_promote_saint_candidate(bigint, jsonb, text, text) is
  'Promove um candidato para public.saints e atualiza staging atomicamente.';
comment on function research.admin_promote_ecclesiastical_row(
  bigint, text, text, text, text, text, text, double precision, double precision, jsonb
) is
  'Promove uma linha de staging para a tabela pública correspondente atomicamente.';
comment on function research.admin_review_saint_draft(bigint, text) is
  'Aceita/rejeita um diff de santo; a aceitação atualiza o campo público permitido.';

commit;
