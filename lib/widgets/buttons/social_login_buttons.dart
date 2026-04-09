import 'package:flutter/material.dart';

class SocialLoginButtons extends StatelessWidget {
  final VoidCallback? onGooglePressed;
  final VoidCallback? onFacebookPressed;

  const SocialLoginButtons({
    super.key,
    this.onGooglePressed,
    this.onFacebookPressed,
  });

  @override
  Widget build(BuildContext context) {
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Or, Login with",
          style: TextStyle(color: Color(0xFFB3E5FC), fontSize: 12),
        ),
        SizedBox(
          width: 10,
        ),
        // Google Button
        GestureDetector(
              onTap: onGooglePressed,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.g_mobiledata, color: Colors.white),
              ),
        ),
        SizedBox(
          width: 10,
        ),
        // Facebook Button
        GestureDetector(
              onTap: onFacebookPressed,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
            ),
            child: const Icon(Icons.facebook, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
