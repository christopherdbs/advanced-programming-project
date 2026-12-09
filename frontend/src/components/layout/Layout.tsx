import { Link, NavLink, Outlet, useLocation } from "react-router";
import { useAuth } from "../../auth/useAuth";
import { PATHS } from "../../routes/paths";
import { Icon } from "../ui/Icon";
import { Logo } from "./Logo";
import { NAV_ITEMS } from "./navItems";
import "./Layout.css";

export function Layout() {
  const { user, logout } = useAuth();
  const { pathname } = useLocation();
  const current = NAV_ITEMS.find((item) => item.to === pathname);

  return (
    <div className="layout">
      <aside className="sidebar">
        <div className="sidebar-logo">
          <Logo />
        </div>

        <p className="sidebar-section">COMMAND CENTER</p>
        <nav className="sidebar-nav">
          {NAV_ITEMS.map((item) => (
            <NavLink
              key={item.to}
              to={item.to}
              end
              className={({ isActive }) =>
                isActive ? "nav-link is-active" : "nav-link"
              }
            >
              <Icon name={item.icon} />
              <span className="nav-label">{item.label}</span>
            </NavLink>
          ))}
        </nav>

        <div className="sidebar-footer">
          <div className="sidebar-status">
            <p className="sidebar-status-ok">● All systems operational</p>
            <p>Last synced 2 min ago</p>
            <p>Europe / Paris · CET</p>
          </div>
          <p className="sidebar-copy">Solvana Pharma © 2026</p>
        </div>
      </aside>

      <div className="layout-main">
        <header className="header">
          <h2 className="header-title">{current?.label}</h2>

          <div className="header-right">
            <select className="select header-scope" aria-label="Site scope">
              <option>All sites · France</option>
            </select>

            <Link to={PATHS.alerts} className="header-bell" aria-label="Alerts">
              <Icon name="alerts" />
              <span className="header-bell-count">12</span>
            </Link>

            <div className="header-user">
              <p className="header-user-name">{user?.name}</p>
              <p className="header-user-role">{user?.role} · All sites</p>
            </div>

            <button type="button" className="header-logout" onClick={logout}>
              <Icon name="logout" size={18} />
              Log out
            </button>
          </div>
        </header>

        <main className="layout-content">
          <Outlet />
        </main>
      </div>
    </div>
  );
}
