import { db, id, now } from "../data/store";
import { QuoteRequest, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";
import { createNotification } from "./notification.service";

export const createQuoteRequest = (
  user: User,
  input: {
    categoryId: string;
    description: string;
    address: string;
    providerId?: string;
    serviceId?: string;
    preferredDate?: string;
    photos?: string[];
  }
) => {
  if (user.role !== "customer") {
    throw forbidden("Only customers can request quotes");
  }

  if (!db.serviceCategories.has(input.categoryId)) {
    throw notFound("Service category not found");
  }

  if (input.providerId && !db.providerProfiles.has(input.providerId)) {
    throw notFound("Provider not found");
  }

  if (input.serviceId && !db.services.has(input.serviceId)) {
    throw notFound("Service not found");
  }

  const createdAt = now();
  const quote: QuoteRequest = {
    id: id(),
    customerId: user.id,
    providerId: input.providerId,
    categoryId: input.categoryId,
    serviceId: input.serviceId,
    description: input.description.trim(),
    address: input.address.trim(),
    photos: input.photos ?? [],
    preferredDate: input.preferredDate,
    status: "new",
    createdAt,
    updatedAt: createdAt
  };

  db.quoteRequests.set(quote.id, quote);

  createNotification({
    userId: user.id,
    type: "quote",
    title: "Quote request sent",
    body: "Providers can now review your request and prepare an estimate."
  });

  if (quote.providerId) {
    const provider = db.providerProfiles.get(quote.providerId);
    if (provider) {
      createNotification({
        userId: provider.userId,
        type: "quote",
        title: "New quote request",
        body: `${user.name} requested a quote.`
      });
    }
  }

  return quote;
};

export const listMyQuotes = (user: User) =>
  [...db.quoteRequests.values()]
    .filter((quote) => {
      if (user.role === "admin" || quote.customerId === user.id) {
        return true;
      }

      const provider = quote.providerId
        ? db.providerProfiles.get(quote.providerId)
        : undefined;
      return provider?.userId === user.id;
    })
    .sort((a, b) => b.createdAt.localeCompare(a.createdAt))
    .map((quote) => ({
      ...quote,
      category: db.serviceCategories.get(quote.categoryId),
      service: quote.serviceId ? db.services.get(quote.serviceId) : undefined,
      provider: quote.providerId ? db.providerProfiles.get(quote.providerId) : undefined
    }));
