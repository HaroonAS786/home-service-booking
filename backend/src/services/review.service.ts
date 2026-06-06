import { db, id, now } from "../data/store";
import { Review, User } from "../models/domain";
import { badRequest, forbidden, notFound } from "../utils/httpError";
import { createNotification } from "./notification.service";

export const createReview = (
  user: User,
  input: {
    providerId: string;
    rating: number;
    comment: string;
    serviceId?: string;
    bookingId?: string;
  }
) => {
  if (user.role !== "customer") {
    throw forbidden("Only customers can leave reviews");
  }

  if (!db.providerProfiles.has(input.providerId)) {
    throw notFound("Provider not found");
  }

  if (input.rating < 1 || input.rating > 5) {
    throw badRequest("Rating must be between 1 and 5");
  }

  const review: Review = {
    id: id(),
    customerId: user.id,
    providerId: input.providerId,
    serviceId: input.serviceId,
    bookingId: input.bookingId,
    rating: input.rating,
    comment: input.comment.trim(),
    createdAt: now()
  };

  db.reviews.set(review.id, review);

  const provider = db.providerProfiles.get(input.providerId);
  if (provider) {
    const providerReviews = [...db.reviews.values()].filter(
      (item) => item.providerId === provider.id
    );
    provider.rating =
      providerReviews.reduce((sum, item) => sum + item.rating, 0) /
      providerReviews.length;
    db.providerProfiles.set(provider.id, provider);

    createNotification({
      userId: provider.userId,
      type: "review",
      title: "New customer review",
      body: `${user.name} left a ${input.rating}-star review.`
    });
  }

  return review;
};
