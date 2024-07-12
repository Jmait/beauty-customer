import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/index.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

void initializedLocator() {
  locator.registerLazySingleton(() => BookingViewModel());
  locator.registerLazySingleton(() => GetVendorsViewmodel());
  locator.registerLazySingleton(() => AuthViewModel());
  locator.registerLazySingleton(() => ServiceApiVm());
}
