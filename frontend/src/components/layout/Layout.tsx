import { Outlet } from "react-router";
import { useAuth } from "../../auth/useAuth";

export function Layout() {
  const { user, logout } = useAuth();

  return (
    <div className="layout">
      <aside className="layout-sidebar">{/* TODO: navigation links */}</aside>

      <div className="layout-main">
        <header className="layout-header">
          <span>{user?.name}</span>
          <button type="button" onClick={logout}>
            Log out
          </button>
        </header>

        <main className="layout-content">
          <Outlet />
        </main>
      </div>
    </div>
  );
}
