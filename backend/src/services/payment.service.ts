import { env } from "../config/env";
import { db, id, now } from "../data/store";
import { Payment, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";
import { createNotification } from "./notification.service";

export const createPaymentIntent = (
  user: User,
  input: {
    amount?: number;
    currency?: string;
    bookingId?: string;
    quoteRequestId?: string;
  }
) => {
  if (user.role !== "customer") {
    throw forbidden("Only customers can create payment intents");
  }

  const booking = input.bookingId ? db.bookings.get(input.bookingId) : undefined;
  const quote = input.quoteRequestId
    ? db.quoteRequests.get(input.quoteRequestId)
    : undefined;

  if (input.bookingId && !booking) {
    throw notFound("Booking not found");
  }

  if (input.quoteRequestId && !quote) {
    throw notFound("Quote request not found");
  }

  const amount = input.amount ?? booking?.estimatedTotal ?? quote?.estimatedAmount ?? 0;
  const currency = input.currency ?? booking?.currency ?? quote?.currency ?? "USD";
  const payment: Payment = {
    id: id(),
    customerId: user.id,
    bookingId: input.bookingId,
    quoteRequestId: input.quoteRequestId,
    amount,
    currency,
    status: "requires_payment_method",
    provider: env.paymentProvider,
    clientSecret: `mock_pi_${id().replace(/-/g, "")}_secret`,
    createdAt: now()
  };

  db.payments.set(payment.id, payment);

  createNotification({
    userId: user.id,
    type: "payment",
    title: "Checkout ready",
    body: `Payment intent created for ${currency} ${amount.toFixed(2)}.`
  });

  return payment;
};
