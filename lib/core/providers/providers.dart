import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../data/models/models.dart';
import '../../data/datasources/local/mock_data.dart';

/// Secure storage instance
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

/// Auth state
enum AuthStatus { initial, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? token;
  final bool isLoading;
  final bool isGuest;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.token,
    this.isLoading = false,
    this.isGuest = false,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? token,
    bool? isLoading,
    bool? isGuest,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      token: token ?? this.token,
      isLoading: isLoading ?? this.isLoading,
      isGuest: isGuest ?? this.isGuest,
    );
  }
}

/// Auth notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final Ref ref;

  AuthNotifier(this.ref) : super(const AuthState()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    try {
      final storage = ref.read(secureStorageProvider);
      final token = await storage.read(key: 'auth_token');
      final userId = await storage.read(key: 'user_id');

      if (token != null && userId != null) {
        // Mock user loading
        final user = User(
          id: userId,
          name: 'Guest User',
          phone: '9876543210',
          createdAt: DateTime.now(),
        );
        state = AuthState(
          status: AuthStatus.authenticated,
          user: user,
          token: token,
        );
      } else {
        state = const AuthState(status: AuthStatus.unauthenticated);
      }
    } catch (e) {
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }

  Future<void> loginWithPhone(String phone) async {
    state = state.copyWith(isLoading: true);
    // Mock OTP send
    await Future.delayed(const Duration(seconds: 1));
    state = state.copyWith(isLoading: false);
  }

  Future<bool> verifyOtp(String otp) async {
    state = state.copyWith(isLoading: true);
    // Mock OTP verification
    await Future.delayed(const Duration(seconds: 1));
    if (otp == '123456' || otp.length == 6) {
      const storage = FlutterSecureStorage();
      await storage.write(key: 'auth_token', value: 'mock_token_${DateTime.now().millisecondsSinceEpoch}');
      await storage.write(key: 'user_id', value: 'user_001');

      final user = User(
        id: 'user_001',
        name: 'New User',
        phone: '9876543210',
        createdAt: DateTime.now(),
      );

      state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
        token: 'mock_token',
      );
      return true;
    }
    state = state.copyWith(isLoading: false);
    return false;
  }

  Future<void> logout() async {
    final storage = ref.read(secureStorageProvider);
    await storage.delete(key: 'auth_token');
    await storage.delete(key: 'user_id');
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  void updateUser(User user) {
    state = state.copyWith(user: user);
  }

  /// Enter as guest - bypasses auth requirement
  void enterAsGuest() {
    final guestUser = User(
      id: 'guest_${DateTime.now().millisecondsSinceEpoch}',
      name: 'Guest',
      phone: '',
      createdAt: DateTime.now(),
    );
    state = AuthState(
      status: AuthStatus.authenticated,
      user: guestUser,
      token: null,
      isGuest: true,
    );
  }
}

/// Auth provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});

/// Live rates provider
final liveRatesProvider = StateNotifierProvider<LiveRatesNotifier, RateInfo>((ref) {
  return LiveRatesNotifier();
});

class LiveRatesNotifier extends StateNotifier<RateInfo> {
  LiveRatesNotifier() : super(MockData.currentRates);

  void refresh() {
    // In production, fetch from API
    state = MockData.currentRates.copyWith(lastUpdated: DateTime.now());
  }
}

/// Products provider
final productsProvider = Provider<List<Product>>((ref) {
  return MockData.products;
});

/// Featured products
final featuredProductsProvider = Provider<List<Product>>((ref) {
  return MockData.products.where((p) => p.isFeatured).toList();
});

/// Products by tier
final productsByTierProvider = Provider.family<List<Product>, ProductTier>((ref, tier) {
  return MockData.products.where((p) => p.tier == tier).toList();
});

/// Product by ID
final productByIdProvider = Provider.family<Product?, String>((ref, id) {
  return MockData.products.firstWhere(
    (p) => p.id == id,
    orElse: () => MockData.products.first,
  );
});
