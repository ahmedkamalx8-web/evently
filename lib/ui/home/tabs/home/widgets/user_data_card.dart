import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/data/models/category.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import '../../../../../core/provider/app_config_provider.dart';

class UserDataCard extends StatefulWidget {
  final User? user;
  final Category selectedCategory;
  final List<Category> categories;
  final Function(int) changeSelectedCategory;

  const UserDataCard({
    super.key,
    this.user,
    required this.selectedCategory,
    required this.categories,
    required this.changeSelectedCategory,
  });

  @override
  State<UserDataCard> createState() => _UserDataCardState();
}

class _UserDataCardState extends State<UserDataCard> {
  late AppConfigProvider provider;

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfigProvider>(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: provider.isDark() ? AppColors.darkPurple : AppColors.purple,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Back ✨',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color:
                              provider.isDark()
                                  ? AppColors.offWhite
                                  : AppColors.lightBlue,
                        ),
                      ),
                      Text(
                        widget.user?.displayName ?? 'no name',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color:
                              provider.isDark()
                                  ? AppColors.offWhite
                                  : AppColors.lightBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    provider.changeTheme(
                      provider.isDark() ? ThemeMode.light : ThemeMode.dark,
                    );
                  },
                  icon: Icon(
                    provider.isDark() ? Icons.dark_mode : Icons.light_mode,
                    color:
                        provider.isDark()
                            ? AppColors.offWhite
                            : AppColors.lightBlue,
                  ),
                ),
                InkWell(
                  onTap: () {
                    provider.changeLocale(provider.isEn() ? "ar" : "en");
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color:
                          provider.isDark()
                              ? AppColors.offWhite
                              : AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      provider.isEn() ? "En" : "ع",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Iconsax.location_outline,
                  color:
                      provider.isDark()
                          ? AppColors.offWhite
                          : AppColors.lightBlue,
                ),
                SizedBox(width: 8),
                Text(
                  'Cairo , Egypt',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color:
                        provider.isDark()
                            ? AppColors.offWhite
                            : AppColors.lightBlue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            DefaultTabController(
              length: widget.categories.length,
              child: TabBar(
                indicator: BoxDecoration(),
                dividerHeight: 0,
                labelPadding: EdgeInsets.symmetric(horizontal: 8),
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                onTap: widget.changeSelectedCategory,

                tabs:
                    widget.categories
                        .map(
                          (e) => Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  widget.selectedCategory.id == e.id
                                      ? AppColors.offWhite
                                      : Colors.transparent,
                              border: Border.all(
                                width: 1,
                                color: AppColors.offWhite,
                              ),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  e.icon,
                                  color:
                                      widget.selectedCategory.id == e.id
                                          ? Theme.of(context).primaryColor
                                          : AppColors.offWhite,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  provider.isEn() ? e.nameEn : e.nameAr,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium!.copyWith(
                                    color:
                                        widget.selectedCategory.id == e.id
                                            ? Theme.of(context).primaryColor
                                            : AppColors.offWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
