export type UserRole = "customer" | "provider" | "admin";
export type BookingStatus =
  | "requested"
  | "confirmed"
  | "in_progress"
  | "completed"
  | "canceled";
export type QuoteStatus = "new" | "reviewing" | "quoted" | "accepted" | "declined";
export type PaymentStatus = "requires_payment_method" | "requires_capture" | "paid" | "failed" | "refunded";
export type NotificationType = "booking" | "quote" | "payment" | "review" | "system";

export interface User {
  id: string;
  name: string;
  email: string;
  passwordHash: string;
  role: UserRole;
  phone?: string;
  createdAt: string;
  updatedAt: string;
}

export type PublicUser = Omit<User, "passwordHash">;

export interface CustomerProfile {
  id: string;
  userId: string;
  defaultAddress?: string;
  city?: string;
  country?: string;
  preferredCurrency: string;
  preferredContactMethod?: "phone" | "email" | "sms" | "whatsapp";
  createdAt: string;
  updatedAt: string;
}

export interface ProviderProfile {
  id: string;
  userId: string;
  businessName: string;
  tagline: string;
  bio: string;
  serviceArea: string;
  country: string;
  rating: number;
  completedJobs: number;
  verified: boolean;
  responseTime: string;
  insurance: string;
  createdAt: string;
  updatedAt: string;
}

export interface ServiceCategory {
  id: string;
  name: string;
  description: string;
  iconName: string;
}

export interface Service {
  id: string;
  providerId: string;
  categoryId: string;
  name: string;
  description: string;
  startingPrice: number;
  currency: string;
  durationMinutes: number;
  includes: string[];
  requiresQuote: boolean;
  createdAt: string;
  updatedAt: string;
}

export interface Booking {
  id: string;
  customerId: string;
  providerId: string;
  serviceId: string;
  scheduledAt: string;
  address: string;
  status: BookingStatus;
  notes?: string;
  estimatedTotal: number;
  currency: string;
  trackingSteps: Array<{
    title: string;
    status: "done" | "current" | "upcoming";
    timestamp?: string;
  }>;
  createdAt: string;
  updatedAt: string;
}

export interface QuoteRequest {
  id: string;
  customerId: string;
  providerId?: string;
  categoryId: string;
  serviceId?: string;
  description: string;
  address: string;
  photos: string[];
  preferredDate?: string;
  status: QuoteStatus;
  estimatedAmount?: number;
  currency?: string;
  createdAt: string;
  updatedAt: string;
}

export interface Payment {
  id: string;
  customerId: string;
  bookingId?: string;
  quoteRequestId?: string;
  amount: number;
  currency: string;
  status: PaymentStatus;
  provider: string;
  clientSecret: string;
  createdAt: string;
}

export interface Review {
  id: string;
  customerId: string;
  providerId: string;
  serviceId?: string;
  bookingId?: string;
  rating: number;
  comment: string;
  createdAt: string;
}

export interface Notification {
  id: string;
  userId: string;
  type: NotificationType;
  title: string;
  body: string;
  isRead: boolean;
  createdAt: string;
}
