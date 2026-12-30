-- Restringe o bucket público de avatares (SEC-03 da auditoria do Codex).
--
-- Antes desta migração, o bucket `avatars` tinha file_size_limit e
-- allowed_mime_types nulos: qualquer usuário autenticado podia enviar um
-- arquivo de qualquer tamanho e de qualquer tipo pelo caminho de avatar
-- (inclusive SVG/HTML, que — por o bucket ser público — poderiam ser
-- servidos e executados no navegador de quem abrisse a URL, um vetor de
-- XSS armazenado).
--
-- Aqui definimos no servidor o limite de tamanho e a lista de tipos MIME
-- permitidos. O Supabase Storage passa a rejeitar o upload que violar
-- qualquer um dos dois, independentemente do que o cliente faça — esta é a
-- defesa real; a validação no frontend (components/ProfileModal.tsx) é só
-- conveniência de UX.
--
-- Tipos permitidos: apenas imagens rasterizadas comuns. SVG fica de fora
-- de propósito (conteúdo ativo). Limite: 2 MB, suficiente para uma foto de
-- perfil.

begin;

update storage.buckets
set
  file_size_limit = 2097152, -- 2 MiB
  allowed_mime_types = array['image/jpeg', 'image/png', 'image/webp']
where id = 'avatars';

commit;
