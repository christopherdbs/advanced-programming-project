import { Button } from "../../components/ui/Button";
import { PageHeader } from "../../components/ui/PageHeader";
import { Panel } from "../../components/ui/Panel";
import { StatusBadge, type Tone } from "../../components/ui/StatusBadge";
import "./AlertsPage.css";

const STATUS_TONE: Record<string, Tone> = {
  Open: "warning",
  Acknowledged: "info",
  Closed: "neutral",
};

const ALERTS: {
  title: string;
  detail: string;
  time: string;
  severity: Tone;
  status: string;
  note?: string;
}[] = [
  {
    title: "Recall opened · Amoxicillin 500mg",
    detail: "LOT-2026-0412 · Lyon Central Warehouse",
    time: "02 Dec 2026, 08:42",
    severity: "danger",
    status: "Open",
  },
  {
    title: "Late shipment · SHP-2026-0841",
    detail: "Marseille Hub → Hôpital Nord Pharmacy",
    time: "02 Dec 2026, 08:28",
    severity: "danger",
    status: "Open",
  },
  {
    title: "Near expiry · Insulin glargine 100U/ml",
    detail: "LOT-2026-0528 · Lyon Central Warehouse · 15 Dec 2026",
    time: "02 Dec 2026, 07:50",
    severity: "warning",
    status: "Open",
  },
  {
    title: "Low stock · Paracetamol 1g",
    detail: "Lyon Central Warehouse · 680 available / 1,000 minimum",
    time: "02 Dec 2026, 07:32",
    severity: "warning",
    status: "Open",
  },
  {
    title: "Low stock · Metformin 850mg",
    detail: "Marseille Hub · 280 available / 500 minimum",
    time: "01 Dec 2026, 17:20",
    severity: "warning",
    status: "Acknowledged",
    note: "Acknowledged by Hugo Petit",
  },
  {
    title: "Temperature excursion resolved",
    detail: "SHP-2026-0825 · Lyon Central Warehouse",
    time: "01 Dec 2026, 15:12",
    severity: "success",
    status: "Closed",
    note: "Closed by Dr Léa Moreau",
  },
];

export function AlertsPage() {
  return (
    <>
      <PageHeader
        title="Alerts"
        subtitle="Prioritize exceptions and keep your network moving."
        actions={<Button variant="secondary">Mark all as read</Button>}
      />

      <Panel title="12 open alerts" flush>
        <ul className="alerts">
          {ALERTS.map((alert) => (
            <li key={alert.title} className="alerts-item">
              <span className={`dot dot-${alert.severity}`} />
              <div className="alerts-text">
                <p className="alerts-title">{alert.title}</p>
                <p className="muted">{alert.detail}</p>
              </div>
              <p className="muted alerts-time">{alert.time}</p>
              <StatusBadge tone={STATUS_TONE[alert.status]}>
                {alert.status}
              </StatusBadge>
              <div className="alerts-actions">
                {alert.note ? (
                  <span className="muted">{alert.note}</span>
                ) : (
                  <>
                    <Button variant="secondary" size="sm">
                      Acknowledge
                    </Button>
                    <Button variant="ghost" size="sm">
                      Close
                    </Button>
                  </>
                )}
              </div>
            </li>
          ))}
        </ul>
      </Panel>
    </>
  );
}
