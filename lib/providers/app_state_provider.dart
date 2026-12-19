
import 'package:flutter/cupertino.dart';

class AppStateProvider extends ChangeNotifier {

  int _selectedTab = 0;

  int get selectedTab => _selectedTab;

  void selectTab( int index) {
    _selectedTab = index;
    notifyListeners();
  }
}