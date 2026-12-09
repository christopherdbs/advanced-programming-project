// Provisional contract to be matched with the backend.

// Values from business rules 2.2 and 4.1 (task 0.6).
export type ShipmentStatus =
  "PLANNED" | "IN_TRANSIT" | "DELIVERED" | "CANCELLED" | "RECALL_AFFECTED";

// Not in the diagram, added in the entities (design change log).
// One line = quantity taken from one batch (FEFO allocation).
export interface ShipmentLine {
  batchId: number;
  quantity: number;
}

export interface Shipment {
  id: number;
  shipmentNumber: string;
  date: string;
  estimatedArrival: string;
  status: ShipmentStatus;
  cost: number;
  destinationSiteId: number;
  orderIds: number[];
  transportModeId: number | null;
  lines: ShipmentLine[];
}

export interface TransportMode {
  id: number;
  type: string;
  coldChain: boolean;
}

export type RecommendationStatus = string; // TODO(0.5): RecoStatus values

// Transport recommendation (business rule 3.2).
export interface Recommendation {
  id: number;
  estimatedCost: number;
  estimatedDelay: number;
  coldChainOk: boolean;
  status: RecommendationStatus;
  transportModeId: number;
  shipmentId: number;
}

// TODO(0.5): request/response for planning a shipment (FEFO batch proposal).
