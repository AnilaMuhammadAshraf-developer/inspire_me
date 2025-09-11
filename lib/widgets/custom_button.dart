import 'package:flutter/material.dart';
import 'package:inspire_me/utils/app_colors.dart';

class CustomButton extends StatelessWidget{
  final String label;
  final VoidCallback onTap;
  final double? radius;
  final EdgeInsets? margin;
  const CustomButton({super.key,required this.label,required this.onTap, this.radius=30,this.margin});

  @override
  Widget build(BuildContext context){
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 50,
      margin:margin ?? null,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius!),
        color: AppColors.appBtnColor,
      ),
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.appWhiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}