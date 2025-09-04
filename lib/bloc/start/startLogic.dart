import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:final_project/bloc/start/startState.dart';

class Startlogic extends Cubit<StartState>{

  Startlogic(super.initialState);

  void start_Loading() {

    emit(StartLoading());
    Future.delayed(Duration(seconds: 2), () {
      emit(endLoaded());
    });


  }

}