import type { ReactNode } from "react";
import type { Tone } from "./StatusBadge";
import "./Banner.css";

interface BannerProps {
  tone: Tone;
  title: string;
  children?: ReactNode;
  action?: ReactNode;
}

export function Banner({ tone, title, children, action }: BannerProps) {
  return (
    <div className={`banner banner-${tone}`}>
      <div>
        <p className="banner-title">{title}</p>
        {children && <p className="banner-text">{children}</p>}
      </div>
      {action}
    </div>
  );
}
