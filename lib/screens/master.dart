import 'package:flutter/material.dart';
import 'package:inspire_me/constants/app_list.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/widgets/custom_bottom_bar.dart';
import 'package:inspire_me/widgets/custom_drawer.dart';

class MasterScreen extends StatefulWidget {
  const MasterScreen({super.key});

  @override
  State<MasterScreen> createState() => _MasterScreenState();
}

class _MasterScreenState extends State<MasterScreen> {
  int selectedIndex = 0;

  void onTap(index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      centerTitle: true,
      title: Text(AppList.bottomList[selectedIndex]['label'],style: TextStyle(color: AppColors.appWhiteColor),),
    toolbarHeight: 56, 
    backgroundColor: Colors.transparent,
    elevation: 0,
    automaticallyImplyLeading: true,
  ),
      backgroundColor: AppColors.appGradientColor2,

      body: AppList.bottomList[selectedIndex]['screen'],
      drawer: CustomDrawer(),
      bottomNavigationBar: CustomBottomBar(
        selectedIndex: selectedIndex,
        onTap: onTap,
      ),
    );
  }
}
