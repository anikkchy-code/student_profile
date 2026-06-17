import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/student_data.dart';
import 'details_dialog.dart';
import 'success_snackbar.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310.w,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Badge(
            label: Text(
              'New',
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            backgroundColor: const Color(0xFFFF5252),
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
            largeSize: 18.sp,
            offset: const Offset(6, -2),
            child: CircleAvatar(
              radius: 42.r,
              backgroundColor: const Color(0xFFD9E2EC),
              child: Icon(
                Icons.person,
                size: 48.sp,
                color: const Color(0xFF3F51B5),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            StudentData.name,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'ID: ${StudentData.id}',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            StudentData.department,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF94A3B8),
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 24.h),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const DetailsDialog(),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3F51B5),
              minimumSize: Size(double.infinity, 46.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info_outline, size: 16.sp, color: Colors.white),
                SizedBox(width: 8.w),
                Text(
                  'View Details',
                  style: TextStyle(
                    fontSize: 14.sp, 
                    fontWeight: FontWeight.w600, 
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          OutlinedButton(
            onPressed: () {
              SuccessSnackbar.show(context);
            },
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 46.h),
              side: const BorderSide(color: Color(0xFF4CAF50), width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              backgroundColor: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_outline, 
                  size: 16.sp, 
                  color: const Color(0xFF4CAF50),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Mark Present',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4CAF50),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}