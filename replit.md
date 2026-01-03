# BHP Perfect - E-commerce Platform

## Overview

BHP Perfect is a Polish e-commerce platform specializing in occupational safety equipment (BHP - Bezpieczeństwo i Higiena Pracy). The application sells workwear, safety footwear, protective gloves, head protection, and related services. Built as a full-stack TypeScript monorepo with React frontend and Express backend, targeting businesses and individuals in Poland.

## User Preferences

Preferred communication style: Simple, everyday language.

## System Architecture

### Monorepo Structure
The project uses a monorepo architecture with clear separation of concerns:

- **apps/frontend** - React SPA with Vite, handles all client-side rendering and user interactions
- **apps/backend** - Express.js REST API server with file upload handling and static asset serving
- **packages/database** - Drizzle ORM schemas, database connection, and storage abstraction layer
- **packages/shared** - Shared TypeScript types, constants (categories, shipping options), and business logic

### Frontend Architecture
- **Framework**: React 18 with TypeScript
- **Routing**: Wouter (lightweight router)
- **State Management**: TanStack Query for server state, localStorage for cart/favorites persistence
- **Styling**: Tailwind CSS with shadcn/ui component library (New York style variant)
- **Build Tool**: Vite with path aliases (@/, @shared/, @database/, @assets/)

Key pages include: Home, Shop (product catalog with filtering), ProductDetail, Cart, Checkout, Admin Panel, Dashboard, Gallery, About, Contact.

### Backend Architecture
- **Framework**: Express.js with TypeScript
- **API Pattern**: RESTful endpoints under /api prefix
- **File Uploads**: Multer with 5MB limit, image-only validation, stored in public/uploads
- **Development**: Vite middleware integration for HMR during development
- **Production**: Static file serving from dist/frontend

### Database Design
- **ORM**: Drizzle ORM with PostgreSQL dialect (Neon serverless compatible)
- **Fallback**: SQLite support for local development (controlled via USE_SQLITE env var)
- **Schema Location**: packages/database/schema/*.schema.ts

Core tables:
- users (authentication with bcrypt passwords)
- products (with sizes, stock tracking, categories, multiple images)
- orders (customer info, items as JSON, status tracking)
- sizes/productSizes (many-to-many for product variants)
- gallery (uploaded images for site gallery)
- settings (key-value store for site configuration)
- reviews, wishlist (user engagement features)

### Authentication Pattern
- JWT-based authentication stored in localStorage
- Admin role flag on users table
- Auth headers sent via getAuthHeaders() helper in queryClient

### Build & Development Scripts
- `npm run dev` - Runs both frontend and backend concurrently
- `npm run build` - Builds frontend with Vite, backend with esbuild
- `npm run db:push` - Pushes schema changes to database
- `npm run db:studio` - Opens Drizzle Studio for database inspection

## External Dependencies

### Database
- **Neon PostgreSQL** - Serverless Postgres via @neondatabase/serverless driver
- **SQLite** (optional) - better-sqlite3 for local development without cloud DB
- Connection string via DATABASE_URL environment variable

### UI Components
- **shadcn/ui** - Full component library (30+ Radix UI primitives)
- **Tailwind CSS** - Utility-first styling with custom BHP brand colors (black #0b0b0b, yellow #ffd000)

### Key NPM Packages
- drizzle-orm, drizzle-kit - Database ORM and migrations
- @tanstack/react-query - Server state management
- zod - Schema validation (used with drizzle-zod for type-safe forms)
- multer - File upload handling
- bcryptjs - Password hashing
- jsonwebtoken - JWT token generation/verification
- nanoid - Unique ID generation for filenames

### Third-Party Services
- Google Maps embed for store location (in Contact/About pages)
- Schema.org structured data for SEO (Organization, Product schemas in HTML)

### Static Assets
- Product images stored in public/uploads and attached_assets directories
- Category images, hero backgrounds, logo assets in attached_assets