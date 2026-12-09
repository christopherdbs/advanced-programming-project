// Provisional contract to be matched with the backend.

export interface DashboardKpis {
  lowStockItems: number;
  nearExpiryBatches: number;
  shipmentsInProgress: number;
  openAlerts: number;
}
