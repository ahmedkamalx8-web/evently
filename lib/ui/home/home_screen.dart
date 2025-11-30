import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/ui/event_managment/event_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import 'tabs/favourite_tab.dart';
import 'tabs/home/home_tab.dart';
import 'tabs/map_tab.dart';
import 'tabs/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabs = [HomeTab(), MapTab(), FavoriteTab(), ProfileTab()];
  late AppConfigProvider appConfigProvider;
  @override
  Widget build(BuildContext context) {
    appConfigProvider = Provider.of(context);
    return Scaffold(
        resizeToAvoidBottomInset: false,   
      body: Column(children: [Expanded(child: tabs[selectedIndex])]),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, EventManagementScreen.routeName);
        },
        elevation: 0,
        foregroundColor: AppColors.offWhite,
        backgroundColor:
            appConfigProvider.isDark()
                ? AppColors.darkPurple
                : AppColors.purple,
        shape: CircleBorder(
          side: BorderSide(width: 5, color: AppColors.offWhite),
        ),
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
        
            setState(() {
              selectedIndex = index;
            });
          },
          currentIndex: selectedIndex,
          selectedItemColor: AppColors.offWhite,
          unselectedItemColor: AppColors.offWhite,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Iconsax.home_outline),
              activeIcon: Icon(Iconsax.home_bold),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.location_outline),
              activeIcon: Icon(Iconsax.location_bold),
              label: 'Map',
            ),
        
            BottomNavigationBarItem(
              icon: Icon(Iconsax.heart_outline),
              activeIcon: Icon(Iconsax.heart_bold),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.user_outline),
              activeIcon: Icon(Iconsax.user_bold),
              label: 'Person',
            ),
          ],
        ),
      ),
    );
  }
}
