import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';
import 'package:beauty_connect_customer/core/model/services/business_details.dart';
import 'package:beauty_connect_customer/core/model/services/business_list.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_customer/src/screens/activity/appointment.dart';
import 'package:beauty_connect_customer/src/screens/auth/forgot-password/change_password.dart';
import 'package:beauty_connect_customer/src/screens/auth/signup/personal_details.dart';
import 'package:beauty_connect_customer/src/screens/auth/signup/signup_step_1.dart';
import 'package:beauty_connect_customer/src/screens/chats/chat_page.dart';
import 'package:beauty_connect_customer/src/screens/payments/cards.dart';
import 'package:beauty_connect_customer/src/screens/payments/payment_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/edit_profile.dart';
import 'package:beauty_connect_customer/src/screens/profile/feedback_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/screens/profile/reviews_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/settings_page.dart';
import 'package:beauty_connect_customer/src/screens/screens.dart';
import 'package:beauty_connect_customer/src/screens/search/search_result.dart';
import 'package:beauty_connect_customer/src/screens/services/booking_checkout.dart';
import 'package:beauty_connect_customer/src/screens/services/booking_success.dart';
import 'package:flutter/material.dart';

Route<RouteSettings> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case RouteNames.onboardingPage2:
      return MaterialPageRoute(
          builder: (_) => const SecondProductIntroductionPage());
    case RouteNames.editProfilePage:
      final UserProfileDetails userProfileDetails =
          routeSettings.arguments as UserProfileDetails;
      return MaterialPageRoute(
        builder: (_) => EditProfilePage(
          userProfileDetails: userProfileDetails,
        ),
      );
    case RouteNames.searchResult:
      final SearchParams params = routeSettings.arguments as SearchParams;
      return MaterialPageRoute(
        builder: (_) => SearchResultPage(
          searchParams: params,
        ),
      );
    case RouteNames.forgotPassword:
      return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());
    case RouteNames.resetPassword:
      final CodeRequestVerification? payload =
          routeSettings.arguments as CodeRequestVerification?;
      return MaterialPageRoute(
        builder: (_) => ResetPasswordPage(
          payload: payload,
        ),
      );
    case RouteNames.codeVerification:
      final CodeRequestVerification? body =
          routeSettings.arguments as CodeRequestVerification?;
      return MaterialPageRoute(
        builder: (_) => CodeverificationPage(
          payload: body,
        ),
      );
    case RouteNames.onboardingPage3:
      return MaterialPageRoute(
          builder: (_) => const ThirdProductIntroductionPage());
    case RouteNames.changePassword:
      return MaterialPageRoute(builder: (_) => const ChangePasswordPage());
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
      final BookedAppointMentDetails bookingDetails =
          routeSettings.arguments as BookedAppointMentDetails;
      return MaterialPageRoute(
        builder: (_) => AppointmentDetails(
          bookingDetails: bookingDetails,
        ),
      );
    case RouteNames.activitiesPage:
      return MaterialPageRoute(builder: (_) => const AppointmentPage());
    case RouteNames.searchPage:
      return MaterialPageRoute(builder: (_) => const SearchPage());
    case RouteNames.serviceDetailsPage:
      final String? businessId = routeSettings.arguments as String?;
      return MaterialPageRoute(
        builder: (_) => ServiceDetailsPage(
          businessId: businessId,
        ),
      );
    case RouteNames.serviceReviewsPage:
      final String? businessId = routeSettings.arguments as String?;
      return MaterialPageRoute(
        builder: (_) => ServiceReviewsPage(
          businessId: businessId,
        ),
      );
    case RouteNames.serviceBookingPage:
      List<ServicesOrderJson>? servicesOrdered =
          routeSettings.arguments as List<ServicesOrderJson>;
      return MaterialPageRoute(
        builder: (_) => ServiceBookingPage(
          serviceOrdered: servicesOrdered,
        ),
      );
    case RouteNames.serviceCheckoutPage:
      Map<String, dynamic>? data =
          routeSettings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => ServiceBookingCheckOutPage(
          data: data,
        ),
      );
    case RouteNames.checkoutPage:
      Map<String, dynamic>? data =
          routeSettings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => CheckoutPaymentPage(
          data: data,
        ),
      );
    case RouteNames.serviceBookingSuccessPage:
      final BookingSuccessPageNavDate payload =
          routeSettings.arguments as BookingSuccessPageNavDate;
      return MaterialPageRoute(
        builder: (_) => BookingSuccessPage(
          payload: payload,
        ),
      );
    case RouteNames.myReviewsPage:
      String? myId = routeSettings.arguments as String;
      return MaterialPageRoute(
        builder: (_) => ReviewsPage(
          myId: myId,
        ),
      );
    case RouteNames.chatPage:
      ChatPageNavigationData? payload =
          routeSettings.arguments as ChatPageNavigationData?;
      return MaterialPageRoute(
        builder: (_) => ChatPage(
          payload: payload,
        ),
      );
    case RouteNames.myProfile:
      return MaterialPageRoute(builder: (_) => const ProfilePage());
    case RouteNames.cardsListing:
      return MaterialPageRoute(builder: (_) => const CardsListingPage());
    case RouteNames.settingsPage:
      return MaterialPageRoute(builder: (_) => const SettingsPage());
    case RouteNames.feedbackSupportPage:
      return MaterialPageRoute(builder: (_) => const FeedbackSupportPage());

    default:
      return MaterialPageRoute(builder: (_) => const Center());
  }
}
