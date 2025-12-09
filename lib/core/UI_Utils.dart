import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:movie_app/core/resourses/app_colors.dart';

class UIUtils {

  // 1. ⚙️ دالة عرض مؤشر التحميل (Dialog)
  static void showLoading(BuildContext context, {bool isDismissible = true}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => PopScope(
        canPop: isDismissible,
        child: AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 💡 يفضل تحديد لون لتحميل أو ترك اللون الافتراضي
              Center(child: CircularProgressIndicator(color: AppColors.black)),
            ],
          ),
        ),
      ),
    );
  }

  // 2. ❌ دالة إخفاء أي تنبيه (Dialog)
  static void hideDialog(BuildContext context) {
    // التأكد من أن الـ Navigator لا يزال يعمل لتجنب الأخطاء
    if (Navigator.of(context).canPop()) {
      Navigator.pop(context);
    }
  }

  // 3. 💬 دالة عرض رسالة عامة (AlertDialog مع زر OK)
  static void showMessage(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(
          message,
          style: TextStyle(color: AppColors.black),
        ),
        // 🎯 إضافة زر إغلاق لراحة المستخدم
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK', style: TextStyle(color: AppColors.black)),
          ),
        ],
      ),
    );
  }

  // 4. 🚀 دالة عرض الـ Toast المُعمَّمة (التصحيح: تستخدم المتغير message)
  static void showToastMessage(String message, Color backgroundColor) {
    Fluttertoast.showToast(
      // 🎯 استخدام المتغير message المُمرَّر
      msg: message,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  // 5. 🟢 دالة مساعدة لرسائل النجاح
  static void showSuccessToast(String message) {
    // 💡 يُفترض أن AppColors.green مُعرَّف لديك
    showToastMessage(message, AppColors.green);
  }

  // 6. 🔴 دالة مساعدة لرسائل الأخطاء
  static void showErrorToast(String message) {
    // 💡 يُفترض أن AppColors.red مُعرَّف لديك
    showToastMessage(message, AppColors.red);
  }
}

/*
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:movie_app/core/resourses/app_colors.dart';

class UIUtils{
  static void showLoading(BuildContext context,{bool isDismissible=true}){
    showDialog(
      barrierDismissible: false,
        context: context,
        builder: (context)=>PopScope(
          canPop:isDismissible ,
          child: AlertDialog(
              content:
              Column(
                mainAxisSize:MainAxisSize.min,
                children: [
          Center(child:CircularProgressIndicator(),),
                ],
              )),
        ));
  }
  static void hideDialog(BuildContext context){
    Navigator.pop(context);
  }
  static showMessage(BuildContext context, String message){
    showDialog(context: context,
        builder:(context)=>
      AlertDialog(content:Text(message,style:TextStyle(color:AppColors.black ) ,) ,)

    );
  }
 static void showToastMessage(String message,Color backgroundColor){
   Fluttertoast.showToast(
       msg: "Account Already Created",
       gravity: ToastGravity.BOTTOM,
       backgroundColor: backgroundColor,
       textColor: Colors.white,
       fontSize: 16.0
   );
 }
}*/
