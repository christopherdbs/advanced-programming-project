import { Link } from "react-router";
import { PATHS } from "../routes/paths";

export function NotFoundPage() {
  return (
    <div>
      <h1>Page not found</h1>
      <Link to={PATHS.dashboard}>Back to the dashboard</Link>
    </div>
  );
}
