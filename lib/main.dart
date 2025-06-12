import 'package:beauty_connect_customer/core/viewModels/page_navigation_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/locator.dart';
import 'package:beauty_connect_customer/routes.dart';
import 'package:beauty_connect_customer/src/screens/onboarding/first_intro.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  initializedLocator();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PageNavigationViewModel())
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        brightness: Brightness.light,
        // Set the default background color to white
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const OnboardingPageOne(),
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}
