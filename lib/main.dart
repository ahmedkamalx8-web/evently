import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/l10n/translation/app_localizations.dart';
import 'package:evently/ui/auth/login_screen.dart';
import 'package:evently/ui/auth/register_Screen.dart';
import 'package:evently/ui/home/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'ui/event_managment/event_management_screen.dart';
import 'ui/setup_screen/setup_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
 var user = FirebaseAuth.instance.currentUser;
  runApp(ChangeNotifierProvider(
      create: (context)=> AppConfigProvider(),
      child:  MyApp(loggedIn : user != null,)));
}

class MyApp extends StatelessWidget {
  bool loggedIn;
   MyApp({required this.loggedIn ,super.key});
   late AppConfigProvider appConfigProvider;


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    appConfigProvider = Provider.of<AppConfigProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,
     localizationsDelegates: AppLocalizations.localizationsDelegates,
     supportedLocales: AppLocalizations.supportedLocales,
     locale: Locale(appConfigProvider.locale),
     themeMode: appConfigProvider.themeMode ,
     routes: {
        SetupScreen.routName: (_)=>SetupScreen(),
     LoginScreen.routName:(_)=>LoginScreen(),
       RegisterScreen.routeName:(_)=> RegisterScreen(),
       HomeScreen.routeName:(_)=> HomeScreen(),
       EventManagementScreen.routeName:(_)=> EventManagementScreen(),

     },
      initialRoute: loggedIn? HomeScreen.routeName : SetupScreen.routName,

    );
  }
}
