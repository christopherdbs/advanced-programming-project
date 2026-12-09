import { Button } from "../../components/ui/Button";
import { KpiCard } from "../../components/ui/KpiCard";
import { PageHeader } from "../../components/ui/PageHeader";
import { StatusBadge, type Tone } from "../../components/ui/StatusBadge";
import { TableCard } from "../../components/ui/TableCard";

const STATUS_TONE: Record<string, Tone> = {
  Available: "success",
  "Near expiry": "warning",
  Expired: "danger",
  Recalled: "danger",
  Quarantine: "neutral",
};

const ROWS = [
  {
    product: "Ceftriaxone 1g",
    site: "Lyon Central Warehouse",
    batch: "LOT-2026-0321",
    qty: "480",
    reserved: "0",
    available: "0",
    expiry: "30 Nov 2026",
    status: "Expired",
    coldChain: false,
  },
  {
    product: "Insulin glargine 100U/ml",
    site: "Lyon Central Warehouse",
    batch: "LOT-2026-0528",
    qty: "2,400",
    reserved: "600",
    available: "1,800",
    expiry: "15 Dec 2026",
    status: "Near expiry",
    coldChain: true,
  },
  {
    product: "Amoxicillin 500mg",
    site: "Lyon Central Warehouse",
    batch: "LOT-2026-0412",
    qty: "1,500",
    reserved: "0",
    available: "0",
    expiry: "22 Dec 2026",
    status: "Recalled",
    coldChain: false,
  },
  {
    product: "Paracetamol 1g",
    site: "Marseille Hub",
    batch: "LOT-2026-0604",
    qty: "8,500",
    reserved: "1,200",
    available: "7,300",
    expiry: "08 Jan 2027",
    status: "Near expiry",
    coldChain: false,
  },
  {
    product: "Metformin 850mg",
    site: "Marseille Hub",
    batch: "LOT-2026-0655",
    qty: "280",
    reserved: "0",
    available: "280",
    expiry: "14 Apr 2027",
    status: "Available",
    coldChain: false,
  },
  {
    product: "Atorvastatin 20mg",
    site: "Lyon Central Warehouse",
    batch: "LOT-2026-0633",
    qty: "900",
    reserved: "0",
    available: "0",
    expiry: "30 Jun 2027",
    status: "Quarantine",
    coldChain: false,
  },
  {
    product: "Influenza vaccine",
    site: "Hôpital Nord Pharmacy",
    batch: "LOT-2026-0702",
    qty: "1,200",
    reserved: "300",
    available: "900",
    expiry: "31 Aug 2027",
    status: "Available",
    coldChain: true,
  },
];

function rowClass(status: string) {
  if (status === "Expired" || status === "Recalled") return "row-danger";
  if (status === "Near expiry") return "row-warning";
  return undefined;
}

export function StockPage() {
  return (
    <>
      <PageHeader
        title="Stock & batches"
        subtitle="Monitor availability, expiry and quality across your distribution network."
        actions={<Button>+ Record stock movement</Button>}
      />

      <div className="grid grid-3">
        <KpiCard
          label="Batches near expiry"
          value="24"
          hint="Next 90 days"
          hintTone="warning"
        />
        <KpiCard
          label="Products in low stock"
          value="08"
          hint="Below replenishment threshold"
          hintTone="warning"
        />
        <KpiCard
          label="Blocked batches"
          value="03"
          hint="2 recalled · 1 in quarantine"
          hintTone="danger"
        />
      </div>

      <TableCard
        searchPlaceholder="Search product or batch…"
        filters={["All sites", "Status", "Cold chain"]}
        summary="Showing 1–7 of 128 batches"
      >
        <table className="data-table">
          <thead>
            <tr>
              <th>Product / site</th>
              <th>Batch number</th>
              <th className="cell-num">Qty</th>
              <th className="cell-num">Reserved</th>
              <th className="cell-num">Available</th>
              <th>Expiry ↑</th>
              <th>Status</th>
              <th>Cold chain</th>
            </tr>
          </thead>
          <tbody>
            {ROWS.map((row) => (
              <tr key={row.batch} className={rowClass(row.status)}>
                <td className="cell-main">
                  {row.product}
                  <span className="cell-sub">{row.site}</span>
                </td>
                <td>{row.batch}</td>
                <td className="cell-num">{row.qty}</td>
                <td className="cell-num">{row.reserved}</td>
                <td className="cell-num">{row.available}</td>
                <td>{row.expiry}</td>
                <td>
                  <StatusBadge tone={STATUS_TONE[row.status]}>
                    {row.status}
                  </StatusBadge>
                </td>
                <td>
                  {row.coldChain ? (
                    <StatusBadge tone="info">❄ 2–8 °C</StatusBadge>
                  ) : (
                    "—"
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </TableCard>
    </>
  );
}
