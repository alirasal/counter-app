import 'package:counter/countmodel.dart';
import 'package:flutter/material.dart';

class countercontroller extends ChangeNotifier {
  countmodel _result = countmodel(count: 0);
  countmodel get result => _result;
  int _saved = 0;
  int get saved => _saved;

  void increment() {
    _result.count++;
    notifyListeners();
  }

  void decrement() {
    if (_result.count > 0) {
      _result.count--;
      notifyListeners();
    }
  }

  void save() {
    _saved = _result.count;
    _result.count = 0;
    notifyListeners();
  }
}
