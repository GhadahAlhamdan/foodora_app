import 'package:flutter/material.dart';
import 'package:fodoora_app/feature/auth/widget/auth_textfield.dart';
import 'package:fodoora_app/feature/auth/widget/social_buttons.dart';
import '../controller/signup_controller.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SignUpController();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            AuthTextField(
              controller: controller.usemController,
              hintText: "Enter email or username",
              validator: controller.validateEmail,
            ),
            const SizedBox(height: 12),
            AuthTextField(
              controller: controller.passwordController,
              hintText: "Password",
              obscureText: true,
              validator: controller.validatePassword,
            ),
            const SizedBox(height: 12),
            AuthTextField(
              controller: controller.confirmPasswordController,
              hintText: "Confirm Password",
              obscureText: true,
              validator: controller.validateConfirmPassword,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () => controller.signUp(context),
                child: const Text(
                  "Sign Up",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Poppins",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "OR",
              style: TextStyle(color: Color(0xFFA8A7A7), fontSize: 12),
            ),
            const SizedBox(height: 20),
            const SocialButtons(),
          ],
        ),
      ),
    );
  }
}
