import { Route, Routes } from "react-router";
import { ProtectedRoute } from "../auth/ProtectedRoute";
import { Layout } from "../components/layout/Layout";
import { DashboardPage } from "../pages/dashboard/DashboardPage";
import { LoginPage } from "../pages/login/LoginPage";
import { NotFoundPage } from "../pages/NotFoundPage";
import { OrdersPage } from "../pages/orders/OrdersPage";
import { ShipmentsPage } from "../pages/shipments/ShipmentsPage";
import { StockPage } from "../pages/stock/StockPage";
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
        </Route>
      </Route>
      <Route path="*" element={<NotFoundPage />} />
    </Routes>
  );
}
