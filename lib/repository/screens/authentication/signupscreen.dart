import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:expense_manager_app/core/auth_service.dart';
import 'package:expense_manager_app/repository/screens/authentication/loginscreen.dart';
import 'package:expense_manager_app/repository/widgets/uihelper.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmationController =
      TextEditingController();

  final AuthService auth = AuthService();

  bool isLoading = false;

  Future<void> signup() async {
    if (_nameController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (_passwordController.text != _confirmationController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await auth.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        passwordConfirmation: _confirmationController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Registration Successful"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(),
        ),
      );
    } on DioException catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.response?.data.toString() ?? "Unknown error"),
      ),
    );
  }

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(vertical: 63, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SizedBox(width: 89),
                  Uihelper.customText(
                    text: "New Account",
                    size: 24,
                    color: const Color(0xFF2260FF),
                    fontweight: FontWeight.w600,
                    fontFamily: "League Spartan",
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Uihelper.customText(
                text: "Full Name",
                size: 20,
                color: Colors.black,
                fontweight: FontWeight.w500,
                fontFamily: "League Spartan",
              ),

              const SizedBox(height: 5),

              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: "Ram Smith",
                  filled: true,
                  fillColor: const Color(0xFFECF1FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Uihelper.customText(
                text: "Email",
                size: 20,
                color: Colors.black,
                fontweight: FontWeight.w500,
                fontFamily: "League Spartan",
              ),

              const SizedBox(height: 5),

              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "example@example.com",
                  filled: true,
                  fillColor: const Color(0xFFECF1FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Uihelper.customText(
                text: "Password",
                size: 20,
                color: Colors.black,
                fontweight: FontWeight.w500,
                fontFamily: "League Spartan",
              ),

              const SizedBox(height: 5),

              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "********",
                  filled: true,
                  fillColor: const Color(0xFFECF1FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Uihelper.customText(
                text: "Confirm Password",
                size: 20,
                color: Colors.black,
                fontweight: FontWeight.w500,
                fontFamily: "League Spartan",
              ),

              const SizedBox(height: 5),

              TextFormField(
                controller: _confirmationController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "********",
                  filled: true,
                  fillColor: const Color(0xFFECF1FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: Uihelper.customText(
                  text: "By continuing, you agree to",
                  size: 14,
                  color: Colors.black,
                  fontweight: FontWeight.w300,
                  fontFamily: "League Spartan",
                ),
              ),

              const SizedBox(height: 5),

              Center(
                child: Uihelper.customText(
                  text: "Terms of Use and Privacy Policy.",
                  size: 14,
                  color: Colors.black,
                  fontweight: FontWeight.w300,
                  fontFamily: "League Spartan",
                ),
              ),

              const SizedBox(height: 20),
              Center(
                child: SizedBox(
                  width: 207,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2260FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: isLoading ? null : signup,
                    child: isLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            "Sign Up",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: Uihelper.customText(
                  text: "or sign up with",
                  size: 14,
                  color: Colors.black,
                  fontweight: FontWeight.w300,
                  fontFamily: "League Spartan",
                ),
              ),

              const SizedBox(height: 35),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Uihelper.customText(
                      text: "Already have an account? ",
                      size: 14,
                      color: Colors.black,
                      fontweight: FontWeight.w300,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LoginScreen(),
                          ),
                        );
                      },
                      child: Uihelper.customText(
                        text: "Login",
                        size: 14,
                        color: const Color(0xFF2260FF),
                        fontweight: FontWeight.w600,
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }
}