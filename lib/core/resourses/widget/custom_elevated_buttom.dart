import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/resourses/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPress;
  final Color backgroundColor;
  final Color textColor;
  final TextStyle? textStyle; // 💡 تم تعريف الخاصية هنا بشكل صحيح

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPress,
    this.backgroundColor = AppColors.yellow,
    this.textColor = Colors.black,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          // 💡 يتم استخدام النمط الممرر، أو النمط الافتراضي إذا لم يتم تمرير شيء
          style: textStyle ?? TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }
}