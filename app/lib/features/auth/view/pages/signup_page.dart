import 'package:flutter/material.dart';
import 'package:spotty/core/theme/app_pallet.dart';
import 'package:spotty/features/auth/view/widgets/custome_field.dart';
import 'package:spotty/features/auth/view/widgets/gradient_buttion.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Sign Up.",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            CustomField(hintText: 'Name', controller: nameController),
            CustomField(hintText: 'Email', controller: emailController),
            CustomField(
              hintText: 'Password',
              controller: passwordController,
              isObscure: true,
            ),
            SizedBox(height: 5),
            GradientButton(text: 'Sign Up', onPressed: () {}),
            SizedBox(height: 2),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.titleMedium,
                text: "Already Ahve a Account? ",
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
