import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'constants/app_theme.dart';
import 'constants/app_strings.dart';
import 'providers/auth_provider.dart';
import 'providers/user_provider.dart';
import 'providers/transaction_provider.dart';
import 'providers/notification_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/payment/send_money_screen.dart';
import 'screens/payment/receive_money_screen.dart';
import 'screens/payment/scan_qr_screen.dart';
import 'screens/payment/my_qr_screen.dart';
import 'screens/payment/payment_confirmation_screen.dart';
import 'screens/payment/add_money_screen.dart';
import 'screens/payment/withdraw_money_screen.dart';
import 'screens/transactions/transaction_history_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'screens/settings/change_pin_screen.dart';
import 'screens/notifications/notifications_screen.dart';

void main() {
  runApp(const VaultPayApp());
}

class VaultPayApp extends StatelessWidget {
  const VaultPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          return MaterialApp.router(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/send-money',
      builder: (context, state) => const SendMoneyScreen(),
    ),
    GoRoute(
      path: '/receive-money',
      builder: (context, state) => const ReceiveMoneyScreen(),
    ),
    GoRoute(
      path: '/scan-qr',
      builder: (context, state) => const ScanQRScreen(),
    ),
    GoRoute(path: '/my-qr', builder: (context, state) => const MyQRScreen()),
    GoRoute(
      path: '/payment-confirmation',
      builder: (context, state) {
        final qrData = state.uri.queryParameters['qrData'] ?? '';
        final recipientName = state.uri.queryParameters['recipientName'];
        final recipientUpiId = state.uri.queryParameters['recipientUpiId'];
        final amount = state.uri.queryParameters['amount'];
        final description = state.uri.queryParameters['description'];

        return PaymentConfirmationScreen(
          qrData: qrData,
          recipientName: recipientName,
          recipientUpiId: recipientUpiId,
          amount: amount != null ? double.tryParse(amount) : null,
          description: description,
        );
      },
    ),
    GoRoute(
      path: '/add-money',
      builder: (context, state) => const AddMoneyScreen(),
    ),
    GoRoute(
      path: '/withdraw-money',
      builder: (context, state) => const WithdrawMoneyScreen(),
    ),
    GoRoute(
      path: '/transaction-history',
      builder: (context, state) => const TransactionHistoryScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/change-pin',
      builder: (context, state) => const ChangePinScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
  ],
);
