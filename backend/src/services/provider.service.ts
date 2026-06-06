import { db, toPublicUser } from "../data/store";
import { ProviderProfile } from "../models/domain";
import { notFound } from "../utils/httpError";

export const enrichProvider = (provider: ProviderProfile) => {
  const user = db.users.get(provider.userId);
  const services = [...db.services.values()].filter(
    (service) => service.providerId === provider.id
  );
  const reviews = [...db.reviews.values()].filter(
    (review) => review.providerId === provider.id
  );

  return {
    ...provider,
    user: user ? toPublicUser(user) : undefined,
    services,
    reviews
  };
};

export const getProvider = (providerId: string) => {
  const provider = db.providerProfiles.get(providerId);

  if (!provider) {
    throw notFound("Provider not found");
  }

  return enrichProvider(provider);
};
