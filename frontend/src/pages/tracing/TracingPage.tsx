import { Link } from "react-router";
import { Banner } from "../../components/ui/Banner";
import { Button } from "../../components/ui/Button";
import { PageHeader } from "../../components/ui/PageHeader";
import { Panel } from "../../components/ui/Panel";
import { StatusBadge } from "../../components/ui/StatusBadge";
import { PATHS } from "../../routes/paths";
import "./TracingPage.css";

const DETAILS = [
  { label: "Batch", value: "LOT-2026-0412" },
  { label: "Supplier", value: "Aurelis Laboratories" },
  { label: "Expiry", value: "22 Dec 2026" },
  { label: "Received", value: "12,000 units · 18 Nov 2026" },
];

const JOURNEY = [
  {
    step: "01 Supplier",
    sites: [
      {
        name: "Aurelis Laboratories",
        lines: [
          "Dispatched 17 Nov 2026",
          "12,000 units",
          "Shipment ASN-2026-0371",
        ],
      },
    ],
  },
  {
    step: "02 Receiving site",
    sites: [
      {
        name: "Lyon Central Warehouse",
        lines: [
          "Received 18 Nov 2026",
          "6,000 units retained",
          "1,500 remaining · 4,500 withdrawn",
        ],
      },
    ],
  },
  {
    step: "03 Destination sites",
    sites: [
      {
        name: "Marseille Hub",
        lines: [
          "SHP-2026-0771 · 20 Nov · 4,000 units",
          "1,000 remaining · 3,000 withdrawn",
        ],
      },
      {
        name: "Hôpital Nord Pharmacy",
        lines: [
          "SHP-2026-0776 · 21 Nov · 2,000 units",
          "500 remaining · 1,500 withdrawn",
        ],
      },
    ],
  },
];

export function TracingPage() {
  return (
    <>
      <PageHeader
        title="Batch tracing"
        subtitle="From supplier to patient-facing pharmacy. Every movement, connected."
      />

      <form
        className="trace-search"
        onSubmit={(event) => event.preventDefault()}
      >
        <label className="field trace-field">
          <span className="field-label">Batch number</span>
          <input className="input" defaultValue="LOT-2026-0412" />
        </label>
        <Button type="submit">Trace batch</Button>
      </form>

      <Panel>
        <div className="trace-summary">
          <div className="trace-product">
            <h2>Amoxicillin 500mg</h2>
            <StatusBadge tone="danger">Recalled</StatusBadge>
          </div>
          <dl className="trace-details">
            {DETAILS.map((item) => (
              <div key={item.label}>
                <dt>{item.label}</dt>
                <dd>{item.value}</dd>
              </div>
            ))}
          </dl>
        </div>
      </Panel>

      <Panel title="Distribution journey">
        <p className="muted trace-meta">
          3 sites · 2 shipments · Full chain of custody
        </p>
        <div className="journey">
          {JOURNEY.map((column) => (
            <div key={column.step} className="journey-column">
              <p className="journey-step">{column.step}</p>
              {column.sites.map((site) => (
                <div key={site.name} className="journey-card">
                  <p className="journey-site">{site.name}</p>
                  {site.lines.map((line) => (
                    <p key={line} className="muted">
                      {line}
                    </p>
                  ))}
                </div>
              ))}
            </div>
          ))}
        </div>
      </Panel>

      <Banner
        tone="danger"
        title="Recall REC-2026-002 is active"
        action={<Link to={PATHS.recalls}>View recall →</Link>}
      >
        3,000 units still to withdraw across 3 sites.
      </Banner>

      <div className="trace-actions">
        <Button variant="secondary">Report quality issue</Button>
        <Button
          variant="danger"
          disabled
          title="A recall is already active for this batch."
        >
          Start recall
        </Button>
      </div>
    </>
  );
}
