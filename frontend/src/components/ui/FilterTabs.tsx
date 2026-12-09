import "./FilterTabs.css";

interface FilterTab {
  label: string;
  count?: number;
}

interface FilterTabsProps {
  tabs: FilterTab[];
  active: string;
}

export function FilterTabs({ tabs, active }: FilterTabsProps) {
  return (
    <div className="filter-tabs" role="tablist">
      {tabs.map((tab) => (
        <button
          key={tab.label}
          type="button"
          role="tab"
          aria-selected={tab.label === active}
          className={
            tab.label === active ? "filter-tab is-active" : "filter-tab"
          }
        >
          {tab.label}
          {tab.count !== undefined && (
            <span className="filter-tab-count">{tab.count}</span>
          )}
        </button>
      ))}
    </div>
  );
}
