import { useState, type ReactNode } from "react";
import { AuthContext, type AuthUser } from "./AuthContext";
import {
  clearStoredAuth,
  readStoredAuth,
  saveStoredAuth,
  type StoredAuth,
} from "./storage";

export function AuthProvider({ children }: { children: ReactNode }) {
  const [auth, setAuth] = useState<StoredAuth | null>(readStoredAuth);

  const login = (user: AuthUser, token: string) => {
    const next = { user, token };
    saveStoredAuth(next);
    setAuth(next);
  };

  const logout = () => {
    clearStoredAuth();
    setAuth(null);
  };

  return (
    <AuthContext.Provider
      value={{
        user: auth?.user ?? null,
        token: auth?.token ?? null,
        login,
        logout,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}
