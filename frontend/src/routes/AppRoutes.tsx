import { Route, Routes } from "react-router";
import { ProtectedRoute } from "../auth/ProtectedRoute";
import { Layout } from "../components/layout/Layout";
import { AlertsPage } from "../pages/alerts/AlertsPage";
import { DashboardPage } from "../pages/dashboard/DashboardPage";
import { LoginPage } from "../pages/login/LoginPage";
import { NotFoundPage } from "../pages/NotFoundPage";
import { OrdersPage } from "../pages/orders/OrdersPage";
import { RecallsPage } from "../pages/recalls/RecallsPage";
import { ReportsPage } from "../pages/reports/ReportsPage";
import { ShipmentsPage } from "../pages/shipments/ShipmentsPage";
import { StockPage } from "../pages/stock/StockPage";
import { TracingPage } from "../pages/tracing/TracingPage";
import { UsersPage } from "../pages/users/UsersPage";
import { PATHS } from "./paths";

export function AppRoutes() {
  return (
    <Routes>
      <Route path={PATHS.login} element={<LoginPage />} />
      <Route element={<ProtectedRoute />}>
        <Route element={<Layout />}>
          <Route path={PATHS.dashboard} element={<DashboardPage />} />
          <Route path={PATHS.stock} element={<StockPage />} />
          <Route path={PATHS.orders} element={<OrdersPage />} />
          <Route path={PATHS.shipments} element={<ShipmentsPage />} />
          <Route path={PATHS.tracing} element={<TracingPage />} />
          <Route path={PATHS.recalls} element={<RecallsPage />} />
          <Route path={PATHS.alerts} element={<AlertsPage />} />
          <Route path={PATHS.reports} element={<ReportsPage />} />
          <Route path={PATHS.users} element={<UsersPage />} />
        </Route>
      </Route>
      <Route path="*" element={<NotFoundPage />} />
    </Routes>
  );
}
