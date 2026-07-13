import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/providers.dart';

// Screen imports
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/otp_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/main_shell.dart';
import '../../features/collections/presentation/collections_screen.dart';
import '../../features/product_detail/presentation/product_detail_screen.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/checkout/presentation/checkout_screen.dart';
import '../../features/payment/presentation/payment_screen.dart';
import '../../features/orders/presentation/orders_screen.dart';
import '../../features/wishlist/presentation/wishlist_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/addresses/presentation/addresses_screen.dart';
import '../../features/addresses/presentation/add_address_screen.dart';
import '../../features/addresses/presentation/edit_address_screen.dart';
import '../../features/payment_methods/presentation/payment_methods_screen.dart';
import '../../features/loyalty/presentation/loyalty_points_screen.dart';
import '../../features/scheme/presentation/scheme_screen.dart';
import '../../features/scheme/presentation/scheme_detail_screen.dart';
import '../../features/coupons/presentation/offers_screen.dart';
import '../../features/appointment/presentation/appointment_screen.dart';
import '../../features/store_locator/presentation/store_locator_screen.dart';
import '../../features/notification_settings/presentation/notification_settings_screen.dart';
import '../../features/support/presentation/support_screen.dart';
import '../../features/about/presentation/about_screen.dart';
import '../../features/about/presentation/privacy_policy_screen.dart';
import '../../features/about/presentation/return_policy_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';

/// Navigation keys
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

/// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isOnSplash = state.matchedLocation == '/splash';
      final isOnboarding = state.matchedLocation == '/onboarding';
      final isOnAuth = state.matchedLocation.startsWith('/auth');

      // If on splash, let it load
      if (isOnSplash) return null;

      // If not authenticated (and not guest) and not on auth/onboarding, redirect appropriately
      if (authState.status != AuthStatus.authenticated &&
          !isOnboarding &&
          !isOnAuth) {
        return '/onboarding';
      }

      return null;
    },
    routes: [
      // Splash
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Onboarding
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Auth routes
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/otp',
        builder: (context, state) {
          final phone = state.uri.queryParameters['phone'] ?? '';
          return OtpScreen(phone: phone);
        },
      ),
      GoRoute(
        path: '/auth/signup',
        builder: (context, state) => const SignupScreen(),
      ),

      // Main shell with bottom nav
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            pageBuilder: (context, state) =>
                _buildPageWithTransition(context, state, const HomeScreen()),
          ),
          GoRoute(
            path: '/collections',
            pageBuilder: (context, state) {
              final tier = state.uri.queryParameters['tier'];
              final category = state.uri.queryParameters['category'];
              final collection = state.uri.queryParameters['collection'];
              return _buildPageWithTransition(
                context,
                state,
                CollectionsScreen(
                  initialTier: tier,
                  initialCategory: category,
                  initialCollection: collection,
                ),
              );
            },
          ),
          GoRoute(
            path: '/search',
            pageBuilder: (context, state) =>
                _buildPageWithTransition(context, state, const SearchScreen()),
          ),
          GoRoute(
            path: '/wishlist',
            pageBuilder: (context, state) => _buildPageWithTransition(
              context,
              state,
              const WishlistScreen(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) =>
                _buildPageWithTransition(context, state, const ProfileScreen()),
          ),
        ],
      ),

      // Full screen routes (outside shell)
      GoRoute(
        path: '/product/:id',
        pageBuilder: (context, state) {
          final productId = state.pathParameters['id'] ?? '';
          return _buildPageWithTransition(
            context,
            state,
            ProductDetailScreen(productId: productId),
          );
        },
      ),
      GoRoute(
        path: '/cart',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const CartScreen()),
      ),
      GoRoute(
        path: '/checkout',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const CheckoutScreen()),
      ),
      GoRoute(
        path: '/payment',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const PaymentScreen()),
      ),
      GoRoute(
        path: '/payment/result',
        pageBuilder: (context, state) {
          final success = state.uri.queryParameters['success'] == 'true';
          return _buildPageWithTransition(
            context,
            state,
            PaymentResultScreen(success: success),
          );
        },
      ),
      GoRoute(
        path: '/orders',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const OrdersScreen()),
      ),
      GoRoute(
        path: '/orders/:id',
        pageBuilder: (context, state) {
          final orderId = state.pathParameters['id'] ?? '';
          return _buildPageWithTransition(
            context,
            state,
            OrderDetailScreen(orderId: orderId),
          );
        },
      ),

      // Settings
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const SettingsScreen()),
      ),

      // Addresses
      GoRoute(
        path: '/addresses',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const SavedAddressesScreen(),
        ),
      ),
      GoRoute(
        path: '/addresses/add',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const AddAddressScreen()),
      ),
      GoRoute(
        path: '/addresses/edit/:id',
        pageBuilder: (context, state) {
          final addressId = state.pathParameters['id'] ?? '';
          return _buildPageWithTransition(
            context,
            state,
            EditAddressScreen(addressId: addressId),
          );
        },
      ),

      // Payment Methods
      GoRoute(
        path: '/payment-methods',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const PaymentMethodsScreen(),
        ),
      ),

      // Loyalty Points
      GoRoute(
        path: '/loyalty',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const LoyaltyPointsScreen(),
        ),
      ),

      // Gold Savings Scheme
      GoRoute(
        path: '/scheme',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const GoldSavingsSchemeScreen(),
        ),
      ),
      GoRoute(
        path: '/scheme/:id',
        pageBuilder: (context, state) {
          final schemeId = state.pathParameters['id'] ?? '';
          return _buildPageWithTransition(
            context,
            state,
            SchemeDetailScreen(schemeId: schemeId),
          );
        },
      ),

      // Offers & Coupons
      GoRoute(
        path: '/offers',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const OffersCouponsScreen(),
        ),
      ),

      // Book Appointment
      GoRoute(
        path: '/appointment',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const BookAppointmentScreen(),
        ),
      ),

      // Store Locator
      GoRoute(
        path: '/stores',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const StoreLocatorScreen(),
        ),
      ),

      // Notification Settings
      GoRoute(
        path: '/notifications',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const NotificationSettingsScreen(),
        ),
      ),

      // Support
      GoRoute(
        path: '/support',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const SupportScreen()),
      ),

      // About
      GoRoute(
        path: '/about',
        pageBuilder: (context, state) =>
            _buildPageWithTransition(context, state, const AboutUsScreen()),
      ),
      GoRoute(
        path: '/privacy-policy',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const PrivacyPolicyScreen(),
        ),
      ),
      GoRoute(
        path: '/return-policy',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const ReturnPolicyScreen(),
        ),
      ),
    ],
  );
});

/// Custom page transition
CustomTransitionPage _buildPageWithTransition(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 250),
  );
}
