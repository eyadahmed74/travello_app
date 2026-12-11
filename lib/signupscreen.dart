import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'homescreen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool agreeTerms = false;

  InputDecoration _fieldDecoration(String hint, String iconPath) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
      filled: true,
      fillColor: const Color(0xffF3F3F3),
      suffixIcon: Padding(
        padding: const EdgeInsets.all(14),
        child: Image.asset(iconPath, width: 20, height: 20),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Image.asset('images/Group 31.png', height: 160),

              const SizedBox(height: 20),

              const Text(
                'Get Started',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff333333),
                ),
              ),
              const Text(
                'by creating a free account.',
                style: TextStyle(fontSize: 13, color: Color(0xff333333)),
              ),

              const SizedBox(height: 40),

              TextField(
                keyboardType: TextInputType.name,
                decoration: _fieldDecoration('Full name', 'images/ep_user.png'),
              ),

              const SizedBox(height: 12),

              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: _fieldDecoration(
                  'Valid email',
                  'images/ic_outline-email.png',
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                keyboardType: TextInputType.phone,
                decoration: _fieldDecoration(
                  'Phone number',
                  'images/bi_phone.png',
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                decoration: _fieldDecoration(
                  'Strong password',
                  'images/Group 43362.png',
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: Checkbox(
                      value: agreeTerms,
                      activeColor: const Color(0xffFF3951),
                      onChanged: (value) {
                        setState(() {
                          agreeTerms = value!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'By checking the box you agree to our ',
                        style: TextStyle(fontSize: 10, color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'Terms',
                            style: TextStyle(color: Color(0xffFF3951)),
                          ),
                          TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Conditions',
                            style: TextStyle(color: Color(0xffFF3951)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFF3951),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Next',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Text.rich(
                TextSpan(
                  text: 'Already a member? ',
                  style: const TextStyle(fontSize: 13, color: Colors.black),
                  children: [
                    TextSpan(
                      text: 'Login in',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xffFF3951),
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pop(context);
                        },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
