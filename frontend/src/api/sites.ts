import type { Site } from "../types/site";
import { api, ApiError } from "./client";

// TODO: set to false or delete once the backend serves GET /sites.
const USE_MOCK = true;

const MOCK_SITES: Site[] = [
  {
    id: 1,
    name: "DC FR (Lyon)",
    address: "12 rue de la Logistique",
    postCode: "69007",
    country: "FR",
    active: true,
    type: "DISTRIBUTION_CENTER",
  },
  {
    id: 12,
    name: "Pharmacy Lyon Croix-Rousse",
    address: "4 place de la Croix-Rousse",
    postCode: "69004",
    country: "FR",
    active: true,
    type: "CLIENT",
  },
  {
    id: 19,
    name: "Pharmacy Marseille",
    address: "27 boulevard Longchamp",
    postCode: "13001",
    country: "FR",
    active: true,
    type: "CLIENT",
  },
];

export function getSites(): Promise<Site[]> {
  if (USE_MOCK) return Promise.resolve(MOCK_SITES);
  return api.get<Site[]>("/sites");
}

export function getSite(id: number): Promise<Site> {
  if (USE_MOCK) {
    const site = MOCK_SITES.find((s) => s.id === id);
    return site
      ? Promise.resolve(site)
      : Promise.reject(new ApiError(404, `Site ${id} not found`));
  }
  return api.get<Site>(`/sites/${id}`);
}
