import type { ReactNode } from "react";
import "./StatusBadge.css";

export type Tone = "success" | "warning" | "danger" | "info" | "neutral";

interface StatusBadgeProps {
  tone: Tone;
  children: ReactNode;
}

export function StatusBadge({ tone, children }: StatusBadgeProps) {
  return <span className={`badge badge-${tone}`}>{children}</span>;
}
