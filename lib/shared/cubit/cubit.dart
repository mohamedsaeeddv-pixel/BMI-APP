// ignore_for_file: non_constant_identifier_names


import 'package:flutter_bloc/flutter_bloc.dart';

import '../network/local/cache_helper.dart';
import 'states.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  bool isDark = false;

  void changeAppMode({bool? fromCache}) {
    if (fromCache == null) {
      isDark = !isDark;
      CacheHelper.putData(key: 'isDark', value: isDark).then((value) {
        emit(ChanageAppModeState());
      });
    } else {
      isDark = fromCache;
      emit(ChanageAppModeState());
    }
  }
}
