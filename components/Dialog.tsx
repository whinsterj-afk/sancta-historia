"use client";

import {
  useCallback,
  useEffect,
  useId,
  useRef,
  type ReactNode,
} from "react";

// Diálogo modal acessível, reutilizável pelos modais de conta (AuthModal,
// ProfileModal). Encapsula a semântica e o comportamento que faltavam
// (A11Y-01 da auditoria):
//   - role="dialog" + aria-modal e nome acessível via aria-labelledby;
//   - foco inicial no painel ao abrir;
//   - armadilha de foco (Tab e Shift+Tab ciclam dentro do diálogo);
//   - fechamento por Escape e por clique no backdrop;
//   - bloqueio do scroll do body enquanto aberto;
//   - restauração do foco ao elemento que abriu o diálogo ao fechar.
//
// Mantém o visual existente: o chamador passa as classes do painel; o
// backdrop reproduz o layout usado antes nos dois modais.

const FOCUSABLE_SELECTOR = [
  "a[href]",
  "button:not([disabled])",
  "textarea:not([disabled])",
  "input:not([disabled])",
  "select:not([disabled])",
  '[tabindex]:not([tabindex="-1"])',
].join(",");

export default function Dialog({
  onClose,
  title,
  children,
  panelClassName = "panel-glass border rounded-xl max-w-sm w-full p-6",
  labelId,
}: {
  onClose: () => void;
  // Título do diálogo. Quando é string, o Dialog o renderiza e o associa
  // como nome acessível. Quando o chamador já renderiza o próprio título,
  // pode passar null e informar o labelId do elemento correspondente.
  title?: string | null;
  children: ReactNode;
  panelClassName?: string;
  labelId?: string;
}) {
  const panelRef = useRef<HTMLDivElement>(null);
  const generatedTitleId = useId();
  const titleId = labelId ?? (title ? generatedTitleId : undefined);

  // Guarda o elemento com foco antes de abrir, para restaurá-lo ao fechar.
  useEffect(() => {
    const previouslyFocused = document.activeElement as HTMLElement | null;

    return () => {
      previouslyFocused?.focus?.();
    };
  }, []);

  // Bloqueia o scroll do body enquanto o diálogo está aberto.
  useEffect(() => {
    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";

    return () => {
      document.body.style.overflow = previousOverflow;
    };
  }, []);

  // Foco inicial: primeiro elemento focável do painel, ou o próprio painel.
  useEffect(() => {
    const panel = panelRef.current;
    if (!panel) return;

    const first = panel.querySelector<HTMLElement>(FOCUSABLE_SELECTOR);
    (first ?? panel).focus();
  }, []);

  const handleKeyDown = useCallback(
    (event: React.KeyboardEvent<HTMLDivElement>) => {
      if (event.key === "Escape") {
        event.stopPropagation();
        onClose();
        return;
      }

      if (event.key !== "Tab") return;

      const panel = panelRef.current;
      if (!panel) return;

      const focusable = Array.from(
        panel.querySelectorAll<HTMLElement>(FOCUSABLE_SELECTOR),
      ).filter((el) => el.offsetParent !== null || el === document.activeElement);

      if (focusable.length === 0) {
        event.preventDefault();
        panel.focus();
        return;
      }

      const first = focusable[0];
      const last = focusable[focusable.length - 1];
      const active = document.activeElement;

      // Armadilha de foco: ao sair pelos extremos, cicla para o outro.
      if (event.shiftKey && active === first) {
        event.preventDefault();
        last.focus();
      } else if (!event.shiftKey && active === last) {
        event.preventDefault();
        first.focus();
      }
    },
    [onClose],
  );

  return (
    <div
      className="pointer-events-auto fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4"
      onClick={onClose}
      onKeyDown={handleKeyDown}
    >
      <div
        ref={panelRef}
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        tabIndex={-1}
        className={`${panelClassName} outline-none`}
        onClick={(event) => event.stopPropagation()}
      >
        {title ? (
          <h2
            id={titleId}
            className="font-display text-lg tracking-[0.1em] text-gold-200 mb-2"
          >
            {title}
          </h2>
        ) : null}
        {children}
      </div>
    </div>
  );
}
