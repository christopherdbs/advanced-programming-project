import "./Logo.css";

interface LogoProps {
  variant?: "light" | "dark";
}

export function Logo({ variant = "light" }: LogoProps) {
  return (
    <div className={`logo logo-${variant}`}>
      <span className="logo-mark" aria-hidden="true">
        <svg viewBox="0 0 24 24" width="16" height="16">
          <path
            d="M12 4v16M4 12h16"
            stroke="currentColor"
            strokeWidth="3.5"
            strokeLinecap="round"
          />
        </svg>
      </span>
      <span className="logo-text">
        <span className="logo-name">solvana</span>
        <span className="logo-sub">PHARMA</span>
      </span>
    </div>
  );
}
