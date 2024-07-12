import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/src/screens/auth/signup/personal_details.dart';
import 'package:beauty_connect_customer/src/screens/auth/signup/signup_step_1.dart';
import 'package:beauty_connect_customer/src/screens/profile/feedback_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/screens/profile/reviews_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/settings_page.dart';
import 'package:beauty_connect_customer/src/screens/screens.dart';
import 'package:beauty_connect_customer/src/screens/services/booking_checkout.dart';
import 'package:beauty_connect_customer/src/screens/services/booking_success.dart';

import 'package:flutter/material.dart';

Route<RouteSettings> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case RouteNames.onboardingPage2:
      return MaterialPageRoute(
          builder: (_) => const SecondProductIntroductionPage());
    case RouteNames.onboardingPage3:
      return MaterialPageRoute(
          builder: (_) => const ThirdProductIntroductionPage());
    case RouteNames.authDecisionPage:
      return MaterialPageRoute(builder: (_) => const AuthDecisionPage());
    case RouteNames.signuPage:
      return MaterialPageRoute(builder: (_) => const SignupPageStepOne());
    case RouteNames.personalDetailsPage:
      return MaterialPageRoute(builder: (_) => const PersonalDetailsPage());
    case RouteNames.loginPage:
      return MaterialPageRoute(builder: (_) => const LoginPage());
    case RouteNames.homePage:
      return MaterialPageRoute(builder: (_) => const HomePageNavigation());
    case RouteNames.appointmentDetails:
      return MaterialPageRoute(builder: (_) => const AppointmentDetails());
    case RouteNames.searchPage:
      return MaterialPageRoute(builder: (_) => const SearchPage());
    case RouteNames.serviceDetailsPage:
      return MaterialPageRoute(builder: (_) => const ServiceDetailsPage());
    case RouteNames.serviceReviewsPage:
      return MaterialPageRoute(builder: (_) => const ServiceReviewsPage());
    case RouteNames.serviceBookingPage:
      return MaterialPageRoute(builder: (_) => const ServiceBookingPage());
    case RouteNames.serviceCheckoutPage:
      return MaterialPageRoute(
          builder: (_) => const ServiceBookingCheckOutPage());
    case RouteNames.serviceBookingSuccessPage:
      return MaterialPageRoute(builder: (_) => const BookingSuccessPage());
    case RouteNames.myReviewsPage:
      return MaterialPageRoute(builder: (_) => const ReviewsPage());
    case RouteNames.myProfile:
      return MaterialPageRoute(builder: (_) => const ProfilePage());
    case RouteNames.settingsPage:
      return MaterialPageRoute(builder: (_) => const SettingsPage());
    case RouteNames.feedbackSupportPage:
      return MaterialPageRoute(builder: (_) => const FeedbackSupportPage());
    default:
      return MaterialPageRoute(builder: (_) => const Center());
  }
}
