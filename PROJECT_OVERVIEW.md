# Multi-Tenant Flutter App - Project Overview

## What Is This Project?

This is a **Flutter multi-tenant application** designed to serve multiple clients (tenants) from a **single codebase**. At build/run time, the app resolves which tenant and environment it should run as, dynamically applying the appropriate branding, API endpoints, and feature flags.

---

## Architecture

### Core Design Pattern: Flavor-Based Configuration

The app uses a **flavor/environment configuration pattern** where:
- **Tenant and environment** are passed at compile-time via `--dart-define` flags (`CLIENT` and `ENV`)
- A **`ClientRegistry`** resolves the correct configuration based on these flags
- All tenant-specific settings (app name, base URL, theme, features) are bundled in a **`FlavorConfig`** object

### Key Architectural Components

| Pattern | Implementation |
|---|---|
| **Dependency Injection** | GetX (`Get.put`) for singleton services |
| **HTTP Client** | Dio with per-tenant base URLs, JSON headers, 15s timeouts, and logging interceptor |
| **Feature Gating** | `FeatureGate` widget with boolean flags per tenant |
| **Per-Tenant Theming** | Dynamic `ThemeData` generation from `FlavorTheme` config |
| **Environment Indicators** | Visual overlay banners (red=dev, orange=preprod, hidden=prod) |

---

## Project Structure

```
lib/
├── main.dart                          # App entry point, config resolution, DI setup
├── core/
│   ├── config/
│   │   ├── flavor_config.dart         # Config models (FlavorConfig, FlavorTheme, FlavorFeatures)
│   │   └── client_registry.dart       # Tenant-to-config mapping and resolution
│   ├── network/
│   │   ├── dio_client.dart            # HTTP client setup with interceptors
│   │   └── logging_interceptor.dart   # Request/response/error logging
│   ├── theme/
│   │   └── app_theme.dart             # Theme generation from flavor config
│   └── widgets/
│       ├── environment_banner.dart    # Environment indicator overlay
│       └── feature_gate.dart          # Conditional feature rendering widget
├── data/
│   └── clients/
│       ├── clientA/
│       │   └── client_a_config.dart   # Client A per-environment configs
│       └── clientB/
│           └── client_b_config.dart   # Client B per-environment configs
└── features/
    └── home/
        └── home_screen.dart           # Home screen with tenant info and feature demo
```

---

## Supported Tenants

### Client A
| Property | Value |
|---|---|
| **Theme** | Light mode, Red primary (#FF0000), Green secondary (#00FF00) |
| **Features** | Analytics: ON, Chat Support: OFF, Crypto Trading: OFF |
| **Dev API** | `https://dev.api.clienta.com` |
| **Preprod API** | `https://preprod.api.clienta.com` |
| **Prod API** | `https://api.clienta.com` |

### Client B
| Property | Value |
|---|---|
| **Theme** | Dark mode, Blue primary (#0000FF), Yellow secondary (#FFFF00) |
| **Features** | Analytics: OFF, Chat Support: ON, Crypto Trading: ON |
| **Dev API** | `https://dev.api.clientb.com` |
| **Preprod API** | `https://preprod.api.clientb.com` |
| **Prod API** | `https://api.clientb.com` |

---

## Environments

Three environments are supported for each tenant:
- **dev** - Development environment with visual banner indicator
- **preprod** - Pre-production/staging with visual banner indicator
- **prod** - Production environment (no banner)

---

## Dependencies

| Package | Purpose |
|---|---|
| `flutter` (SDK) | Core framework |
| `get` (^4.7.3) | State management and dependency injection |
| `dio` (^5.9.2) | HTTP client for API calls |
| `logger` (^2.7.0) | Request/response logging |
| `cupertino_icons` (^1.0.8) | iOS-style icons |
| `flutter_lints` (^5.0.0) | Code linting (dev) |

**Dart SDK:** ^3.8.1

---

## How to Run

### Run for a specific tenant and environment:

```bash
# Client A in development
flutter run --dart-define=CLIENT=clientA --dart-define=ENV=dev

# Client B in production
flutter run --dart-define=CLIENT=clientB --dart-define=ENV=prod

# Client A in pre-production
flutter run --dart-define=CLIENT=clientA --dart-define=ENV=preprod
```

### Default behavior (no flags):
Defaults to `clientA` in `dev` environment.

---

## Adding a New Tenant

1. Create a new config file under `lib/data/clients/clientX/`
2. Define `FlavorConfig` for each environment (dev, preprod, prod)
3. Register the client in `ClientRegistry` in `lib/core/config/client_registry.dart`
4. Run with `--dart-define=CLIENT=clientX`

---

## Current Status

This is a **foundation/scaffold project** with:
- Multi-tenant configuration system fully implemented
- Dependency injection setup
- HTTP client with logging ready for API integration
- Feature gating infrastructure in place
- Home screen demonstrating tenant info display
- Placeholder API call to `jsonplaceholder.typicode.com` for testing

**Not yet implemented:**
- Actual tenant-specific API endpoints
- Authentication flows
- Feature-specific screens (analytics, chat, crypto trading)
- Asset files for logos
