import { useAuth } from "../../auth/useAuth";
import { useNavigate } from "react-router";

import { PATHS } from "../../routes/paths";

export function LoginPage() {
  const { user, login, logout } = useAuth();
  const navigate = useNavigate();

  const handleDemoLogin = () => {
    login({ name: "Demo user", role: "demo" }, "fake-token");
    navigate(PATHS.dashboard);
  };

  return (
    <div>
      <h1>Login</h1>
      <p>Logged in as: {user ? user.name : "nobody"}</p>
      <button type="button" onClick={handleDemoLogin}>
        Demo login
      </button>
      <button type="button" onClick={logout}>
        Log out
      </button>
    </div>
  );
}
