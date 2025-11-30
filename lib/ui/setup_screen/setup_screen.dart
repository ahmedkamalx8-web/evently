import 'package:evently/core/theme/app_assets.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/language_switch.dart';
import 'package:evently/core/widgets/theme_Switch.dart';
import 'package:evently/l10n/translation/app_localizations.dart';
import 'package:evently/ui/auth/login_screen.dart';
import 'package:flutter/material.dart';

class SetupScreen extends StatelessWidget {
  static const String routName = '/setupScreen';
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppAssets.firstLogo ,)
                ],
              ),
              Expanded(child: Image.asset(AppAssets.secondLogo)),
              SizedBox(height: 16,),
              Text(AppLocalizations.of(context)!.personalizeYourExperience ,style: Theme.of(context).
              textTheme.titleLarge),
              SizedBox(height: 16,),
              Text(AppLocalizations.of(context)!.personalizeYourExperienceMessage ,style: Theme.of(context).
              textTheme.bodyLarge,),
              SizedBox(height: 16,),
              Row(
                children: [
                  Text(AppLocalizations.of(context)!.letsGo, style: Theme.of(context).
                  textTheme.titleLarge),
                  Spacer(),
                  LanguageSwitch(),
                ],
              ),
              SizedBox(height: 16,),
              Row(
                children: [
                  Text(AppLocalizations.of(context)!.theme, style: Theme.of(context).
                  textTheme.titleLarge),
                  Spacer(),
                  ThemeSwitch(),
                ],
              ),
              SizedBox(height: 16,),
              FilledButton(onPressed: (){
                Navigator.pushReplacementNamed(context, LoginScreen.routName);
              }, child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Let’s Start'),
                ],
              )

              )

            ],
          ),
        ),
      ),


    );
  }
}
