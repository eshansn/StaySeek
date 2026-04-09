import 'package:flutter/material.dart';
import 'package:stayseek/widgets/index.dart';
import 'rent_login_screen.dart';

class RentSignupScreen extends StatefulWidget {
  const RentSignupScreen({super.key});

  @override
  State<RentSignupScreen> createState() => _RentSignupScreenState();
}

class _RentSignupScreenState extends State<RentSignupScreen> {
  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/BG1.png', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24).copyWith(
                bottom: keyboardHeight,
                top: 40,
              ),
              child: Column(
                children: [
                  SizedBox(height: keyboardHeight > 0 ? 20 : 280),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GlassContainer(
                    child: Column(
                      children: [
                        CustomTextField(
                          hintText: "Please enter your Username",
                          keyboardType: TextInputType.text,
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          hintText: "Please enter your Email",
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          hintText: "Please enter your Password",
                          isPassword: true,
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          hintText: "Please confirm your Password",
                          isPassword: true,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: AnimatedGradientButton(
                            text: "Sign Up →",
                            onPressed: () {
                              // TODO: Implement sign up logic for rent feature
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Already have an account? ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const RentLoginScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Sign In",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SocialLoginButtons(
                          onGooglePressed: () {
                            // TODO: Implement Google sign up
                          },
                          onFacebookPressed: () {
                            // TODO: Implement Facebook sign up
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: keyboardHeight > 0 ? 20 : 320),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
