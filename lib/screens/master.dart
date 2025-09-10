import 'package:flutter/material.dart';
import 'package:inspire_me/constants/app_list.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/widgets/custom_bottom_bar.dart';

class MasterScreen extends StatefulWidget{
   const MasterScreen({super.key});

  @override
  State<MasterScreen> createState() => _MasterScreenState();
}

class _MasterScreenState extends State<MasterScreen> {
  int selectedIndex=0;

 void onTap(index){
      setState(() {
        selectedIndex=index;
      });
 }

  @override
  Widget build(BuildContext context){
    return Scaffold(
        backgroundColor: AppColors.appQouteBoxColor,
      // appBar: CustomAppbar(title:AppList.bottomList[selectedIndex]['label'],),
      body:  AppList.bottomList[selectedIndex]['screen'],
    
      bottomNavigationBar:CustomBottomBar(selectedIndex: selectedIndex, onTap: onTap) ,
    );
  }
}