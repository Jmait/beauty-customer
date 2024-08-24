import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';

enum CrumbType { cY, hV, mV }

Map<String, bool> getApiParams(String crumbType) {
  return {
    'isClosest': crumbType == CrumbType.cY.name,
    'isMostVisited': crumbType == CrumbType.mV.name,
    'isHighRated': crumbType == CrumbType.hV.name,
  };
}

class GetVendorsViewmodel extends BaseModel {
  String _crumbType = CrumbType.cY.name;
  String get crumbType => _crumbType;
  // String get crumbType => _crumbType.value;
  set setCrumbType(String cT) {
    _crumbType = cT;
    notifyListeners();
  }

  // ValueNotifier<String> get crum => ValueNotifier(_crumbType);
}
