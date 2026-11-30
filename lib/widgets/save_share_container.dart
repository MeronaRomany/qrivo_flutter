import 'package:flutter/material.dart';

import '../core/config/theme/app_color.dart';

class SaveShareContainer extends StatelessWidget {
  String title;
  IconData icon;
  SaveShareContainer({super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.primary300,
      ),
      child: Center(
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon ,color: AppColors.primary0,),
            Text(title,style:TextStyle(color: AppColors.primary0,fontWeight: FontWeight.bold,fontSize: 16) ,),
          ],
        ),
      ),
    );
  }
}
