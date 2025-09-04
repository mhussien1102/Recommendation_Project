import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/bloc/start/startLogic.dart';
import 'package:final_project/bloc/start/startState.dart';
import 'package:final_project/components/btn.dart';
import 'package:final_project/pages/login.dart';

class Start extends StatelessWidget {
  const Start({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Startlogic(StartInitial()),
      child: SafeArea(
        child: Scaffold(
            appBar: AppBar(centerTitle: true, backgroundColor: Colors.black),
            body: BlocConsumer<Startlogic, StartState>(
              listener: (context, state) {
                if (state is endLoaded) {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                }
              },
              builder: (context, state) {
                Startlogic obj = BlocProvider.of(context);

                if (state is StartLoading) {
                  return Center(
                      child: CircularProgressIndicator(
                    color: Colors.black45,
                  ));
                } else {
                  return Container(
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child:
                              Btn(txt: "Start", onPressed: obj.start_Loading),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_outlined,
                          size: 50,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  );
                }
              },
            )),
      ),
    );
  }
}
