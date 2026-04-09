import 'package:flutter/material.dart';
import 'package:stayseek/widgets/index.dart';
import 'rent_signup_screen.dart';

class RentLoginScreen extends StatefulWidget {
  const RentLoginScreen({super.key});

  @override
  State<RentLoginScreen> createState() => _RentLoginScreenState();
}

class _RentLoginScreenState extends State<RentLoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Sign In',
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
                          hintText: "Please enter your Phone or Email",
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          hintText: "Please enter your Password",
                          isPassword: true,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        
                        SizedBox(
                          width: double.infinity,
                          child: AnimatedGradientButton(
                            text: "Sign In →",
                            onPressed: () {
                              // TODO: Implement sign in logic for find feature
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Don't have an account? ",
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
                                        const RentSignupScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Sign Up",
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
                            // TODO: Implement Google login
                          },
                          onFacebookPressed: () {
                            // TODO: Implement Facebook login
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
