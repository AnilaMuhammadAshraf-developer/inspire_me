import 'package:flutter/material.dart';
import 'package:inspire_me/providers/qoute_provider.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/widgets/gradient_background.dart';
import 'package:provider/provider.dart';

class FavouriteScreen extends StatelessWidget{
  const FavouriteScreen({super.key});
  @override
  Widget build(BuildContext context){
    final qouteProvider = Provider.of<QouteProvider>(context, listen: false);
    final favQoutesList=qouteProvider.qouteFavList;
    return GradientBackground(
      child: Column(
        children: [
          SizedBox(height: 9),
          Center(
            child: Text(
              "Favorites",
              style: TextStyle(
                color: AppColors.appWhiteColor,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ),
          SizedBox(height: 20),
          favQoutesList.isEmpty ? noFavWidget(context) :
          Expanded(child: ListView.builder(
            itemCount: favQoutesList.length,
            itemBuilder:(context,index){
            var item=favQoutesList[index];
              return  qouteBox(context, item);
          }))
         
        ],),
        
    );
  }

    Widget qouteBox(BuildContext context, item) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 130,
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.all(7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: [
            AppColors.appQouteBoxColor,
            const Color.fromARGB(255, 125, 64, 147),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        
              Expanded(child: Text(
                  item['qoute'],
                  style: TextStyle(
                    color: AppColors.appWhiteColor,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.start,
               ),
              ),
         
          SizedBox(height: 5),
        
          Padding(
            padding: EdgeInsets.only(bottom: 9,right: 5,left:5,top:5),
          
              child: Text(
                item['author'],
                style: TextStyle(color: AppColors.appWhiteColor,fontWeight: FontWeight.bold),
              
            ),
          ),
        ],
      ),
    );
  }

  Widget noFavWidget(BuildContext context){
     return Container(
      width: MediaQuery.of(context).size.width,
      height: 250,
      margin: EdgeInsets.only(right:20,left: 20,bottom: 20,top:60),
      padding: EdgeInsets.all(7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [
            AppColors.appQouteBoxColor,
            const Color.fromARGB(255, 125, 64, 147),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.star,color: AppColors.appWhiteColor,size: 120,),
          Text("No Favorites Yet",style: TextStyle(color: AppColors.appWhiteColor,fontWeight: FontWeight.bold),)
        ]),
     );
  }
}