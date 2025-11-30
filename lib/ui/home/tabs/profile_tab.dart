import 'package:evently/core/theme/app_assets.dart';
import 'package:evently/core/widgets/language_switch.dart';
import 'package:evently/core/widgets/theme_Switch.dart';
import 'package:evently/data/firebase/firebase_auth.dart';
import 'package:evently/l10n/translation/app_localizations.dart';
import 'package:evently/ui/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    var user = FirebaseAuthService.getUserData();
    return Column(
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80)),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Container(
                    width: 120,
                    height: 120,
          
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(100),
                        bottomLeft: Radius.circular(100),
                        bottomRight: Radius.circular(100),
                      ),
                      image: DecorationImage(
                        image:
                            user?.photoURL == null
                                ? AssetImage(AppAssets.logo)
                                : NetworkImage(user?.photoURL ?? ""),
                      ),
                    ),
                  ),
                  SizedBox(width: 16,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.displayName ?? "",
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Theme.of(context).colorScheme.surface,
                          ),
                        ),    Text(
                          user?.email ?? "",
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Theme.of(context).colorScheme.surface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
     Expanded(
       child: Padding(
         padding: const EdgeInsets.all(16.0),
         child: Column(
           children: [   Row(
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
             ),],
         ),
       ),
     ),
        Padding(
          padding:  EdgeInsets.only(bottom: 30 , left: 16 , right: 16),
          child: FilledButton(onPressed: (){
            FirebaseAuthService.logout();
            Navigator.pushReplacementNamed(context,LoginScreen.routName);
          },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red
              ),
              child: Row(
            children: [
              Icon(Iconsax.logout_1_outline , size: 32,), SizedBox(width: 8,), Text("Logout")
            ],
          )),
        )
      ],
    );
  }
}
