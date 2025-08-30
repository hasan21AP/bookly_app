import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'is_searched_state.dart';

class IsSearchedCubit extends Cubit<IsSearchedState> {
  IsSearchedCubit() : super(IsSearchedInitial());

  bool isSearch = false;

  void searchOnTap() {
    isSearch == false ? isSearch = true : isSearch = true;
    emit(IsSearchedOn());
  }

  void onEditingComplete() {
    isSearch = false;
    emit(IsSearchedOff());
  }

  void onTapOutSide() {
    isSearch = false;
    emit(IsSearchedOff());
  }
}
