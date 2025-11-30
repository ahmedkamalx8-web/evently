import 'package:evently/core/theme/app_assets.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/language_switch.dart';
import 'package:evently/data/firebase/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../l10n/translation/app_localizations.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = "/register";
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool passwordVisible = false;
  bool rePasswordVisible = false;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var locale = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(locale!.register), centerTitle: true),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(AppAssets.logo)],
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Name can't be empty";
                } else if (!RegExp(r"^[a-zA-Z\s]{2,50}$").hasMatch(value)) {
                  return "Enter valid name";
                }
                return null;
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                hintText: locale.name,
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "email can't be empty";
                } else if (!RegExp(
                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                ).hasMatch(value)) {
                  return "Enter valid email";
                }
                return null;
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,

              decoration: InputDecoration(
                hintText: locale.email,
                prefixIcon: Icon(Icons.email),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: passwordController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "password can't be empty";
                } else if (!RegExp(
                  r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$",
                ).hasMatch(value)) {
                  return "password must be strong";
                }
                return null;
              },
              obscureText: !passwordVisible,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                hintText: locale.password,
                prefixIcon: Icon(Icons.lock),
                suffixIcon: InkWell(
                  onTap: () {
                    setState(() {
                      passwordVisible = !passwordVisible;
                    });
                  },
                  child: Icon(
                    passwordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: rePasswordController,
              validator: (value) {
                if (value != passwordController.text) {
                  return "Passwords don't match";
                }
                return null;
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,

              obscureText: !rePasswordVisible,
              decoration: InputDecoration(
                hintText: locale.rePassword,
                prefixIcon: Icon(Icons.lock),
                suffixIcon: InkWell(
                  onTap: () {
                    setState(() {
                      rePasswordVisible = !rePasswordVisible;
                    });
                  },
                  child: Icon(
                    rePasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            FilledButton(
              onPressed: () async {
                if (isLoading) return;
                if (formKey.currentState!.validate()) {
                  try {
                    setState(() {
                      isLoading= true;
                    });
                    await FirebaseAuthService.createAccountWithEmailAndPassword(
                      email: emailController.text,
                      password: passwordController.text,
                      name: nameController.text,
                    );

                    Navigator.pop(context);
                  } catch (e) {
                    print(e);
                  }finally{
                    setState(() {
                      isLoading = false;
                    });
                  }
                }
              },
              child:  isLoading
                  ? CircularProgressIndicator(color: AppColors.offWhite):Text(locale.createAccount),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  text: locale.dontHaveAccount,
                  children: [
                    TextSpan(text: ' '),
                    TextSpan(
                      text: locale.login,
                      style: Theme.of(context).textTheme.titleMedium,
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pop(context);
                            },
                    ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [LanguageSwitch()],
            ),
          ],
        ),
      ),
    );
  }
}
