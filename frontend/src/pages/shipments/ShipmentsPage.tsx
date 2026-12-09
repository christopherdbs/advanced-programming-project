import { Button } from "../../components/ui/Button";
import { KpiCard } from "../../components/ui/KpiCard";
import { PageHeader } from "../../components/ui/PageHeader";
import { StatusBadge, type Tone } from "../../components/ui/StatusBadge";
import { TableCard } from "../../components/ui/TableCard";

const STATUS_TONE: Record<string, Tone> = {
  Planned: "neutral",
  Dispatched: "info",
  Delivered: "success",
  Late: "danger",
};

const ROWS = [
  {
    id: "SHP-2026-0848",
    route: "Lyon → Hôpital Nord",
    transport: "Refrigerated truck",
    cold: true,
    departure: "02 Dec, 11:00",
    arrival: "03 Dec, 07:00",
    status: "Planned",
  },
  {
    id: "SHP-2026-0846",
    route: "Lyon → Marseille",
    transport: "Road freight",
    cold: false,
    departure: "02 Dec, 08:00",
    arrival: "02 Dec, 16:30",
    status: "Dispatched",
  },
  {
    id: "SHP-2026-0844",
    route: "Marseille → CHU Nice",
    transport: "Refrigerated van",
    cold: true,
    departure: "02 Dec, 06:30",
    arrival: "02 Dec, 10:00",
    status: "Dispatched",
  },
  {
    id: "SHP-2026-0841",
    route: "Marseille → Hôpital Nord",
    transport: "Road freight",
    cold: false,
    departure: "01 Dec, 14:00",
    arrival: "01 Dec, 18:00",
    status: "Late",
  },
  {
    id: "SHP-2026-0839",
    route: "Lyon → Saint-Roch",
    transport: "Road freight",
    cold: false,
    departure: "01 Dec, 09:00",
    arrival: "01 Dec, 17:00",
    status: "Delivered",
  },
  {
    id: "SHP-2026-0836",
    route: "Lyon → République",
    transport: "Refrigerated van",
    cold: true,
    departure: "30 Nov, 09:30",
    arrival: "30 Nov, 13:00",
    status: "Delivered",
  },
  {
    id: "SHP-2026-0832",
    route: "Marseille → Les Oliviers",
    transport: "Road freight",
    cold: false,
    departure: "30 Nov, 08:00",
    arrival: "30 Nov, 12:15",
    status: "Delivered",
  },
];

export function ShipmentsPage() {
  return (
    <>
      <PageHeader
        title="Shipments"
        subtitle="Plan reliable deliveries. Keep every shipment in view."
        actions={<Button>+ Plan shipment</Button>}
      />

      <div className="grid grid-3">
        <KpiCard
          label="To plan"
          value="18"
          hint="Orders ready for grouping"
          hintTone="info"
        />
        <KpiCard
          label="In transit"
          value="36"
          hint="Across 12 connected sites"
          hintTone="info"
        />
        <KpiCard
          label="Late shipments"
          value="04"
          hint="2 high-priority deliveries"
          hintTone="danger"
        />
      </div>

      <TableCard
        searchPlaceholder="Search shipment or site…"
        filters={["All statuses", "Transport", "Date"]}
        summary="Showing 1–7 of 64 shipments"
      >
        <table className="data-table">
          <thead>
            <tr>
              <th>Shipment</th>
              <th>Route</th>
              <th>Transport mode</th>
              <th>Departure</th>
              <th>Expected arrival</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            {ROWS.map((row) => (
              <tr
                key={row.id}
                className={row.status === "Late" ? "row-danger" : undefined}
              >
                <td className="cell-main">{row.id}</td>
                <td>{row.route}</td>
                <td>
                  {row.cold ? (
                    <StatusBadge tone="info">❄ {row.transport}</StatusBadge>
                  ) : (
                    row.transport
                  )}
                </td>
                <td>{row.departure}</td>
                <td>{row.arrival}</td>
                <td>
                  <StatusBadge tone={STATUS_TONE[row.status]}>
                    {row.status}
                  </StatusBadge>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </TableCard>
    </>
  );
}
