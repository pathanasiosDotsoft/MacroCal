import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:MacroCal/components/language_switch.dart';
import 'package:MacroCal/miscellaneous/functions.dart';
import 'package:MacroCal/themes/app_themes.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          tr('settings_page.title'),
          style: appBarStyle(),
        ),
        backgroundColor: AppTheme.dark.scaffoldBackgroundColor,
      ),
      body: const Center(
        child: LanguageSwitch(),
      ),
    );
  }
}
