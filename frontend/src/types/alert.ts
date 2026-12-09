// Provisional contract to be matched with the backend.

// LOW_STOCK and NEAR_EXPIRY come from rules 5.1 / 5.2; RECALL from rule 4.1.
export type AlertType = "LOW_STOCK" | "NEAR_EXPIRY" | "RECALL";

// TODO(0.5): only OPEN is named in the rules; confirm the closed value(s).
export type AlertStatus = "OPEN" | "RESOLVED";

export interface Alert {
  id: number;
  type: AlertType;
  date: string;
  message: string;
  status: AlertStatus;
  stockId: number | null;
  recallId: number | null;
  shipmentId: number | null;
}
