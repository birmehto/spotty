import 'package:flutter/material.dart';

import '../../../../core/theme/app_pallet.dart';
import '../widgets/custome_field.dart';
import '../widgets/gradient_buttion.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Sign In.",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            CustomField(hintText: 'Email', controller: emailController),
            CustomField(
              hintText: 'Password',
              controller: passwordController,
              isObscure: true,
            ),
            SizedBox(height: 2),
            GradientButton(text: 'LogIn', onPressed: () {}),
            SizedBox(height: 2),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.titleSmall,
                text: "Don't have a account? ",
                children: [
                  TextSpan(
                    text: "Sign Up",
                    style: TextStyle(color: AppPallete.gradient2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
