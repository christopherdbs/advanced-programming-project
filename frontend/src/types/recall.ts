// Provisional contract to be matched with the backend.

export type RecallStatus = string; // TODO(0.5): RecallStatus values

export interface Recall {
  id: number;
  date: string;
  reason: string;
  status: RecallStatus;
  batchId: number;
  triggeredById: number;
}

// Body for triggering a recall. The backend sets id, date, status, user.
export interface CreateRecallRequest {
  batchId: number;
  reason: string;
}
