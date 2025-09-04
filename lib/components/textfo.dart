import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login/loginLogic.dart';
import '../bloc/login/loginState.dart';

class Textfo extends StatelessWidget {
  final String label;
  final Icon icon;
  final TextEditingController t1;

  Textfo({required this.label, required this.icon, required this.t1});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginLogic(),
      child: BlocBuilder<LoginLogic, LoginState>(
        builder: (context, state) {
          final cubit = context.read<LoginLogic>();
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextFormField(
              validator: (value) {
                if (label.toLowerCase() == "email") {
                  return cubit.validateEmail(value);
                } else if (label.toLowerCase() == "password") {
                  return cubit.validatePassword(value);
                } else if (label.toLowerCase() == "name") {
                  return cubit.validateName(value);
                }
                return null;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                labelText: label,
                labelStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.black54, // Default label color
                ),
                prefixIcon: icon,
                suffixIconColor: Colors.black54,
                prefixIconColor: Colors.black54,
                suffixIcon: (label.toLowerCase() == "password")
                    ? IconButton(
                        icon: Icon(
                          state.passwordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () {
                          cubit.togglePasswordVisibility();
                        },
                      )
                    : null,
                // Changes the border color when focused
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.black54,
                    width: 2.0,
                  ),
                ),

                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 2.0,
                  ),
                ),
                // Default border color when not focused
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.black54,
                  ),
                ),
              ),
              keyboardType: label.toLowerCase() == "email"
                  ? TextInputType.emailAddress
                  : TextInputType.text,
              controller: t1,
              obscureText: (label.toLowerCase() == "password")
                  ? !state.passwordVisible
                  : false,
            ),
          );
        },
      ),
    );
  }
}
