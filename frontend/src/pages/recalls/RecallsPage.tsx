import { Banner } from "../../components/ui/Banner";
import { Button } from "../../components/ui/Button";
import { FilterTabs } from "../../components/ui/FilterTabs";
import { PageHeader } from "../../components/ui/PageHeader";
import { ProgressBar } from "../../components/ui/ProgressBar";
import { StatusBadge } from "../../components/ui/StatusBadge";
import { TableCard } from "../../components/ui/TableCard";

const TABS = [
  { label: "Open", count: 2 },
  { label: "Closed", count: 7 },
];

const ROWS = [
  {
    id: "REC-2026-002",
    product: "Amoxicillin 500mg",
    batch: "LOT-2026-0412",
    started: "02 Dec 2026",
    sites: "3 sites",
    progress: 75,
  },
  {
    id: "REC-2026-001",
    product: "Atorvastatin 20mg",
    batch: "LOT-2026-0633",
    started: "30 Nov 2026",
    sites: "2 sites",
    progress: 92,
  },
];

export function RecallsPage() {
  return (
    <>
      <PageHeader
        title="Recalls"
        subtitle="Coordinate containment and track every unit to closure."
        actions={<Button variant="danger">+ Start recall</Button>}
      />

      <FilterTabs tabs={TABS} active="Open" />

      <TableCard>
        <table className="data-table">
          <thead>
            <tr>
              <th>Recall</th>
              <th>Product / batch</th>
              <th>Started</th>
              <th>Impacted sites</th>
              <th>Progress</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            {ROWS.map((row) => (
              <tr key={row.id}>
                <td className="cell-main">{row.id}</td>
                <td className="cell-main">
                  {row.product}
                  <span className="cell-sub">{row.batch}</span>
                </td>
                <td>{row.started}</td>
                <td>{row.sites}</td>
                <td>
                  <ProgressBar
                    value={row.progress}
                    label={`${row.id} withdrawal`}
                  />
                </td>
                <td>
                  <StatusBadge tone="info">Open</StatusBadge>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </TableCard>

      <Banner tone="info" title="2 active recalls · 5 impacted sites">
        Recalled batches are blocked from FEFO allocation at every site.
      </Banner>
    </>
  );
}
