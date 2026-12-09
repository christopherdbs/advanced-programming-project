import { Navigate, Outlet } from "react-router";
import { PATHS } from "../routes/paths";
import { useAuth } from "./useAuth";

export function ProtectedRoute() {
  const { user } = useAuth();

  if (!user) {
    return <Navigate to={PATHS.login} replace />;
  }

  return <Outlet />;
}
