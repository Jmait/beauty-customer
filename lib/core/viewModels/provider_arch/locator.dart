import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/index.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

void initializedLocator() {
  locator.registerLazySingleton(() => BookingViewModel());
  locator.registerLazySingleton(() => GetVendorsViewmodel());
  locator.registerLazySingleton(() => AuthViewModel());
  locator.registerLazySingleton(() => ServiceApiVm());
  locator.registerLazySingleton(() => BusinessDetailsVm());
  locator.registerLazySingleton(() => ReviewVm());
  locator.registerLazySingleton(() => SimilarBusinessVm());
  locator.registerLazySingleton(() => PaymentApiVm());
  locator.registerLazySingleton(() => BusinessServiceByCategoryVm());
  locator.registerLazySingleton(() => ActivitiesVm());
  locator.registerLazySingleton(() => ChatViewModel());
  locator.registerLazySingleton(() => OutgoingAndIncomingMessageVm());
}
