import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/order_summary_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/storage_admin_screen.dart';
import 'services/app_state.dart';
import 'services/firebase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.initialize();
  runApp(const DesiKitchenApp());
}

class DesiKitchenApp extends StatelessWidget {
  const DesiKitchenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'Desi Kitchen',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF9A3412),
            primary: const Color(0xFF9A3412),
            surface: const Color(0xFFFFFBF5),
          ),
          scaffoldBackgroundColor: const Color(0xFFFFFBF5),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFFFFBF5),
            foregroundColor: Color(0xFF1F2937),
            elevation: 0,
          ),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(fontSize: 34, height: 1.05),
            headlineSmall: TextStyle(fontSize: 28, height: 1.1),
            bodyLarge: TextStyle(height: 1.45),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const SplashScreen(),
          '/home': (_) => const HomeScreen(),
          '/cart': (_) => const CartScreen(),
          '/payment': (_) => const PaymentScreen(),
          '/order-summary': (_) => const OrderSummaryScreen(),
          '/storage-admin': (_) => const StorageAdminScreen(),
        },
      ),
    );
  }
}
