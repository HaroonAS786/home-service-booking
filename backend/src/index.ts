import { createServer, IncomingMessage, ServerResponse } from "node:http";
import jwt from "jsonwebtoken";
import { ZodError, z } from "zod";
import { env } from "./config/env";
import { db, seedDemoData } from "./data/store";
import { User, UserRole } from "./models/domain";
import { loginUser, registerUser } from "./services/auth.service";
import { createBooking, listMyBookings } from "./services/booking.service";
import { listNotifications } from "./services/notification.service";
import { createPaymentIntent } from "./services/payment.service";
import { getProvider } from "./services/provider.service";
import { createQuoteRequest, listMyQuotes } from "./services/quote.service";
import { createReview } from "./services/review.service";
import { getService, listCategories, listServices } from "./services/service.service";
import { HttpError, forbidden } from "./utils/httpError";

const maxBodyBytes = 2 * 1024 * 1024;

interface RequestContext {
  req: IncomingMessage;
  res: ServerResponse;
  params: Record<string, string>;
  query: URLSearchParams;
  body: unknown;
  user?: User;
}

interface RouteResponse {
  __routeResponse: true;
  status: number;
  body: unknown;
}

interface Route {
  method: string;
  path: string;
  pattern: RegExp;
  keys: string[];
  auth?: boolean;
  roles?: UserRole[];
  handler: (context: RequestContext) => Promise<unknown> | unknown;
}

const registerSchema = z.object({
  name: z.string().min(2),
  email: z.string().email(),
  password: z.string().min(8),
  role: z.enum(["customer", "provider", "admin"]).optional(),
  phone: z.string().optional()
});

const loginSchema = z.object({
  email: z.string().email(),
  password: z.string().min(1)
});

const bookingSchema = z.object({
  serviceId: z.string().min(1),
  scheduledAt: z.string().min(1),
  address: z.string().min(5),
  notes: z.string().optional()
});

const quoteSchema = z.object({
  categoryId: z.string().min(1),
  description: z.string().min(8),
  address: z.string().min(5),
  providerId: z.string().optional(),
  serviceId: z.string().optional(),
  preferredDate: z.string().optional(),
  photos: z.array(z.string()).optional()
});

const paymentIntentSchema = z.object({
  amount: z.number().positive().optional(),
  currency: z.string().min(3).max(3).optional(),
  bookingId: z.string().optional(),
  quoteRequestId: z.string().optional()
});

const reviewSchema = z.object({
  providerId: z.string().min(1),
  rating: z.number().min(1).max(5),
  comment: z.string().min(3),
  serviceId: z.string().optional(),
  bookingId: z.string().optional()
});

const escapeRegex = (value: string) =>
  value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

const makeRoute = (
  method: string,
  path: string,
  handler: Route["handler"],
  options: Pick<Route, "auth" | "roles"> = {}
): Route => {
  const keys: string[] = [];
  const segments = path.split("/").filter(Boolean);
  const pattern =
    segments.length === 0
      ? /^\/?$/
      : new RegExp(
          `^/${segments
            .map((segment) => {
              if (segment.startsWith(":")) {
                keys.push(segment.slice(1));
                return "([^/]+)";
              }
              return escapeRegex(segment);
            })
            .join("/")}/?$`
        );

  return { method, path, pattern, keys, handler, ...options };
};

const created = (body: unknown): RouteResponse => ({
  __routeResponse: true,
  status: 201,
  body
});

const routes: Route[] = [
  makeRoute("GET", "/health", () => ({
    status: "ok",
    service: "home-services-booking-backend",
    paymentProvider: env.paymentProvider,
    pushProvider: env.pushProvider
  })),
  makeRoute("POST", "/auth/register", async ({ body }) =>
    created(await registerUser(registerSchema.parse(body)))
  ),
  makeRoute("POST", "/auth/login", async ({ body }) =>
    loginUser(loginSchema.parse(body))
  ),
  makeRoute("GET", "/services/categories", () => listCategories()),
  makeRoute("GET", "/services", ({ query }) =>
    listServices({
      categoryId: query.get("categoryId") ?? undefined,
      providerId: query.get("providerId") ?? undefined,
      country: query.get("country") ?? undefined,
      q: query.get("q") ?? undefined
    })
  ),
  makeRoute("GET", "/services/:id", ({ params }) => getService(params.id)),
  makeRoute("GET", "/providers/:id", ({ params }) => getProvider(params.id)),
  makeRoute(
    "POST",
    "/bookings",
    ({ body, user }) => created(createBooking(user!, bookingSchema.parse(body))),
    { auth: true, roles: ["customer"] }
  ),
  makeRoute("GET", "/bookings/my", ({ user }) => listMyBookings(user!), {
    auth: true,
    roles: ["customer", "provider", "admin"]
  }),
  makeRoute(
    "POST",
    "/quotes",
    ({ body, user }) => created(createQuoteRequest(user!, quoteSchema.parse(body))),
    { auth: true, roles: ["customer"] }
  ),
  makeRoute("GET", "/quotes/my", ({ user }) => listMyQuotes(user!), {
    auth: true,
    roles: ["customer", "provider", "admin"]
  }),
  makeRoute(
    "POST",
    "/payments/create-intent",
    ({ body, user }) =>
      created(createPaymentIntent(user!, paymentIntentSchema.parse(body))),
    { auth: true, roles: ["customer"] }
  ),
  makeRoute(
    "POST",
    "/reviews",
    ({ body, user }) => created(createReview(user!, reviewSchema.parse(body))),
    { auth: true, roles: ["customer"] }
  ),
  makeRoute("GET", "/notifications", ({ user }) => listNotifications(user!), {
    auth: true,
    roles: ["customer", "provider", "admin"]
  }),
  makeRoute(
    "GET",
    "/admin/dashboard",
    () => ({
      users: db.users.size,
      customers: db.customerProfiles.size,
      providers: db.providerProfiles.size,
      categories: db.serviceCategories.size,
      services: db.services.size,
      bookings: db.bookings.size,
      quotes: db.quoteRequests.size,
      payments: db.payments.size,
      reviews: db.reviews.size,
      revenueReadyTotal: [...db.payments.values()].reduce(
        (sum, payment) => sum + payment.amount,
        0
      )
    }),
    { auth: true, roles: ["admin"] }
  )
];

