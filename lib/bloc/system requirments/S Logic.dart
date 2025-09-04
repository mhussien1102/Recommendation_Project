import 'package:bloc/bloc.dart';
import 'package:final_project/bloc/system%20requirments/S%20state.dart';
import 'package:meta/meta.dart';



class SystemRequirmentsCubit extends Cubit<SystemRequirmentsState> {
  SystemRequirmentsCubit() : super(SystemRequirmentsInitial());

  void validateFields(String cpu, String gpu, String ram, String game) {
    if (cpu.isEmpty || gpu.isEmpty || ram.isEmpty || game.isEmpty) {
      emit(SystemRequirmentsInvalid("Please fill all the fields"));
    } else {
      emit(SystemRequirmentsValid());
    }
  }
}