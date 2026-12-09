import { createContext } from "react";
import type { Role } from "./roles";

export interface AuthUser {
  name: string;
  role: Role;
}

export interface AuthValue {
  user: AuthUser | null;
  token: string | null;
  login: (user: AuthUser, token: string) => void;
  logout: () => void;
}

export const AuthContext = createContext<AuthValue | null>(null);
