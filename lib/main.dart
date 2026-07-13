import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    const ProviderScope(
      child: JewelleryApp(),
    ),
  );
}

class JewelleryApp extends ConsumerWidget {
  const JewelleryApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone X design size
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true, // Important: allows listening to system theme
      builder: (context, child) {
        // Watch system brightness to rebuild when system theme changes
        final systemBrightness = MediaQuery.platformBrightnessOf(context);
        
        return Builder(
          builder: (context) {
            // Get the current theme mode from a build context that updates
            // We need to watch both the provider and system brightness
            return _ThemeAwareApp(
              router: router,
              systemBrightness: systemBrightness,
            );
          },
        );
      },
    );
  }
}

/// Widget that watches both theme mode and system brightness
class _ThemeAwareApp extends ConsumerWidget {
  final GoRouter router;
  final Brightness systemBrightness;

  const _ThemeAwareApp({
    required this.router,
    required this.systemBrightness,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    
    // Update system UI based on theme
    _updateSystemUI(context, themeMode, systemBrightness);

    return MaterialApp.router(
      title: 'AURUM Jewellers',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }

  void _updateSystemUI(BuildContext context, ThemeMode themeMode, Brightness systemBrightness) {
    final isDark = themeMode == ThemeMode.dark || 
        (themeMode == ThemeMode.system && systemBrightness == Brightness.dark);
    
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: isDark 
            ? const Color(0xFF121110) 
            : Colors.white,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
    );
  }
}
