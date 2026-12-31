# Hungry

A Flutter food-ordering application for discovering meals, customising burgers, managing a cart and completing checkout.

## Features

- Splash and authentication flow, including guest access
- Home feed with categories and search
- Product details with toppings, side options and a spice-level slider
- Cart with quantity and total-price handling
- Checkout with delivery details, order summary, cash-on-delivery and debit-card options
- Order history and re-order flow
- Profile editing with image upload
- API integration with loading skeletons and error handling

## Tech Stack

Flutter · Dart · Dio · REST API · Shared Preferences · Flutter SVG · Skeletonizer · Image Picker

## Screenshots

<img src="docs/screenshots/hungry-01.jpg" alt="HungryApp screenshot 1" width="240"> <img src="docs/screenshots/hungry-02.jpg" alt="HungryApp screenshot 2" width="240"> <img src="docs/screenshots/hungry-03.jpg" alt="HungryApp screenshot 3" width="240"> <img src="docs/screenshots/hungry-04.jpg" alt="HungryApp screenshot 4" width="240"> <img src="docs/screenshots/hungry-05.jpg" alt="HungryApp screenshot 5" width="240"> <img src="docs/screenshots/hungry-06.jpg" alt="HungryApp screenshot 6" width="240"> <img src="docs/screenshots/hungry-07.jpg" alt="HungryApp screenshot 7" width="240"> <img src="docs/screenshots/hungry-08.jpg" alt="HungryApp screenshot 8" width="240"> <img src="docs/screenshots/hungry-09.jpg" alt="HungryApp screenshot 9" width="240"> <img src="docs/screenshots/hungry-10.jpg" alt="HungryApp screenshot 10" width="240">


## Project Structure

The app is organised feature-first, with shared infrastructure separated from product features:

```text
lib/
├── core/
│   ├── constans/      # API endpoints, colours and app strings
│   ├── network/       # Dio client, API service, errors and exceptions
│   └── utils/         # SharedPreferences helper and form validators
├── features/
│   ├── auth/          # data (user model + repository), views and widgets
│   ├── Home/          # data (product model + repository), view and widgets
│   ├── products/      # product view, toppings/spice widgets
│   ├── cart/          # cart view and cart-card widget
│   ├── Checkout/      # checkout view, order summary and dialogs
│   └── OrderHistory/  # order-history view and re-order widget
├── shared/            # reusable text, snack-bar, logo and total-price widgets
├── main.dart          # app entry point
├── root.dart          # root navigation shell
└── splash_view.dart
```

- **Data layer:** feature repositories and models (auth, products) over the Dio client in `core/network`, with centralised API error handling.
- **Local storage:** Shared Preferences via the helper in `core/utils`.
- **UI:** each feature keeps its screens in `views/` and its feature-specific components in `widgets/`, with cross-feature components in `shared/`.

## Getting Started

### Requirements

Flutter SDK and a connected device or emulator.

### Run

```bash
flutter pub get
flutter run
```

## Project Status

This project is part of Salah Ayman's application-development portfolio. Some features depend on external APIs or backend configuration.

## Author

**Salah Ayman**  
GitHub: https://github.com/salah-124
