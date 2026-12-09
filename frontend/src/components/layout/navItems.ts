import { PATHS } from "../../routes/paths";
import type { IconName } from "../ui/Icon";

export interface NavItem {
  to: string;
  label: string;
  icon: IconName;
}

export const NAV_ITEMS: NavItem[] = [
  { to: PATHS.dashboard, label: "Dashboard", icon: "dashboard" },
  { to: PATHS.stock, label: "Stock", icon: "stock" },
  { to: PATHS.orders, label: "Orders", icon: "orders" },
  { to: PATHS.shipments, label: "Shipments", icon: "shipments" },
  { to: PATHS.tracing, label: "Batch tracing", icon: "tracing" },
  { to: PATHS.recalls, label: "Recalls", icon: "recalls" },
  { to: PATHS.alerts, label: "Alerts", icon: "alerts" },
  { to: PATHS.reports, label: "Reports", icon: "reports" },
  { to: PATHS.users, label: "User management", icon: "users" },
];
