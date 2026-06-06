import { randomUUID } from "node:crypto";
import bcrypt from "bcryptjs";
import {
  Booking,
  CustomerProfile,
  Notification,
  Payment,
  ProviderProfile,
  PublicUser,
  QuoteRequest,
  Review,
  Service,
  ServiceCategory,
  User
} from "../models/domain";

export const now = () => new Date().toISOString();
export const id = () => randomUUID();

export const db = {
  users: new Map<string, User>(),
  customerProfiles: new Map<string, CustomerProfile>(),
  providerProfiles: new Map<string, ProviderProfile>(),
  serviceCategories: new Map<string, ServiceCategory>(),
  services: new Map<string, Service>(),
  bookings: new Map<string, Booking>(),
  quoteRequests: new Map<string, QuoteRequest>(),
  payments: new Map<string, Payment>(),
  reviews: new Map<string, Review>(),
  notifications: new Map<string, Notification>()
};

export const toPublicUser = (user: User): PublicUser => {
  const { passwordHash: _passwordHash, ...publicUser } = user;
  return publicUser;
};

const addDays = (days: number, hour: number, minute = 0) => {
  const date = new Date();
  date.setDate(date.getDate() + days);
  date.setHours(hour, minute, 0, 0);
  return date.toISOString();
};

const createSeedUser = async (
  name: string,
  email: string,
  role: User["role"],
  phone?: string
) => {
  const createdAt = now();
  const user: User = {
    id: id(),
    name,
    email,
    role,
    phone,
    passwordHash: await bcrypt.hash("password123", 10),
    createdAt,
    updatedAt: createdAt
  };

  db.users.set(user.id, user);
  return user;
};

const seedCategories = () => {
  const categories: ServiceCategory[] = [
    {
      id: "cleaning",
      name: "Cleaning",
      description: "Home, apartment, move-out, and recurring cleaning.",
      iconName: "cleaning_services"
    },
    {
      id: "hvac",
      name: "HVAC",
      description: "AC repair, heating tune-ups, duct checks, and installs.",
      iconName: "ac_unit"
    },
    {
      id: "plumbing",
      name: "Plumbing",
      description: "Leaks, drains, fixture installs, and emergency repairs.",
      iconName: "plumbing"
    },
    {
      id: "handyman",
      name: "Handyman",
      description: "Repairs, mounting, assembly, drywall, and odd jobs.",
      iconName: "handyman"
    },
    {
      id: "lawn-care",
      name: "Lawn Care",
      description: "Mowing, edging, cleanup, irrigation, and maintenance.",
      iconName: "grass"
    },
    {
      id: "pest-control",
      name: "Pest Control",
      description: "Inspection and treatment for common household pests.",
      iconName: "pest_control"
    }
  ];

  categories.forEach((category) => db.serviceCategories.set(category.id, category));
};

const createProvider = async (input: {
  name: string;
  email: string;
  businessName: string;
  tagline: string;
  bio: string;
  serviceArea: string;
  country: string;
  rating: number;
  completedJobs: number;
  responseTime: string;
  insurance: string;
}) => {
  const user = await createSeedUser(input.name, input.email, "provider");
  const createdAt = now();
  const provider: ProviderProfile = {
    id: id(),
    userId: user.id,
    businessName: input.businessName,
    tagline: input.tagline,
    bio: input.bio,
    serviceArea: input.serviceArea,
    country: input.country,
    rating: input.rating,
    completedJobs: input.completedJobs,
    verified: true,
    responseTime: input.responseTime,
    insurance: input.insurance,
    createdAt,
    updatedAt: createdAt
  };

  db.providerProfiles.set(provider.id, provider);
  return provider;
};

const createService = (input: {
  providerId: string;
  categoryId: string;
  name: string;
  description: string;
  startingPrice: number;
  currency: string;
  durationMinutes: number;
  includes: string[];
  requiresQuote?: boolean;
}) => {
  const createdAt = now();
  const service: Service = {
    id: id(),
    providerId: input.providerId,
    categoryId: input.categoryId,
    name: input.name,
    description: input.description,
    startingPrice: input.startingPrice,
    currency: input.currency,
    durationMinutes: input.durationMinutes,
    includes: input.includes,
    requiresQuote: input.requiresQuote ?? false,
    createdAt,
    updatedAt: createdAt
  };

  db.services.set(service.id, service);
  return service;
};

