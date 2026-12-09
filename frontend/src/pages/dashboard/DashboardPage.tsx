import { Link } from "react-router";
import { Button } from "../../components/ui/Button";
import { KpiCard } from "../../components/ui/KpiCard";
import { PageHeader } from "../../components/ui/PageHeader";
import { Panel } from "../../components/ui/Panel";
import type { Tone } from "../../components/ui/StatusBadge";
import { PATHS } from "../../routes/paths";
import "./DashboardPage.css";

const KPIS: { label: string; value: string; hint: string; tone: Tone }[] = [
  {
    label: "Batches near expiry",
    value: "24",
    hint: "8 within 30 days",
    tone: "warning",
  },
  {
    label: "Products in low stock",
    value: "08",
    hint: "3 need replenishment",
    tone: "warning",
  },
  {
    label: "Shipments in transit",
    value: "36",
    hint: "↑ 12% vs. last week",
    tone: "info",
  },
  {
    label: "Late shipments",
    value: "04",
    hint: "2 need your attention",
    tone: "danger",
  },
  {
    label: "Open alerts",
    value: "12",
    hint: "5 high priority",
    tone: "warning",
  },
  {
    label: "Active recalls",
    value: "02",
    hint: "Containment in progress",
    tone: "danger",
  },
];

const LATEST_ALERTS: { title: string; detail: string; tone: Tone }[] = [
  {
    title: "Recall opened · Amoxicillin 500mg",
    detail: "LOT-2026-0412 · 3 sites impacted · 08:42",
    tone: "danger",
  },
  {
    title: "Delivery delayed · SHP-2026-0841",
    detail: "Marseille Hub → Hôpital Nord Pharmacy · 08:28",
    tone: "danger",
  },
  {
    title: "Near expiry · Insulin glargine 100U/ml",
    detail: "LOT-2026-0528 · 15 Dec 2026 · 07:50",
    tone: "warning",
  },
  {
    title: "Low stock · Paracetamol 1g",
    detail: "Lyon Central Warehouse · 680 units available · 07:32",
    tone: "warning",
  },
];

const PRIORITIES = [
  { count: "02", label: "Recall site confirmations pending" },
  { count: "04", label: "Shipments awaiting departure" },
  { count: "03", label: "Batches to block or quarantine" },
];

export function DashboardPage() {
  return (
    <>
      <PageHeader
        title="Supply Chain Command Center"
        subtitle="A clear view of your network. Act where it matters."
        actions={<Button variant="secondary">↓ Export overview</Button>}
      />

      <p className="dashboard-date">Wednesday, 02 December 2026</p>

      <div className="grid grid-6">
        {KPIS.map((kpi) => (
          <KpiCard
            key={kpi.label}
            label={kpi.label}
            value={kpi.value}
            hint={kpi.hint}
            hintTone={kpi.tone}
          />
        ))}
      </div>

      <div className="pulse">
        <div>
          <p className="pulse-eyebrow">NETWORK PULSE</p>
          <p className="pulse-main">98.6% on-time delivery</p>
        </div>
        <p>12 sites connected</p>
        <p>❄ 100% cold-chain compliance</p>
        <p className="pulse-live">● Live · updated 09:42</p>
      </div>

      <div className="dashboard-columns">
        <Panel
          title="Latest alerts"
          flush
          action={
            <Link to={PATHS.alerts} className="panel-link">
              View all alerts →
            </Link>
          }
        >
          <ul className="alert-list">
            {LATEST_ALERTS.map((alert) => (
              <li key={alert.title} className="alert-item">
                <span className={`alert-dot alert-dot-${alert.tone}`} />
                <div>
                  <p className="alert-title">{alert.title}</p>
                  <p className="muted alert-detail">{alert.detail}</p>
                </div>
              </li>
            ))}
          </ul>
        </Panel>

        <Panel title="Today’s priorities">
          <ul className="priority-list">
            {PRIORITIES.map((item) => (
              <li key={item.label}>
                <span className="priority-count">{item.count}</span>
                {item.label}
              </li>
            ))}
          </ul>
        </Panel>
      </div>
    </>
  );
}
