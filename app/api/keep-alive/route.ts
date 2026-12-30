import { NextResponse, type NextRequest } from "next/server";
import { supabase } from "@/lib/supabase";

// Mantém o projeto Supabase acordado.
//
// No plano gratuito do Supabase, um projeto sem atividade por vários dias
// entra em hibernação e passa a recusar conexões — o que deixa o mapa, a
// linha do tempo e os painéis vazios para quem visita o site. Este endpoint
// faz uma leitura mínima (uma linha, sem payload) que conta como atividade
// e evita a hibernação. É acionado pelo cron da Vercel (ver vercel.json),
// uma vez por dia, bem dentro da janela de inatividade que dispara a
// hibernação.
//
// Executa sempre no servidor, nunca em cache.
export const dynamic = "force-dynamic";
export const runtime = "nodejs";

export async function GET(request: NextRequest) {
  // O cron da Vercel envia Authorization: Bearer <CRON_SECRET>. Quando o
  // segredo está configurado, exigimos que ele confira — assim o endpoint
  // não pode ser abusado como um proxy de carga contra o banco. Se o
  // segredo não estiver configurado, seguimos (o ping é inofensivo), mas
  // registramos para que fique evidente que falta proteger a rota.
  const cronSecret = process.env.CRON_SECRET;
  const authHeader = request.headers.get("authorization");

  if (cronSecret && authHeader !== `Bearer ${cronSecret}`) {
    return NextResponse.json({ ok: false, error: "unauthorized" }, { status: 401 });
  }

  const startedAt = Date.now();

  // Leitura mínima: conta uma linha com HEAD (sem trazer dados). O objetivo
  // é apenas tocar o banco para mantê-lo ativo.
  const { error } = await supabase
    .from("saints_catalog")
    .select("id", { count: "exact", head: true })
    .limit(1);

  const elapsedMs = Date.now() - startedAt;

  if (error) {
    // 200 mesmo em erro: o cron não deve ser marcado como "falha" por uma
    // indisponibilidade momentânea do banco (que é justamente o estado que
    // este ping ajuda a evitar). O corpo deixa o diagnóstico explícito.
    return NextResponse.json(
      { ok: false, awake: false, elapsedMs, error: error.message },
      { status: 200 },
    );
  }

  return NextResponse.json(
    { ok: true, awake: true, elapsedMs, at: new Date().toISOString() },
    { status: 200 },
  );
}
