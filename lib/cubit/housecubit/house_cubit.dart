import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'house_state.dart';

class HouseCubit extends Cubit<HouseState> {
  HouseCubit() : super(HouseInitial());
}
