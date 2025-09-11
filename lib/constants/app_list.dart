import 'package:flutter/material.dart';
import 'package:inspire_me/screens/favourite.dart';
import 'package:inspire_me/screens/home.dart';
import 'package:inspire_me/utils/app_colors.dart';

class AppList {
  static const List<Map<String, dynamic>> bottomList = [
     {
      "label": "Home",
      "icon": Icon(Icons.home, color: AppColors.appWhiteColor),
      "screen": HomeScreen(),
    },
    {
      "label": "Favourites",
      "icon": Icon(Icons.favorite, color: AppColors.appWhiteColor),
      "screen": FavouriteScreen(),
    },
    // {
    //   "label": "Share",
    //   "icon": Icon(Icons.share_sharp, color: AppColor.appWhiteColor),
    //   "screen": HomeScreen(),
    // },
  ];
}
