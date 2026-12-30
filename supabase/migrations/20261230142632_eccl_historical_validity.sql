-- Corrige a exibição histórica da camada eclesiástica (HIST-01 da auditoria
-- do Codex).
--
-- Problema: a RPC ecclesiastical_points_in_view tratava
-- `jurisdiction.erected_year IS NULL` como "existe em qualquer ano". Como 647
-- das 963 circunscrições publicadas vêm de um cadastro mundial ATUAL, sem ano
-- de ereção confirmado, elas apareciam no mapa em qualquer ano selecionado —
-- inclusive no ano 0 e na Idade Média. Para um site sobre a história da
-- Igreja, isso mostra arquidioceses modernas como se fossem apostólicas, o
-- que fere o núcleo do produto e a regra editorial de não afirmar o que não
-- está documentado.
--
-- Decisão (sem inventar datas): uma jurisdição sem erected_year confirmado é
-- tratada como contemporânea e só aparece a partir de um ANO-PISO prudente
-- (1900). Isso reconhece que o registro é atual, sem afirmar uma data de
-- ereção específica. A Santa Sé (canonical_type = 'holy_see') é a única
-- exceção: ela antecede os registros e continua visível em qualquer ano.
--
-- Quando o ano de ereção estiver confirmado (316 circunscrições hoje, e as
-- paróquias brasileiras, todas com data), a entidade aparece a partir do seu
-- próprio erected_year, como antes. Promover uma entidade para datação
-- confirmada é só preencher erected_year com fonte — nenhuma mudança nesta
-- função é necessária para isso.

begin;

create or replace function public.ecclesiastical_points_in_view(
  min_long double precision,
  min_lat double precision,
  max_long double precision,
  max_lat double precision,
  map_zoom double precision,
  selected_year integer default null::integer
)
returns table(
  id bigint,
  name text,
  site_type text,
  canonical_type text,
  jurisdiction_name text,
  latitude double precision,
  longitude double precision,
  address text,
  locality text,
  country_code text,
  official_url text,
  min_zoom real
)
language sql
stable
set search_path to ''
as $function$
  select
    site.id,
    site.name,
    site.site_type,
    jurisdiction.canonical_type,
    jurisdiction.name as jurisdiction_name,
    extensions.st_y(site.location::extensions.geometry) as latitude,
    extensions.st_x(site.location::extensions.geometry) as longitude,
    site.address,
    site.locality,
    site.country_code,
    coalesce(site.official_url, jurisdiction.official_url) as official_url,
    site.min_zoom
  from public.ecclesiastical_sites as site
  join public.ecclesiastical_jurisdictions as jurisdiction
    on jurisdiction.id = site.jurisdiction_id
  where site.is_published
    and jurisdiction.is_published
    and site.min_zoom <= map_zoom::real
    and (
      selected_year is null
      or (
        (site.valid_from_year is null or site.valid_from_year <= selected_year)
        and (site.valid_to_year is null or site.valid_to_year >= selected_year)
        and (
          -- Ano de ereção confirmado: aparece a partir dele.
          jurisdiction.erected_year <= selected_year
          -- Sem ano confirmado: a Santa Sé sempre; as demais só a partir do
          -- ano-piso contemporâneo (1900), nunca em anos históricos.
          or (
            jurisdiction.erected_year is null
            and (
              jurisdiction.canonical_type = 'holy_see'
              or selected_year >= 1900
            )
          )
        )
        and (
          jurisdiction.suppressed_year is null
          or jurisdiction.suppressed_year >= selected_year
        )
      )
    )
    and site.location::extensions.geometry operator(extensions.&&)
      extensions.st_setsrid(
        extensions.st_makebox2d(
          extensions.st_point(min_long, min_lat),
          extensions.st_point(max_long, max_lat)
        ),
        4326
      )
  order by site.display_rank, site.min_zoom, site.name
  limit 750
$function$;

commit;
