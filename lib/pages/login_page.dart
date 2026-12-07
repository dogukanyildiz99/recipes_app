import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipes_app/services/auth_service.dart';
import 'package:recipes_app/theme/app_colors.dart';
import 'package:status_alert/status_alert.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  
  @override
  State<StatefulWidget> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _loginFormKey = GlobalKey();
  
  String? username, password;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.sage,
      appBar: AppBar(
        backgroundColor:  AppColors.sage,
        centerTitle: true,
        title: Text(
          "Login",
          style: TextStyle(
            color: AppColors.darkGreen,
          ),
        ),
      ),
      body: SafeArea(
        child: _buildUI(),
      ),
    ); 
  }

  Widget _buildUI() {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _title(),
          _loginForm(),
        ],
      ),
    );
  }

  Widget _title() {
    return Column(
      children: [
        Text(
          "Recipes App",
          style: GoogleFonts.lato(
            fontSize: 35,
            fontWeight: FontWeight.normal,
            color: AppColors.darkGreen,
          ),
        ),
        Text(
          "🍽️",
          style: TextStyle(
            fontSize: 60,
          ),
        ),
      ],
    );
  }

  Widget _loginForm() {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.30,
      width: MediaQuery.sizeOf(context).width * 0.90,
      child: Form(
        key: _loginFormKey,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
              TextFormField(
                initialValue: "emilys",
                onSaved: (value) {
                  setState(() {
                    username = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a username";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Username",
                ),
              ),
              TextFormField(
                initialValue: "emilyspass",
                onSaved: (value) {
                  setState(() {
                    password = value;
                  });
                },
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 5) {
                    return "Please enter a valid password";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Password",
                ),
              ),
              _loginButton(),
          ],
        ),
      ),
    );
  }

  Widget _loginButton() {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkGreen,
          foregroundColor: AppColors.sage,
        ),
        onPressed: () async {
          if (_loginFormKey.currentState?.validate() ?? false) {
            _loginFormKey.currentState?.save();
            bool result = await AuthService().login(
              username!,
              password!,
            );
            if (result) {
              // ignore: use_build_context_synchronously
              Navigator.pushReplacementNamed(context, "/home");
            } else {
              StatusAlert.show(
                context,
                duration: const Duration(seconds: 2),
                title: 'Login Failed!',
                subtitle: 'Please try again.',
                configuration: const IconConfiguration(
                  icon: Icons.error,
                  color: AppColors.lightGreen,
                ),
                maxWidth: 260,
                );
            }
          }
        },
        child: const Text(
          "Login",
        ),
      ),
    );
  }
}