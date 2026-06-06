import { db } from "../data/store";
import { Service } from "../models/domain";
import { notFound } from "../utils/httpError";
import { enrichProvider } from "./provider.service";

export const listCategories = () =>
  [...db.serviceCategories.values()].sort((a, b) => a.name.localeCompare(b.name));

export const enrichService = (service: Service) => {
  const provider = db.providerProfiles.get(service.providerId);
  const category = db.serviceCategories.get(service.categoryId);

  return {
    ...service,
    provider: provider ? enrichProvider(provider) : undefined,
    category
  };
};

export const listServices = (filters: {
  categoryId?: string;
  providerId?: string;
  country?: string;
  q?: string;
}) => {
  const query = filters.q?.trim().toLowerCase();

  return [...db.services.values()]
    .filter((service) => {
      if (filters.categoryId && service.categoryId !== filters.categoryId) {
        return false;
      }

      if (filters.providerId && service.providerId !== filters.providerId) {
        return false;
      }

      const provider = db.providerProfiles.get(service.providerId);

      if (
        filters.country &&
        provider?.country.toLowerCase() !== filters.country.toLowerCase()
      ) {
        return false;
      }

      if (!query) {
        return true;
      }

      const category = db.serviceCategories.get(service.categoryId);
      return [
        service.name,
        service.description,
        category?.name,
        provider?.businessName,
        provider?.serviceArea,
        provider?.country
      ]
        .filter(Boolean)
        .some((value) => value!.toLowerCase().includes(query));
    })
    .sort((a, b) => a.startingPrice - b.startingPrice)
    .map(enrichService);
};

export const getService = (serviceId: string) => {
  const service = db.services.get(serviceId);

  if (!service) {
    throw notFound("Service not found");
  }

  return enrichService(service);
};
