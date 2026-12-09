import type { ReactNode } from "react";
import { Button } from "../../components/ui/Button";
import { PageHeader } from "../../components/ui/PageHeader";
import { StatusBadge } from "../../components/ui/StatusBadge";
import "../../components/ui/TableCard.css";
import "./ReportsPage.css";

interface Report {
  title: string;
  columns: string[];
  rows: ReactNode[][];
  total: string;
}

const REPORTS: Report[] = [
  {
    title: "Stock balance by site",
    columns: ["Product", "Site", "On hand", "Reserved", "Available"],
    rows: [
      [
        "Amoxicillin 500mg",
        "Lyon Central Warehouse",
        "14,000",
        "2,000",
        "12,000",
      ],
      ["Paracetamol 1g", "Marseille Hub", "8,500", "1,200", "7,300"],
    ],
    total: "1–2 of 128",
  },
  {
    title: "Stock movements",
    columns: ["Date", "Batch", "Site", "Type", "Quantity"],
    rows: [
      ["02 Dec 2026", "LOT-2026-0528", "Lyon Central Warehouse", "Out", "−600"],
      ["01 Dec 2026", "LOT-2026-0604", "Marseille Hub", "In", "+2,000"],
    ],
    total: "1–2 of 542",
  },
  {
    title: "Shipment performance",
    columns: ["Shipment", "Destination", "Delivery", "On-time", "Transit"],
    rows: [
      ["SHP-2026-0839", "Clinique Saint-Roch", "01 Dec 2026", "Yes", "8 hours"],
      [
        "SHP-2026-0841",
        "Hôpital Nord Pharmacy",
        "Pending",
        "No · Late",
        ">24 hours",
      ],
    ],
    total: "1–2 of 64",
  },
  {
    title: "Expiry & recalls",
    columns: ["Batch", "Product", "Expiry", "Status", "Action"],
    rows: [
      [
        "LOT-2026-0528",
        "Insulin glargine 100U/ml",
        "15 Dec 2026",
        <StatusBadge tone="warning">Near expiry</StatusBadge>,
        "Prioritize allocation",
      ],
      [
        "LOT-2026-0412",
        "Amoxicillin 500mg",
        "22 Dec 2026",
        <StatusBadge tone="danger">Recalled</StatusBadge>,
        "REC-2026-002",
      ],
    ],
    total: "1–2 of 26",
  },
];

export function ReportsPage() {
  return (
    <>
      <PageHeader
        title="Reports"
        subtitle="Your operational reports, together. Replaces the legacy reporting workspace."
      />

      <div className="grid">
        {REPORTS.map((report) => (
          <section key={report.title} className="report">
            <div className="report-header">
              <h2 className="report-title">{report.title}</h2>
              <Button variant="secondary" size="sm">
                ↓ Export CSV
              </Button>
            </div>
            <div className="report-filters">
              <select className="select" aria-label="Site">
                <option>All sites</option>
              </select>
              <select className="select" aria-label="Period">
                <option>01 Nov 2026 — 02 Dec 2026</option>
              </select>
            </div>
            <div className="table-scroll">
              <table className="data-table">
                <thead>
                  <tr>
                    {report.columns.map((column) => (
                      <th key={column}>{column}</th>
                    ))}
                  </tr>
                </thead>
                <tbody>
                  {report.rows.map((row, rowIndex) => (
                    <tr key={rowIndex}>
                      {row.map((cell, cellIndex) => (
                        <td key={cellIndex}>{cell}</td>
                      ))}
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            <p className="muted report-total">{report.total}</p>
          </section>
        ))}
      </div>
    </>
  );
}
