import 'package:flutter_bloc/flutter_bloc.dart';

class AppSectionCubit extends Cubit<int> {
  AppSectionCubit() : super(0);

  void changeTab(int index) {
    if (index != state) emit(index);
  }
}
