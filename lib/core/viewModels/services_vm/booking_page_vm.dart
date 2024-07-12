import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';

class BookingViewModel extends BaseModel {
  //Calendar management
  DateTime get firstDay => DateTime.utc(2023);
  DateTime get lastDay => DateTime.utc(2099);
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  DateTime get focusedDay => _focusedDay;
  DateTime get selectedDate => _selectedDay;

  set setFocusedDay(DateTime focusedDay) {
    _focusedDay = focusedDay;
    notifyListeners();
  }

  set setSelectedDay(DateTime selectedDay) {
    _selectedDay = selectedDay;
    notifyListeners();
  }

  int _selectedSlotIndex = 0;
  int get selectedSlotIndex => _selectedSlotIndex;
  set setSlotIndex(int i) {
    _selectedSlotIndex = i;
    notifyListeners();
  }
}
