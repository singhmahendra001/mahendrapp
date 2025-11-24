
import 'package:flutter/material.dart';
class OrganizerImageResponsiveHelper {
  static bool isMobile(double width) => width < 600;
  static bool isTablet(double width) => width >= 600 && width < 1024;
  static bool isDesktop(double width) => width >= 1024;
  
  static double getOrganizerImageSize1(double width) {
    if (isMobile(width)) return 80;
    if (isTablet(width)) return 95;
    return 110;
  }
  
  static double getOrganizerImageSize2(double width) {
    if (isMobile(width)) return 80;
    if (isTablet(width)) return 95;
    return 110;
  }
  
  static double getOrganizerSpacing(double width) {
    if (isMobile(width)) return 8;
    if (isTablet(width)) return 10;
    return 12;
  }
  
  static double getOrganizerBorderWidth(double width) {
    if (isMobile(width)) return 2;
    if (isTablet(width)) return 2.5;
    return 3;
  }
  
  static EdgeInsets getOrganizerPosition(double width) {
    if (isMobile(width)) return const EdgeInsets.only(top: 8, right: 16);
    if (isTablet(width)) return const EdgeInsets.only(top: 10, right: 20);
    return const EdgeInsets.only(top: 12, right: 24);
  }
}