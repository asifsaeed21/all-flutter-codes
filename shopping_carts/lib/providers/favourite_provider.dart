import 'package:flutter/foundation.dart';

class FavouriteItemProvider with ChangeNotifier {
  List<int> _selected_item = [];

  List<int> get selecteditem => _selected_item;

  void additems(int value) {
    if (!_selected_item.contains(value)) {
      _selected_item.add(value);
      notifyListeners();
    }
  }

  void removeitems(int value) {
    if (_selected_item.contains(value)) {
      _selected_item.remove(value);
      notifyListeners();
    }
  }
}
