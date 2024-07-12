import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';

enum CrumbType { cY, hV, mV }

class GetVendorsViewmodel extends BaseModel {
  String _crumbType = CrumbType.cY.name;
  String get crumbType => _crumbType;
  set setCrumbType(String cT) {
    _crumbType = cT;
    notifyListeners();
  }
}
