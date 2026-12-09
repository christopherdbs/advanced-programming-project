import type { ReactNode } from "react";
import "./Panel.css";

interface PanelProps {
  title?: string;
  action?: ReactNode;
  children: ReactNode;
  flush?: boolean;
}

export function Panel({ title, action, children, flush = false }: PanelProps) {
  return (
    <section className="panel">
      {title && (
        <div className="panel-header">
          <h2 className="panel-title">{title}</h2>
          {action}
        </div>
      )}
      <div className={flush ? "" : "panel-body"}>{children}</div>
    </section>
  );
}
