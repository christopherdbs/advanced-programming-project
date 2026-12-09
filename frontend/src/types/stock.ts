// Provisional contract to be matched with the backend.

// One line = one batch of one product at one site.
export interface Stock {
  id: number;
  quantity: number;
  threshold: number;
  lastUpdate: string;
  siteId: number;
  productId: number;
  batchId: number;
}

// Not in the diagram, added in the entities (design change log).
export type StockMovementType = "IN" | "OUT" | "ADJUSTMENT";

export interface StockMovement {
  id: number;
  stockId: number;
  type: StockMovementType;
  quantity: number;
  reason: string;
  date: string;
}

// Body for recording a movement. The backend sets id and date.
export interface CreateStockMovementRequest {
  stockId: number;
  type: StockMovementType;
  quantity: number;
  reason: string;
}
