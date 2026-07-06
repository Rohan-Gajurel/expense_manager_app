// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:expense_manager_app/repository/screens/authentication/passwordscreen.dart';
import 'package:expense_manager_app/repository/screens/authentication/signupscreen.dart';
import 'package:expense_manager_app/repository/screens/home/homescreen.dart';
import 'package:expense_manager_app/repository/widgets/uihelper.dart';
import 'package:expense_manager_app/core/auth_service.dart';
import 'package:dio/dio.dart';
import 'package:expense_manager_app/repository/screens/bottomnav/bottomnavscreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthService authService = AuthService();

  bool isLoading = false;

  Future<void> login() async {
    setState(() {
      isLoading = true;
    });

    try {
      await authService.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login Successful"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BottomNavScreen(),
        ),
      );
    } on DioException catch (e) {
      if (!mounted) return;

      String message = "Login Failed";

      if (e.response != null) {
        if (e.response!.data is Map &&
            e.response!.data['message'] != null) {
          message = e.response!.data['message'];
        } else {
          message = e.response!.data.toString();
        }
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 63, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // GestureDetector(
                  //   onTap: () {
                  //     Navigator.pop(context);
                  //   },
                  //   child: Uihelper.customImage(
                  //     "Vector.png",
                  //     width: 20,
                  //     height: 15,
                  //   ),
                  // ),
                  SizedBox(width: 89),
                  Uihelper.customText(
                    text: "Log In",
                    size: 24,
                    color: Color(0xFF2260FF),
                    fontweight: FontWeight.w600,
                    fontFamily: "Leauge Spartan",
                  ),
                ],
              ),
              SizedBox(height: 15),
              Uihelper.customText(
                text: "Welcome",
                size: 24,
                color: Color(0xFF2060FF),
                fontweight: FontWeight.w600,
                fontFamily: "Leauge Spartan",
              ),
              SizedBox(height: 20),
              Uihelper.customText(
                text: "Email or Mobile Number",
                size: 20,
                color: Color(0xFF000000),
                fontweight: FontWeight.w500,
                fontFamily: "Email",
              ),
              SizedBox(height: 5),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "example@example.com",
                  hintStyle: TextStyle(color: Color(0xFF809CFF)),
                  filled: true,
                  fillColor: Color(0xFFECF1FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Uihelper.customText(
                text: "Password",
                size: 20,
                color: Color(0xFF000000),
                fontweight: FontWeight.w500,
                fontFamily: "Email",
              ),
              SizedBox(height: 5),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "**********",
                  hintStyle: TextStyle(color: Color(0xFF809CFF)),
                  filled: true,
                  fillColor: Color(0xFFECF1FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: Icon(Icons.visibility_off, color: Colors.black),
                ),
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PasswordScreen(),
                        ),
                      ),
                    },
                    child: Uihelper.customText(
                      text: "Forget Password",
                      size: 14,
                      color: Color(0xFF2060FF),
                      fontweight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2260FF),
                    minimumSize: Size(207, 45),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(30),
                    ),
                  ),
                  onPressed: isLoading ? null : () {
                    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill in all fields"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                    login();
                  },
                    
                  child: isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Uihelper.customText(
                          text: "Log In",
                          size: 24,
                          color: const Color(0xFFFFFFFF),
                          fontweight: FontWeight.w500,
                        ),
                ),
              ),
              SizedBox(height: 15),
              Center(
                child: Uihelper.customText(
                  text: "or sign up with",
                  size: 14,
                  color: Color(0xFF000000),
                  fontweight: FontWeight.w300,
                  fontFamily: "Leauge Spartan",
                ),
              ),
              SizedBox(height: 15),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ElevatedButton(
                    //   style: ElevatedButton.styleFrom(
                    //     backgroundColor: Color(0xFFCAD6FF),
                    //     minimumSize: Size(40, 40),
                    //     shape: CircleBorder(),
                    //   ),
                    //   onPressed: () {},
                    //   child: Uihelper.customImage('Ellipse 35.png'),
                    // ),
                    // ElevatedButton(
                    //   style: ElevatedButton.styleFrom(
                    //     backgroundColor: Color(0xFFCAD6FF),
                    //     minimumSize: Size(40, 40),
                    //     shape: CircleBorder(),
                    //   ),
                    //   onPressed: () {},
                    //   child: Uihelper.customImage('Group 98.png'),
                    // ),
                    // ElevatedButton(
                    //   style: ElevatedButton.styleFrom(
                    //     backgroundColor: Color(0xFFCAD6FF),
                    //     minimumSize: Size(40, 40),
                    //     shape: CircleBorder(),
                    //   ),
                    //   onPressed: () {},
                    //   child: Uihelper.customImage('Vector 164.png'),
                    // ),
                  ],
                ),
              ),
              SizedBox(height: 35),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Uihelper.customText(
                      text: "Don't have an account? ",
                      size: 14,
                      color: Color(0xFF070707),
                      fontweight: FontWeight.w300,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
                      },
                      child: Uihelper.customText(
                        text: "Sign up",
                        size: 14,
                        color: Color(0xFF2260FF),
                        fontweight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
