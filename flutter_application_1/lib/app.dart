import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart'; // Added import

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

enum AppStatus { splash, login, home }

class _MyAppState extends State<MyApp> {
  AppStatus _status = AppStatus.splash;
  double _loadingProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // 1. Simulate asset loading/config
    for (int i = 0; i <= 60; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
      if (!mounted) return;
      setState(() => _loadingProgress = i / 100.0);
    }

    // 2. Mock Auth Check (Deciding if user should go to Login or Home)

    for (int i = 61; i <= 100; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
      if (!mounted) return;
      setState(() => _loadingProgress = i / 100.0);
    }

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;
    setState(() {
      // In a real app, you would check if hasToken is true/false here.
      // For now, we always route to the login screen for the demo.
      _status = AppStatus.login;
    });
  }

  void _onLoginSuccess() {
    setState(() => _status = AppStatus.home);
  }

  void _onLogout() {
    setState(() => _status = AppStatus.login);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutQuad),
              ),
              child: child,
            ),
          );
        },
        child: _buildCurrentScreen(),
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_status) {
      case AppStatus.splash:
        return SplashScreen(
          key: const ValueKey('splash'),
          progress: _loadingProgress,
        );
      case AppStatus.login:
        return LoginScreen(
          key: const ValueKey('login'),
          onLoginSuccess: _onLoginSuccess,
        );
      case AppStatus.home:
        // Pass logout callback to home screen
        return MyHomePage(
          key: const ValueKey('home'),
          title: 'Flutter Demo Home Page',
          onLogout: _onLogout,
        );
    }
  }
}
