import 'package:flutter/foundation.dart';
import 'package:pedal_track_app/features/bottom/bottom_model.dart';

typedef _ViewModel = ChangeNotifier;

abstract interface class BottomViewModel extends _ViewModel {
  BottomModel get bottomModel;

  void updateIndexBottom(int index);
}

class BottomViewModelImpl extends _ViewModel implements BottomViewModel {
  BottomModel _bottomModel = BottomModel();

  @override
  BottomModel get bottomModel => _bottomModel;

  @override
  void updateIndexBottom(int index) {
    final bottomModel = BottomModel(indexTab: index);
    _emit(bottomModel);
  }

  void _emit(BottomModel newValue) {
    _bottomModel = newValue;
    notifyListeners();
    debugPrint('BottomController: ${_bottomModel.indexTab}');
  }
}
