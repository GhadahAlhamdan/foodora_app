import 'package:flutter/material.dart';
import 'package:fodoora_app/feature/auth/controller/login_controller.dart';
import 'package:fodoora_app/feature/auth/widget/auth_textfield.dart';
import 'package:fodoora_app/feature/auth/widget/social_buttons.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final controller = LoginController();

  @override
  Widget build(BuildContext context) {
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
            const SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () => controller.login(context),
                child: const Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Poppins",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(color: Color(0xFFA8A7A7), fontSize: 10),
                ),
              ),
            ),

            SizedBox(height: 20),
            const Text(
              "OR",
              style: TextStyle(color: Color(0xFFA8A7A7), fontSize: 12),
            ),
            const SizedBox(height: 35),
            const SocialButtons(),
          ],
        ),
      ),
    );
  }
}
