// Provisional contract to be matched with the backend.

// Site is abstract in the diagram.
// TODO(0.5): how does the JSON say if a site is a DC or a client? (assumed: `type`)
export type SiteType = "DISTRIBUTION_CENTER" | "CLIENT";

export interface Site {
  id: number;
  name: string;
  address: string;
  postCode: string;
  country: string;
  active: boolean;
  type: SiteType;
}

export interface DistributionCenter extends Site {
  type: "DISTRIBUTION_CENTER";
  capacity: number;
  coldStorage: boolean;
}

export interface Client extends Site {
  type: "CLIENT";
  clientType: string;
}
