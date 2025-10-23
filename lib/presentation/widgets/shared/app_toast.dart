import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

enum ToastType { success, failure, notification }

void showAppToast({
  required BuildContext context,
  required String message,
  required ToastType type,
}) {
  final fToast = FToast();
  fToast.init(context);

  fToast.showToast(
    child: Container(
      padding: const EdgeInsets.only(left: 10, top: 2.5, bottom: 2.5),
      decoration: BoxDecoration(
        color: switch (type) {
          ToastType.success => Color(0xFF76BF4C),
          ToastType.failure => Color(0xFFF64B3C),
          ToastType.notification => Color(0xFF179ED3),
        },
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: switch (type) {
                ToastType.success => Color(0xFF055816),
                ToastType.failure => Color(0xFFC81912),
                ToastType.notification => Color(0xFF0D5B7A),
              },
            ),
            child: Icon(switch (type) {
              ToastType.success => Icons.check,
              ToastType.failure => Icons.close,
              ToastType.notification => Icons.notifications,
            }, color: Colors.white),
          ),
          Gap(10),
          Expanded(
            child: Text(
              message,
              style: context.textTheme.titleLarge?.copyWith(
                fontSize: 16,
                fontFamily: GoogleFonts.montserrat().fontFamily,
                color: Colors.white,
              ),
            ),
          ),
          Gap(10),
          IconButton(
            onPressed: fToast.removeCustomToast,
            icon: Icon(Icons.close, color: Colors.white),
          ),
        ],
      ),
    ),
    toastDuration: const Duration(seconds: 3),
    gravity: ToastGravity.TOP,
  );
}
