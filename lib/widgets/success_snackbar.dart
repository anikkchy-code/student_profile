import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/student_data.dart';

class SuccessSnackbar {
  static void show(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${StudentData.name} marked as Present ✅',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF2C2C2C),
        behavior: SnackBarBehavior.fixed,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}