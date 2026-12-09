import type { FormEvent } from "react";
import { useNavigate } from "react-router";
import { useAuth } from "../../auth/useAuth";
import { Logo } from "../../components/layout/Logo";
import { Button } from "../../components/ui/Button";
import { PATHS } from "../../routes/paths";
import "./LoginPage.css";

const NETWORK = [
  { type: "Warehouse", name: "Lyon Central" },
  { type: "Distribution hub", name: "Marseille" },
  { type: "Pharmacy", name: "Hôpital Nord" },
];

export function LoginPage() {
  const { login } = useAuth();
  const navigate = useNavigate();

  // Temporary demo login until api/auth.ts exists.
  const handleSubmit = (event: FormEvent) => {
    event.preventDefault();
    login({ name: "Demo user", role: "demo" }, "fake-token");
    navigate(PATHS.dashboard);
  };

  return (
    <div className="login">
      <aside className="login-brand">
        <Logo variant="dark" />

        <div className="login-hero">
          <p className="login-eyebrow">SOLVANA PHARMA / OPERATIONS PLATFORM</p>
          <h1 className="login-title">
            Supply Chain
            <br />
            Command Center
          </h1>
          <p className="login-tagline">
            The right medicine.
            <br />
            The right place. Every time.
          </p>
        </div>

        <div className="login-network">
          <p className="login-eyebrow">ONE CONNECTED NETWORK</p>
          <ol className="login-nodes">
            {NETWORK.map((node) => (
              <li key={node.name} className="login-node">
                <span className="login-node-dot" />
                <span className="login-node-type">{node.type}</span>
                <span className="login-node-name">{node.name}</span>
              </li>
            ))}
          </ol>
        </div>

        <p className="login-brand-footer">
          Visibility. Traceability. Confidence.
        </p>
      </aside>

      <main className="login-main">
        <form className="login-form" onSubmit={handleSubmit}>
          <p className="login-secure">SECURE WORKSPACE</p>
          <h2 className="login-welcome">Welcome back</h2>
          <p className="muted login-intro">Log in to your Solvana workspace.</p>

          <label className="field">
            <span className="field-label">Email address</span>
            <input
              className="input"
              type="email"
              name="email"
              placeholder="name@solvana.fr"
              autoComplete="username"
            />
          </label>

          <label className="field">
            <span className="field-label">Password</span>
            <input
              className="input"
              type="password"
              name="password"
              placeholder="••••••••••••"
              autoComplete="current-password"
            />
          </label>

          <Button type="submit" className="login-submit">
            Log in
          </Button>

          <p className="muted login-help">
            Need access? Contact your administrator.
            <br />
            Accounts are created by an administrator.
          </p>
        </form>

        <p className="muted login-legal">
          Authorized personnel only · Access is audited
        </p>
      </main>
    </div>
  );
}
