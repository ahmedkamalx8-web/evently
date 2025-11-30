import 'package:evently/core/utils/extinstions.dart';
import 'package:flutter/material.dart';

abstract class AppDialogUtils {
  static Future<void> showLoadingDialog(
    BuildContext context,
    String message,
  ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            title: Row(
              children: [
                CircularProgressIndicator(),
                16.spaceHorizontal,
                Text(message),
              ],
            ),
          ),
    );
  }

  static Future<void> showMessageDialog(BuildContext context,{
    String? message,// you want delete ur account
    String? title,// you want delete ur account
    String? posActionTitle,//confirm
    Function? posAction,
    String? negActionTitle,// cancel
    Function? negAction,
    bool isDismissible = true,
  }) async{
    showDialog(context: context,barrierDismissible: isDismissible, builder:  (context)=> AlertDialog(
      title: title!=null?Text(title):null,
      content: message!=null?Text(message):null,
      actions: [
        if(negActionTitle!= null)
        TextButton(
            onPressed: (){
              Navigator.pop(context);
              if(negAction!=null) {
            negAction();
          }

        },
            child: Text(negActionTitle)
        ),
        if(posActionTitle!= null)
        16.spaceHorizontal,
        TextButton(
            onPressed: (){
              Navigator.pop(context);
            if(posAction!=null) {
                posAction();
              }

            },
            child: Text(posActionTitle!)
        ),


      ],
    ) );

  }
}
