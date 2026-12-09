import { useAuth } from "../../auth/useAuth";

export function LoginPage() {
  const { user, login, logout } = useAuth();

  return (
    <div>
      <h1>Login</h1>
      <p>Logged in as: {user ? user.name : "nobody"}</p>
      <button
        type="button"
        onClick={() => login({ name: "Demo user", role: "demo" }, "fake-token")}
      >
        Demo login
      </button>
      <button type="button" onClick={logout}>
        Log out
      </button>
    </div>
  );
}