const isRouteResponse = (value: unknown): value is RouteResponse =>
  typeof value === "object" &&
  value !== null &&
  "__routeResponse" in value &&
  value.__routeResponse === true;

const setCorsHeaders = (req: IncomingMessage, res: ServerResponse) => {
  const origin = req.headers.origin;

  if (env.corsOrigin === "*") {
    res.setHeader("Access-Control-Allow-Origin", "*");
  } else if (origin && env.corsOrigin.includes(origin)) {
    res.setHeader("Access-Control-Allow-Origin", origin);
  }

  res.setHeader("Access-Control-Allow-Credentials", "true");
  res.setHeader("Access-Control-Allow-Methods", "GET,POST,OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "Content-Type,Authorization");
};

const sendJson = (res: ServerResponse, status: number, body: unknown) => {
  res.statusCode = status;
  res.setHeader("Content-Type", "application/json; charset=utf-8");
  res.end(JSON.stringify(body));
};

const readRawBody = async (req: IncomingMessage) =>
  new Promise<Buffer>((resolve, reject) => {
    const chunks: Buffer[] = [];
    let size = 0;

    req.on("data", (chunk: Buffer) => {
      size += chunk.length;
      if (size > maxBodyBytes) {
        reject(new HttpError(413, "Request body is too large"));
        req.destroy();
        return;
      }
      chunks.push(chunk);
    });

    req.on("end", () => resolve(Buffer.concat(chunks)));
    req.on("error", reject);
  });

const parseJsonBody = (rawBody: Buffer, contentType: string) => {
  if (rawBody.length === 0 || !contentType.includes("application/json")) {
    return {};
  }

  return JSON.parse(rawBody.toString("utf8"));
};

const authenticate = (req: IncomingMessage) => {
  const header = req.headers.authorization;

  if (!header?.startsWith("Bearer ")) {
    throw new HttpError(401, "Authentication required");
  }

  try {
    const payload = jwt.verify(header.slice("Bearer ".length), env.jwtSecret) as {
      sub: string;
    };
    const user = db.users.get(payload.sub);

    if (!user) {
      throw new HttpError(401, "User no longer exists");
    }

    return user;
  } catch (error) {
    if (error instanceof HttpError) {
      throw error;
    }
    throw new HttpError(401, "Invalid or expired token");
  }
};

const resolveRoute = (method: string, pathname: string) => {
  for (const route of routes) {
    if (route.method !== method) {
      continue;
    }

    const match = route.pattern.exec(pathname);
    if (!match) {
      continue;
    }

    const params = route.keys.reduce<Record<string, string>>((acc, key, index) => {
      acc[key] = decodeURIComponent(match[index + 1]);
      return acc;
    }, {});

    return { route, params };
  }

  return undefined;
};

const handleError = (error: unknown, res: ServerResponse) => {
  if (error instanceof ZodError) {
    sendJson(res, 400, {
      message: "Validation failed",
      details: error.flatten()
    });
    return;
  }

  if (error instanceof SyntaxError) {
    sendJson(res, 400, { message: "Invalid JSON body" });
    return;
  }

  if (error instanceof HttpError) {
    sendJson(res, error.statusCode, {
      message: error.message,
      details: error.details
    });
    return;
  }

  console.error(error);
  sendJson(res, 500, { message: "Unexpected server error" });
};

const server = createServer(async (req, res) => {
  setCorsHeaders(req, res);

  if (req.method === "OPTIONS") {
    res.statusCode = 204;
    res.end();
    return;
  }

  try {
    const url = new URL(req.url ?? "/", `http://${req.headers.host ?? "localhost"}`);
    const resolved = resolveRoute(req.method ?? "GET", url.pathname);

    if (!resolved) {
      sendJson(res, 404, { message: "Endpoint not found" });
      return;
    }

    const contentType = req.headers["content-type"] ?? "";
    const shouldReadBody = ["POST", "PUT", "PATCH"].includes(req.method ?? "");
    const rawBody = shouldReadBody ? await readRawBody(req) : Buffer.alloc(0);
    const body = parseJsonBody(rawBody, contentType);
    const user = resolved.route.auth ? authenticate(req) : undefined;

    if (user && resolved.route.roles && !resolved.route.roles.includes(user.role)) {
      throw forbidden("Your role cannot access this endpoint");
    }

    const result = await resolved.route.handler({
      req,
      res,
      params: resolved.params,
      query: url.searchParams,
      body,
      user
    });

    if (res.writableEnded) {
      return;
    }

    if (isRouteResponse(result)) {
      sendJson(res, result.status, result.body);
      return;
    }

    sendJson(res, 200, result);
  } catch (error) {
    handleError(error, res);
  }
});

server.on("error", (error) => {
  console.error("Failed to start API server", error);
  process.exit(1);
});

void seedDemoData().then(() => {
  server.listen(env.port, env.host, () => {
    console.log(`Home Services API listening on http://${env.host}:${env.port}`);
  });
});
