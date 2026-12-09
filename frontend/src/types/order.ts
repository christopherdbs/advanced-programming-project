// Provisional contract to be matched with the backend.

export type OrderType = string; // TODO(0.5): OrderType values
export type OrderStatus = string; // TODO(0.5): OrderStatus values

// Not in the diagram, added in the entities (design change log).
export interface OrderLine {
  productId: number;
  quantity: number;
}

export interface Order {
  id: number;
  orderNumber: string;
  date: string;
  type: OrderType;
  status: OrderStatus;
  supplierId: number | null;
  siteId: number;
  lines: OrderLine[];
}

// Body for creating an order. The backend sets id, number, date, status.
export interface CreateOrderRequest {
  type: OrderType;
  supplierId: number | null;
  siteId: number;
  lines: OrderLine[];
}
