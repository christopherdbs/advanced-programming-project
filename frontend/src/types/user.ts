// Provisional contract to be matched with the backend.

export type Role =
  | "ADMIN"
  | "REGIONAL_PLANNER"
  | "PHARMACIST"
  | "QUALITY"
  | "SUPPLIER"
  | "PARTNER";

export type UserStatus = "PENDING" | "ACTIVE" | "INACTIVE";

// `password` is in the entity but must never be sent to the frontend.
export interface User {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  role: Role;
  status: UserStatus;
  creationDate: string;
  lastLogin: string | null;
  siteId: number | null;
  supplierId: number | null;
}

// Body for creating a user (admin). The backend sets id, status, dates.
export interface CreateUserRequest {
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  role: Role;
  password: string;
  siteId: number | null;
  supplierId: number | null;
}
