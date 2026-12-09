// Provisional contract to be matched with the backend.

// Values from business rule 2.1 (task 0.6).
export type BatchStatus =
  | "AVAILABLE"
  | "NEAR_EXPIRY"
  | "QUARANTINED"
  | "EXPIRED"
  | "RECALLED"
  | "DEPLETED";

export interface Batch {
  id: number;
  name: string;
  offCode: string;
  expiryDate: string;
  status: BatchStatus;
  productId: number;
}

// TODO(0.5): batch tracing response (sites holding the batch, linked shipments).
