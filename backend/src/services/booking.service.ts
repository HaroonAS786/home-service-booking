import { db, id, now } from "../data/store";
import { Booking, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";
import { createNotification } from "./notification.service";

const buildTrackingSteps = () => [
  { title: "Request received", status: "done" as const, timestamp: now() },
  { title: "Provider confirmation", status: "current" as const },
  { title: "Service in progress", status: "upcoming" as const },
  { title: "Completed", status: "upcoming" as const }
];

export const createBooking = (
  user: User,
  input: {
    serviceId: string;
    scheduledAt: string;
    address: string;
    notes?: string;
  }
) => {
  if (user.role !== "customer") {
    throw forbidden("Only customers can book services");
  }

  const service = db.services.get(input.serviceId);

  if (!service) {
    throw notFound("Service not found");
  }

  const provider = db.providerProfiles.get(service.providerId);

  if (!provider) {
    throw notFound("Provider not found");
  }

  const createdAt = now();
  const booking: Booking = {
    id: id(),
    customerId: user.id,
    providerId: provider.id,
    serviceId: service.id,
    scheduledAt: input.scheduledAt,
    address: input.address.trim(),
    status: "requested",
    notes: input.notes?.trim(),
    estimatedTotal: service.startingPrice,
    currency: service.currency,
    trackingSteps: buildTrackingSteps(),
    createdAt,
    updatedAt: createdAt
  };

  db.bookings.set(booking.id, booking);

  createNotification({
    userId: user.id,
    type: "booking",
    title: "Booking requested",
    body: `${service.name} has been requested with ${provider.businessName}.`
  });

  createNotification({
    userId: provider.userId,
    type: "booking",
    title: "New booking request",
    body: `${user.name} requested ${service.name}.`
  });

  return booking;
};

export const listMyBookings = (user: User) =>
  [...db.bookings.values()]
    .filter((booking) => {
      if (user.role === "admin" || booking.customerId === user.id) {
        return true;
      }

      const provider = db.providerProfiles.get(booking.providerId);
      return provider?.userId === user.id;
    })
    .sort((a, b) => b.createdAt.localeCompare(a.createdAt))
    .map((booking) => ({
      ...booking,
      service: db.services.get(booking.serviceId),
      provider: db.providerProfiles.get(booking.providerId)
    }));
