import type { Tone } from "./StatusBadge";
import "./KpiCard.css";

interface KpiCardProps {
  label: string;
  value: string;
  hint?: string;
  hintTone?: Tone;
}

export function KpiCard({
  label,
  value,
  hint,
  hintTone = "neutral",
}: KpiCardProps) {
  return (
    <div className="kpi-card">
      <p className="kpi-label">{label}</p>
      <p className="kpi-value">{value}</p>
      {hint && <p className={`kpi-hint kpi-hint-${hintTone}`}>{hint}</p>}
    </div>
  );
}
