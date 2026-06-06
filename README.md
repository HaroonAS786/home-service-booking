# Home Services Booking MVP

A demo-ready MVP for cleaning companies, HVAC businesses, plumbing companies, handyman services, lawn care businesses, pest control companies, and local service providers.

The workspace is split into:

- `backend/` - Node.js and TypeScript API with JWT authentication and role-based access.
- `mobile/` - Flutter mobile app source with a clean local-business booking UI.
- `docs/` - API request examples for manual testing.

## Mobile Features

- Splash screen and customer onboarding
- Login and signup for customers and providers
- Home screen with service categories
- Service listing and service details
- Provider profile with trust signals
- Booking calendar and appointment flow
- Quote request form
- Payment-ready checkout screen
- Booking tracking screen
- Notifications screen
- Customer profile screen

## Backend Features

- Customer, service provider, and admin authentication
- Service category and service discovery
- Provider profile responses
- Booking management
- Quote request management
- Payment-ready intent structure
- Push notification-ready notification model
- Admin-ready dashboard API

## Backend Setup

```bash
cd home-services-booking-mvp/backend
cp .env.example .env
npm install
npm run dev
```

The API starts on `http://127.0.0.1:4200` by default.

## Seeded Demo Accounts

All seeded accounts use password `password123`.

- Admin: `admin@homeserve.test`
- Customer: `customer@homeserve.test`
- Provider: `ava@brightnest.test`
- Provider: `marcus@climateguard.test`
- Provider: `oliver@flowfix.test`

Seeded provider examples cover U.S., U.K., and UAE service markets.

## Flutter Setup

Flutter is not installed in this current environment, so native platform folders were not generated here. On a machine with Flutter installed:

```bash
cd home-services-booking-mvp/mobile
flutter create .
flutter pub get
flutter run
```

The `lib/` source and `pubspec.yaml` are already prepared. If `flutter create .` asks about overwriting files, keep the existing `lib/` and `pubspec.yaml` versions from this project.

## API Endpoints

- `POST /auth/register`
- `POST /auth/login`
- `GET /services/categories`
- `GET /services`
- `GET /services/:id`
- `GET /providers/:id`
- `POST /bookings`
- `GET /bookings/my`
- `POST /quotes`
- `GET /quotes/my`
- `POST /payments/create-intent`
- `POST /reviews`

Additional API:

- `GET /notifications`
- `GET /admin/dashboard`

## Data Models

The TypeScript domain models live in `backend/src/models/domain.ts`:

- `User`
- `CustomerProfile`
- `ProviderProfile`
- `ServiceCategory`
- `Service`
- `Booking`
- `QuoteRequest`
- `Payment`
- `Review`
- `Notification`

The MVP uses in-memory storage for fast demos. Replace `backend/src/data/store.ts` with a real repository layer when moving toward production.

## Suggested Production Next Steps

- Add PostgreSQL with Prisma or Drizzle.
- Integrate Stripe, Checkout.com, Adyen, or local payment providers.
- Add provider-side service and availability management screens.
- Add push notifications through Firebase Cloud Messaging or OneSignal.
- Add geocoding, service radius matching, and provider dispatch.
- Add admin dashboards for providers, bookings, revenue, and disputes.
