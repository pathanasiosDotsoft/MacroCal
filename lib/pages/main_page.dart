import 'package:MacroCal/miscellaneous/locales_consts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:MacroCal/miscellaneous/images.dart';
import 'package:MacroCal/pages/food_bank_page.dart';
import 'package:MacroCal/miscellaneous/functions.dart';
import 'package:MacroCal/pages/profile_page.dart';
import 'package:MacroCal/pages/historical_page.dart';
import 'package:MacroCal/pages/today_overview_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: TabBar(
          tabs: [
            Tab(
              icon: Image.asset(
                todayImagePath,
                width: navTabsImageSize,
                height: navTabsImageSize,
              ),
              text: LocaleConsts.tabbarOverview.tr()
            ),
            Tab(
              icon: Image.asset(
                foodsImagePath,
                width: navTabsImageSize,
                height: navTabsImageSize,
              ),
              text: LocaleConsts.tabbarFoodbank.tr()
            ),
            Tab(
              icon: Image.asset(
                historicalImagePath,
                width: navTabsImageSize,
                height: navTabsImageSize,
              ),
              text: LocaleConsts.tabbarHistorical.tr()
            ),
            Tab(
              icon: Image.asset(
                profileImagePath,
                width: navTabsImageSize,
                height: navTabsImageSize,
              ),
              text: LocaleConsts.tabbarProfile.tr()
            ),
          ],
        ),
      ),
      body: const TabBarView(
        physics: NeverScrollableScrollPhysics(),
        children: [
          TodaysPage(),
          FoodBankPage(),
          HistoricalPage(),
          ProfilePage(),
        ],
      ),
    );
  }
}
