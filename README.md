# AURUM Jewellers - Luxury Jewellery E-Commerce App

A production-grade Flutter e-commerce mobile application for a luxury jewellery showroom, featuring three distinct collections: Premium, Signature, and Essentials.

![Aurum Logo](https://via.placeholder.com/200x60/FFFBF5/C6963F?text=AURUM)

## Features

### 🎯 Core Functionality
- **Three-Tier Collections**: Premium (high-net-worth), Signature (mid-range), Essentials (affordable)
- **Live Gold/Silver Rates**: Real-time price calculation based on current metal rates
- **Full E-Commerce Flow**: Browse → Filter → Product Detail → Cart → Checkout → Payment → Order Tracking
- **Price Transparency**: Detailed price breakdown showing metal value, making charges, GST
- **BIS Hallmark Info**: Certification details for gold jewellery

### 📱 Screens Implemented
1. **Splash Screen** - Animated brand reveal with gold shimmer effect
2. **Onboarding** - 3-slide introduction with parallax effects
3. **Authentication** - Phone OTP, Email, Social login options
4. **Home** - Live rate ticker, banners, categories, collections, trending items
5. **Collections** - Tier-filtered browsing with advanced filters
6. **Product Detail** - Image gallery, price calculator, size guide, reviews
7. **Cart** - Item management, coupon codes, order summary
8. **Checkout** - Address selection, delivery/pickup, payment method
9. **Payment** - Secure payment processing (Razorpay-ready)
10. **Orders** - Order history with status tracking timeline
11. **Wishlist** - Save favorites with price drop alerts
12. **Search** - Real-time search with filters
13. **Profile** - Account management, loyalty points, settings

### 🎨 Design System
- **Luxury Aesthetic**: Warm ivory background, gold accents, elegant serif typography
- **Tier-Specific Theming**:
  - Premium: Deep charcoal + gold foil (jewel-box feel)
  - Signature: Ivory + warm gold (everyday elegance)
  - Essentials: Soft blush + silver (clean and dignified)
- **Animations**: Custom page transitions, shimmer loading states, Hero animations

## Architecture

```
lib/
├── core/
│   ├── theme/          # Design tokens (colors, typography, spacing)
│   ├── router/         # GoRouter configuration
│   ├── providers/     # Riverpod state management
│   └── utils/         # Price calculator, formatters
├── data/
│   ├── models/         # Data classes (Product, User, Order, etc.)
│   └── datasources/    # Mock data and repository interfaces
├── features/
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── home/
│   ├── collections/
│   ├── product_detail/
│   ├── cart/
│   ├── checkout/
│   ├── payment/
│   ├── orders/
│   ├── wishlist/
│   ├── search/
│   ├── profile/
│   ├── support/
│   └── settings/
└── shared_widgets/    # Reusable component library
```

## Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Flutter 3.x |
| State Management | Riverpod |
| Navigation | GoRouter |
| Networking | Dio |
| Local Storage | Hive, SharedPreferences |
| Secure Storage | flutter_secure_storage |
| Image Caching | cached_network_image |
| Animations | flutter_animate |
| Typography | Google Fonts (Playfair Display, Work Sans) |

## Getting Started

### Prerequisites
- Flutter SDK 3.x
- Dart 3.x
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository
2. Run `flutter pub get`
3. Create assets directories:
   ```bash
   mkdir -p assets/images assets/icons assets/data
   ```
4. Run the app:
   ```bash
   flutter run
   ```

### Backend Integration

The app is built with a **repository pattern** for easy backend integration:

1. **Mock Repository**: Currently using JSON fixtures in `lib/data/datasources/local/mock_data.dart`
2. **Real Backend**: Implement the same repository interface with API calls

#### Price Calculator
The price calculator handles jewellery-specific pricing:
```dart
metalValue = weightGrams × ratePerGram × (purity/24 for gold)
makingCharge = percentage or flat rate
gst = (metalValue + makingCharge + stoneCharges) × 0.03
finalPrice = metalValue + makingCharge + stoneCharges + gst
```

#### Live Rate Integration
Replace mock rates with your API:
```dart
// In lib/core/providers/providers.dart
final liveRatesProvider = StateNotifierProvider<LiveRatesNotifier, RateInfo>((ref) {
  return LiveRatesNotifier(); // Fetch from your rate API
});
```

### Payment Integration (Razorpay)

1. Add `razorpay_flutter` to pubspec.yaml
2. Configure API keys in environment variables
3. Update `lib/features/payment/presentation/payment_screen.dart`

### Push Notifications

1. Add `firebase_messaging` and `firebase_core`
2. Configure Firebase project
3. Implement FCM token registration in auth flow

## Business Rules

| Rule | Value |
|------|-------|
| GST Rate | 3% |
| COD Threshold | ₹5,000 (Essentials only) |
| EMI Threshold | ₹10,000 |
| Free Delivery | Orders above ₹5,000 |
| Return Window | 7 days from delivery |
| Customized Items | Non-returnable |

## Testing

Run widget tests:
```bash
flutter test
```

Key test coverage:
- Price calculator logic
- Cart add/remove operations
- Auth redirect guard

## Performance

- 60fps target for scrolling and animations
- Image caching with placeholders
- Shimmer loading states
- Minimal rebuilds with Riverpod selectors

## Contributing

1. Follow feature-first folder structure
2. Use theme tokens (no hardcoded colors)
3. Add shimmer/empty/error states for all screens
4. Test on small and large screen sizes
5. Maintain accessibility (contrast, scalable text)

## License

Private - All rights reserved

---

Built with ❤️ using Flutter
