import 'package:flutter/material.dart';
import 'package:flutter_application_7/providers/auth_provider.dart';
import 'package:flutter_application_7/screens/home_page.dart';
import 'package:flutter_application_7/screens/signup_page.dart';
import 'package:flutter_application_7/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<AuthProvider>();
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Login",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 30,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Please Login to Continue"),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                hint: "mohamed@gmail.com",
                label: "Email",
                prefixIcon: Icons.email,
                controller: emailController,
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      !value.contains("@gmail.com")) {
                    return "Check your Email";
                  }
                  return null;
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                hint: "12345678",
                label: "Password",
                prefixIcon: Icons.lock,
                controller: passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 8) {
                    return "Check your Password";
                  }
                  return null;
                },
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final bool success = await provider.loginProvider(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(provider.auth?.message ?? "Try Again"),
                      backgroundColor: success ? Colors.black : Colors.red,
                    ),
                  );

                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),

            Text("Already have an Account? "),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignupPage()),
                );
              },
              child: Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
