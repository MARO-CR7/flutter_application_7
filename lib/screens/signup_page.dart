import 'package:flutter/material.dart';
import 'package:flutter_application_7/providers/auth_provider.dart';
import 'package:flutter_application_7/screens/login_page.dart';
import 'package:flutter_application_7/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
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
                "Sign Up",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 30,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Please Sign Up to Continue"),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                hint: "Mohamed Ahmed",
                label: "Name",
                prefixIcon: Icons.person,
                controller: nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Check your Name";
                  }
                  return null;
                },
              ),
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
                hint: "01122334455",
                label: "Phone",
                prefixIcon: Icons.phone,
                controller: phoneController,
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      value.length < 11 ||
                      value.length > 11) {
                    return "Check your Phone";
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
                  final bool success = await provider.signUpProvider(
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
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
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  }
                }
              },
              child: Text("Sign Up"),
            ),

            Text("Already have an Account? "),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
