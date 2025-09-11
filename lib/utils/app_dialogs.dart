import 'package:flutter/material.dart';
import 'package:inspire_me/utils/app_colors.dart';



class AppDialogs{

  static Future showCustomDialog(BuildContext context,heading,message,onTapFunction){
    return   showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height:50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color:AppColors.appQouteBoxColor,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child:Center(
                      child:Text(
                   heading,textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color:AppColors.appWhiteColor),
                  ),
                      ),
                  ),
                   
                  Icon(Icons.check_circle, color: AppColors.appBtnColor, size: 120),
                
                 
                 
                  Padding(padding: EdgeInsets.only(right:10,left:10),
                  child: Text(message,textAlign: TextAlign.center,),
                  ),
                
                 Padding(padding: EdgeInsets.only(right:10,left:10),
                  child:SizedBox(
                    
                    width: double.infinity,
                  child:ElevatedButton(
            
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appGradientColor1,
                    ),
                      
                    onPressed:()=>onTapFunction(context),
                
                    child: Text(
                      "Ok",
                      style: TextStyle(color: AppColors.appWhiteColor),
                    ),
                  ),
                  ),
                 ),
                ],
              ),
            ),
          );
        });
  }


  static Future showErrorDialog(BuildContext context,message){
    return   showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height:50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color:AppColors.appQouteBoxColor,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child:Center(
                      child:Text(
                   "Error",textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color:AppColors.appWhiteColor),
                  ),
                      ),
                  ),
                   
                  Icon(Icons.error, color: AppColors.appRedColor, size: 120),
                
                 
                 
                  Padding(padding: EdgeInsets.only(right:10,left:10),
                  child: Text(message,textAlign: TextAlign.center,),
                  ),
                
                 Padding(padding: EdgeInsets.only(right:10,left:10),
                  child:SizedBox(
                    
                    width: double.infinity,
                  child:ElevatedButton(
            
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appGradientColor1,
                    ),
                      
                    onPressed:()=>Navigator.pop(context),
                
                    child: Text(
                      "Ok",
                      style: TextStyle(color: AppColors.appWhiteColor),
                    ),
                  ),
                  ),
                 ),
                ],
              ),
            ),
          );
        });
  }


  
}