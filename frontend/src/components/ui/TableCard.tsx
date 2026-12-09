import type { ReactNode } from "react";
import { Icon } from "./Icon";
import "./TableCard.css";

interface TableCardProps {
  searchPlaceholder?: string;
  filters?: string[];
  summary?: string;
  children: ReactNode;
}

export function TableCard({
  searchPlaceholder,
  filters = [],
  summary,
  children,
}: TableCardProps) {
  return (
    <section className="table-card">
      {(searchPlaceholder || filters.length > 0) && (
        <div className="table-toolbar">
          {searchPlaceholder && (
            <label className="table-search">
              <Icon name="search" size={18} />
              <input type="search" placeholder={searchPlaceholder} />
            </label>
          )}
          <div className="table-filters">
            {filters.map((filter) => (
              <select key={filter} aria-label={filter}>
                <option>{filter}</option>
              </select>
            ))}
          </div>
        </div>
      )}

      <div className="table-scroll">{children}</div>

      {summary && (
        <div className="table-footer">
          <span>{summary}</span>
          <div className="table-pages">
            <button type="button">Previous</button>
            <button type="button" className="is-active">
              1
            </button>
            <button type="button">2</button>
            <button type="button">3</button>
            <button type="button">Next</button>
          </div>
        </div>
      )}
    </section>
  );
}
