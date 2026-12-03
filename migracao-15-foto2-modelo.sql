-- BAÚ DE ACHADINHOS — migração 15: marcador "Foto 2 é com modelo"
-- Rodar no Supabase > SQL Editor > New query > Run ANTES de dar o push do site.
--
-- Para que serve:
--   • A vitrine mostra a tarja "Peça real" para indicar a foto da peça de verdade.
--   • Quando a Foto 2 é gerada COM MODELO (IA), não faz sentido dizer "peça real"
--     em cima de uma modelo. Esta coluna marca essas peças e o site esconde a tarja.
--   • Peças fotografadas sozinhas (sem modelo) continuam com a tarja "Peça real".
--
-- Seguro: coluna nova com padrão false. Nenhuma peça existente é alterada.

alter table public.pecas
  add column if not exists foto2_modelo boolean not null default false;

notify pgrst, 'reload schema';

-- -------------------------------------------------------------------
-- OPCIONAL — marcar de uma vez peças ANTIGAS que já estão com modelo.
-- Como o banco não sabe quais são (isso não era gravado antes), use UMA
-- das opções abaixo, SÓ se quiser (senão, basta reeditar+salvar cada peça
-- de modelo uma vez, que o site passa a esconder a tarja nela).
--
-- (a) marcar por categoria (ex.: se TODA a sua moda/acessórios usa modelo):
--     update public.pecas set foto2_modelo = true
--       where categoria in ('moda','acessorios')
--         and coalesce(foto2,'') <> '' and foto2 <> coalesce(foto1,'');
--
-- (b) marcar peças específicas pelos códigos:
--     update public.pecas set foto2_modelo = true
--       where codigo in ('MOI000059','MOI000060');
-- -------------------------------------------------------------------

-- Conferência (opcional):
-- select categoria, foto2_modelo, count(*) from public.pecas group by 1,2 order by 1,2;