export const seedDemoData = async () => {
  if (db.users.size > 0) {
    return;
  }

  seedCategories();

  await createSeedUser("Marketplace Admin", "admin@homeserve.test", "admin");

  const customer = await createSeedUser(
    "Jordan Taylor",
    "customer@homeserve.test",
    "customer",
    "+1 555 0144"
  );
  const createdAt = now();
  db.customerProfiles.set(customer.id, {
    id: id(),
    userId: customer.id,
    defaultAddress: "120 Maple Street",
    city: "Austin",
    country: "United States",
    preferredCurrency: "USD",
    preferredContactMethod: "sms",
    createdAt,
    updatedAt: createdAt
  });

  const cleaningProvider = await createProvider({
    name: "Ava Brooks",
    email: "ava@brightnest.test",
    businessName: "BrightNest Cleaning Co.",
    tagline: "Reliable cleaners for busy homes and short-term rentals.",
    bio: "Vetted cleaning crews with supplies, recurring plans, and move-out service coverage.",
    serviceArea: "Austin metro",
    country: "United States",
    rating: 4.9,
    completedJobs: 1240,
    responseTime: "Usually responds in 12 minutes",
    insurance: "General liability insured"
  });

  const hvacProvider = await createProvider({
    name: "Marcus Reed",
    email: "marcus@climateguard.test",
    businessName: "ClimateGuard HVAC",
    tagline: "Fast AC repair and seasonal tune-ups.",
    bio: "Licensed HVAC technicians for residential AC, heating, diagnostics, and installs.",
    serviceArea: "Dubai, Abu Dhabi, and nearby communities",
    country: "United Arab Emirates",
    rating: 4.8,
    completedJobs: 890,
    responseTime: "Usually responds in 20 minutes",
    insurance: "Licensed and insured"
  });

  const plumbingProvider = await createProvider({
    name: "Oliver Price",
    email: "oliver@flowfix.test",
    businessName: "FlowFix Plumbing",
    tagline: "Same-day plumbing for leaks, drains, and fixtures.",
    bio: "Local plumbing team for urgent repairs, installations, and preventative maintenance.",
    serviceArea: "Greater London",
    country: "United Kingdom",
    rating: 4.7,
    completedJobs: 760,
    responseTime: "Usually responds in 18 minutes",
    insurance: "Public liability insured"
  });

  createService({
    providerId: cleaningProvider.id,
    categoryId: "cleaning",
    name: "Standard Home Cleaning",
    description: "Kitchen, bathrooms, floors, dusting, and general tidy-up for homes and apartments.",
    startingPrice: 89,
    currency: "USD",
    durationMinutes: 150,
    includes: ["Kitchen and bathrooms", "Dusting and floors", "Supplies included"]
  });

  createService({
    providerId: cleaningProvider.id,
    categoryId: "cleaning",
    name: "Move-Out Deep Clean",
    description: "Detailed cleaning for move-outs, rental turnover, and listing preparation.",
    startingPrice: 249,
    currency: "USD",
    durationMinutes: 300,
    includes: ["Inside cabinets", "Baseboards", "Appliance exterior"],
    requiresQuote: true
  });

  createService({
    providerId: hvacProvider.id,
    categoryId: "hvac",
    name: "AC Diagnostic Visit",
    description: "On-site inspection for cooling issues, airflow problems, and system faults.",
    startingPrice: 199,
    currency: "AED",
    durationMinutes: 90,
    includes: ["System inspection", "Issue diagnosis", "Repair estimate"]
  });

  createService({
    providerId: plumbingProvider.id,
    categoryId: "plumbing",
    name: "Leak Repair Callout",
    description: "Plumber visit for visible leaks, dripping fixtures, and minor pipe repairs.",
    startingPrice: 95,
    currency: "GBP",
    durationMinutes: 90,
    includes: ["Leak assessment", "Minor repair labor", "Parts quote if needed"]
  });

  createService({
    providerId: plumbingProvider.id,
    categoryId: "handyman",
    name: "Fixture Install",
    description: "Install faucets, shelves, curtain rods, mirrors, and small fixtures.",
    startingPrice: 75,
    currency: "GBP",
    durationMinutes: 120,
    includes: ["Basic install", "Hardware check", "Area cleanup"]
  });

  db.notifications.set(id(), {
    id: id(),
    userId: customer.id,
    type: "system",
    title: "Welcome to HomeServe",
    body: "Browse verified local providers and book home services in minutes.",
    isRead: false,
    createdAt: now()
  });

  const firstService = [...db.services.values()][0];
  if (firstService) {
    const booking: Booking = {
      id: id(),
      customerId: customer.id,
      providerId: firstService.providerId,
      serviceId: firstService.id,
      scheduledAt: addDays(2, 10),
      address: "120 Maple Street, Austin, TX",
      status: "confirmed",
      notes: "Please bring eco-friendly cleaning supplies.",
      estimatedTotal: firstService.startingPrice,
      currency: firstService.currency,
      trackingSteps: [
        { title: "Request received", status: "done", timestamp: now() },
        { title: "Provider confirmed", status: "current", timestamp: now() },
        { title: "Service in progress", status: "upcoming" },
        { title: "Completed", status: "upcoming" }
      ],
      createdAt,
      updatedAt: createdAt
    };
    db.bookings.set(booking.id, booking);
  }
};
