import { Button } from "../../components/ui/Button";
import { FilterTabs } from "../../components/ui/FilterTabs";
import { PageHeader } from "../../components/ui/PageHeader";
import { StatusBadge, type Tone } from "../../components/ui/StatusBadge";
import { TableCard } from "../../components/ui/TableCard";

const STATUS_TONE: Record<string, Tone> = {
  Created: "neutral",
  Planned: "info",
  Shipped: "info",
  Delivered: "success",
  Late: "danger",
};

const TABS = [
  { label: "All orders", count: 86 },
  { label: "Created", count: 18 },
  { label: "Planned", count: 24 },
  { label: "Shipped", count: 36 },
  { label: "Delivered", count: 4 },
  { label: "Late", count: 4 },
];

const ROWS = [
  {
    number: "ORD-2026-1201",
    customer: "Hôpital Nord Pharmacy",
    date: "02 Dec 2026",
    requested: "04 Dec 2026",
    lines: 3,
    status: "Created",
  },
  {
    number: "ORD-2026-1198",
    customer: "Clinique Saint-Roch",
    date: "01 Dec 2026",
    requested: "03 Dec 2026",
    lines: 2,
    status: "Planned",
  },
  {
    number: "ORD-2026-1196",
    customer: "Hôpital Nord Pharmacy",
    date: "01 Dec 2026",
    requested: "03 Dec 2026",
    lines: 2,
    status: "Planned",
  },
  {
    number: "ORD-2026-1192",
    customer: "Pharmacie du Vieux-Port",
    date: "30 Nov 2026",
    requested: "02 Dec 2026",
    lines: 6,
    status: "Shipped",
  },
  {
    number: "ORD-2026-1189",
    customer: "CHU de Nice",
    date: "29 Nov 2026",
    requested: "01 Dec 2026",
    lines: 2,
    status: "Late",
  },
  {
    number: "ORD-2026-1182",
    customer: "Pharmacie République",
    date: "28 Nov 2026",
    requested: "01 Dec 2026",
    lines: 5,
    status: "Delivered",
  },
  {
    number: "ORD-2026-1178",
    customer: "Hôpital Édouard Herriot",
    date: "28 Nov 2026",
    requested: "30 Nov 2026",
    lines: 3,
    status: "Delivered",
  },
  {
    number: "ORD-2026-1174",
    customer: "Clinique Les Oliviers",
    date: "27 Nov 2026",
    requested: "30 Nov 2026",
    lines: 2,
    status: "Delivered",
  },
];

export function OrdersPage() {
  return (
    <>
      <PageHeader
        title="Orders"
        subtitle="Manage demand from creation to delivery."
        actions={<Button>+ New order</Button>}
      />

      <FilterTabs tabs={TABS} active="All orders" />

      <TableCard
        searchPlaceholder="Search order or customer…"
        filters={["All sites", "Status", "Date range"]}
        summary="Showing 1–8 of 86 orders"
      >
        <table className="data-table">
          <thead>
            <tr>
              <th>Order number</th>
              <th>Customer / destination</th>
              <th>Order date</th>
              <th>Requested delivery</th>
              <th className="cell-num">Lines</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            {ROWS.map((row) => (
              <tr key={row.number}>
                <td className="cell-main">{row.number}</td>
                <td>{row.customer}</td>
                <td>{row.date}</td>
                <td>{row.requested}</td>
                <td className="cell-num">{row.lines}</td>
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
