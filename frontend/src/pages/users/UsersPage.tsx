import { Button } from "../../components/ui/Button";
import { PageHeader } from "../../components/ui/PageHeader";
import { StatusBadge } from "../../components/ui/StatusBadge";
import { TableCard } from "../../components/ui/TableCard";

const ROWS = [
  {
    name: "Camille Laurent",
    email: "camille.laurent@solvana.fr",
    role: "Administrator",
    scope: "France",
    active: true,
  },
  {
    name: "Hugo Petit",
    email: "hugo.petit@solvana.fr",
    role: "Warehouse staff",
    scope: "Lyon Central Warehouse",
    active: true,
  },
  {
    name: "Sofia Martin",
    email: "sofia.martin@solvana.fr",
    role: "Logistics planner",
    scope: "South-East region",
    active: true,
  },
  {
    name: "Dr Léa Moreau",
    email: "lea.moreau@solvana.fr",
    role: "Quality staff",
    scope: "France",
    active: true,
  },
  {
    name: "Thomas Bernard",
    email: "thomas.bernard@hopital-nord.fr",
    role: "External partner",
    scope: "Hôpital Nord Pharmacy",
    active: true,
  },
  {
    name: "Emma Roux",
    email: "emma.roux@solvana.fr",
    role: "Warehouse staff",
    scope: "Marseille Hub",
    active: true,
  },
  {
    name: "Lucas Fournier",
    email: "lucas.fournier@solvana.fr",
    role: "Logistics planner",
    scope: "South-East region",
    active: false,
  },
  {
    name: "Nadia Benali",
    email: "nadia.benali@solvana.fr",
    role: "Quality staff",
    scope: "Lyon Central Warehouse",
    active: true,
  },
];

export function UsersPage() {
  return (
    <>
      <PageHeader
        title="User management"
        subtitle="Control access by role, site and region. Accounts are administrator-managed."
        actions={<Button>+ Create user</Button>}
      />

      <TableCard
        searchPlaceholder="Search name or email…"
        filters={["All roles", "All sites", "All statuses"]}
        summary="Showing 1–8 of 42 users"
      >
        <table className="data-table">
          <thead>
            <tr>
              <th>User</th>
              <th>Role</th>
              <th>Site / region</th>
              <th>Status</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {ROWS.map((row) => (
              <tr key={row.email}>
                <td className="cell-main">
                  {row.name}
                  <span className="cell-sub">{row.email}</span>
                </td>
                <td>{row.role}</td>
                <td>{row.scope}</td>
                <td>
                  <StatusBadge tone={row.active ? "success" : "neutral"}>
                    {row.active ? "Active" : "Inactive"}
                  </StatusBadge>
                </td>
                <td>
                  <div className="cell-actions">
                    <Button variant="ghost" size="sm">
                      Edit
                    </Button>
                    <Button variant="ghost" size="sm">
                      Reset password
                    </Button>
                    <Button variant="ghost" size="sm">
                      {row.active ? "Deactivate" : "Reactivate"}
                    </Button>
                  </div>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </TableCard>
    </>
  );
}
