import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/theme/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageSwitch extends StatefulWidget {
  const LanguageSwitch({super.key});

  @override
  State<LanguageSwitch> createState() => _LanguageSwitchState();
}

class _LanguageSwitchState extends State<LanguageSwitch> {
late AppConfigProvider provider;
  @override
  Widget build(BuildContext context) {
    provider= Provider.of<AppConfigProvider>(context);
    return AnimatedToggleSwitch<String>.rolling(
      current: provider.locale,
      values: [
        "en",
        "ar"
      ],
      iconBuilder: (value , selected){
        if (value== "en")
          return Image.asset(AppAssets.eg);
        else
          return Image.asset(AppAssets.ar);
      },
      onChanged: (locale){
        provider.changeLocale(locale);

      },
      style: ToggleStyle(
        indicatorColor: Theme.of(context).colorScheme.primary,
        borderColor: Theme.of(context).colorScheme.primary,

      ),

    );
  }
}
