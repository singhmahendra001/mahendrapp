// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:mahendrapp/repositry/communitypage.dart';
// import 'package:mahendrapp/repositry/events.dart';
// import 'package:mahendrapp/repositry/library.dart';
// import 'package:mahendrapp/repositry/myhome.dart';
// import 'package:mahendrapp/repositry/settingspage.dart';

// class Curvedbottom extends StatefulWidget {
//   const Curvedbottom({super.key});

//   @override
//   _CurvedbottomState createState() => _CurvedbottomState();
// }

// class _CurvedbottomState extends State<Curvedbottom> {
//   @override
//   void initState() {
//     super.initState();
//     // 🔹 Set system nav bar color to white
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         systemNavigationBarColor:
//             Colors.transparent, // Android bottom nav buttons
//         systemNavigationBarIconBrightness: Brightness.dark, // icons dark
//         statusBarColor: Colors.grey, // optional
//         statusBarIconBrightness: Brightness.dark,
//       ),
//     );
//   }

//   int _page = 2;
//   final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

//   Widget _getCurrentPage() {
//     switch (_page) {
//       case 0:
//         return const Events();
//       case 1:
//         return const Library();
//       case 2:
//         return const Myhome();
//       case 3:
//         return const CommunityPage();
//       case 4:
//         return const Settingspage();
//       default:
//         return const Myhome();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // 🔹 Responsive values
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double bottomInset = MediaQuery.of(
//       context,
//     ).viewPadding.bottom; // system nav height

//     // 🔹 Adjust icon size based on screen width
//     double iconSize = screenWidth < 360
//         ? 22
//         : screenWidth < 480
//         ? 26
//         : 30;

//     // 🔹 Dynamic bar height (include bottom inset, but max 70)
//     double navBarHeight = (screenHeight * 0.08 + bottomInset).clamp(60, 75);

//     return Scaffold(
//       extendBody: true, // allow curved bar to go behind system area
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.only(
//           bottom: 20,
//         ), // 👈 Shift 20px up from bottom
//         // padding: const EdgeInsets.all(8.0),
//         child: SizedBox(
//           height: navBarHeight,
//           child: CurvedNavigationBar(
//             key: _bottomNavigationKey,
//             index: _page,
//             height: navBarHeight,
//             items: <Widget>[
//               Icon(Icons.event, size: iconSize),
//               Icon(Icons.library_add, size: iconSize),
//               Icon(Icons.home, size: iconSize),
//               Icon(Icons.people, size: iconSize),
//               Icon(Icons.settings, size: iconSize),
//             ],
//             color: Colors.grey.shade200, // main nav bar color
//             buttonBackgroundColor: Colors.white,
//             backgroundColor: Colors.transparent, // must be transparent
//             animationCurve: Curves.easeInOutCubic,
//             animationDuration: const Duration(milliseconds: 500),
//             onTap: (index) {
//               setState(() {
//                 _page = index;
//               });
//             },
//             letIndexChange: (index) => true,
//           ),
//         ),
//       ),
//       body: _getCurrentPage(),
//     );
//   }
// }


// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:mahendrapp/repositry/communitypage.dart';
// import 'package:mahendrapp/repositry/events.dart';
// import 'package:mahendrapp/repositry/library.dart';
// import 'package:mahendrapp/repositry/myhome.dart';
// import 'package:mahendrapp/repositry/settingspage.dart';

// class Curvedbottom extends StatefulWidget {
//   const Curvedbottom({super.key});

//   @override
//   _CurvedbottomState createState() => _CurvedbottomState();
// }

// class _CurvedbottomState extends State<Curvedbottom> {
//   @override
//   void initState() {
//     super.initState();
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         systemNavigationBarColor: Colors.transparent,
//         systemNavigationBarIconBrightness: Brightness.dark,
//         statusBarColor: Colors.grey,
//         statusBarIconBrightness: Brightness.dark,
//       ),
//     );
//   }

//   int _page = 2;
//   final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

//   Widget _getCurrentPage() {
//     switch (_page) {
//       case 0: return const Events();
//       case 1: return const Library();
//       case 2: return const Myhome();
//       case 3: return const CommunityPage();
//       case 4: return const Settingspage();
//       default: return const Myhome();
//     }
//   }

//   // Helper method to determine device type
//   String _getDeviceType(MediaQueryData mediaQuery) {
//     final double shortestSide = mediaQuery.size.shortestSide;
    
//     if (shortestSide < 600) {
//       return 'phone';
//     } else if (shortestSide < 900) {
//       return 'smallTablet';
//     } else if (shortestSide < 1200) {
//       return 'largeTablet';
//     } else {
//       return 'desktop';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final MediaQueryData mediaQuery = MediaQuery.of(context);
//     final double screenWidth = mediaQuery.size.width;
//     final double screenHeight = mediaQuery.size.height;
//     final double pixelRatio = mediaQuery.devicePixelRatio;
//     final double bottomInset = mediaQuery.viewPadding.bottom;
//     final bool isPortrait = mediaQuery.orientation == Orientation.portrait;
//     final String deviceType = _getDeviceType(mediaQuery);

//     // 🔹 DEBUG: Print device information
//     if (kDebugMode) {
//       print('Device: $deviceType, Screen: ${screenWidth}x$screenHeight, '
//           'PixelRatio: $pixelRatio, BottomInset: $bottomInset, Portrait: $isPortrait');
//     }

//     // 🔹 ADAPTIVE NAVBAR HEIGHT
//     double getNavBarHeight() {
//       switch (deviceType) {
//         case 'phone':
//           return isPortrait ? 60.0 : 50.0;
//         case 'smallTablet': // 7-8 inch tablets
//           return isPortrait ? 68.0 : 58.0;
//         case 'largeTablet': // 10+ inch tablets
//           return isPortrait ? 72.0 : 62.0;
//         default:
//           return 65.0;
//       }
//     }

//     // 🔹 ADAPTIVE ICON SIZE
//     double getIconSize() {
//       switch (deviceType) {
//         case 'phone':
//           return isPortrait ? 24.0 : 20.0;
//         case 'smallTablet':
//           return isPortrait ? 28.0 : 24.0;
//         case 'largeTablet':
//           return isPortrait ? 32.0 : 28.0;
//         default:
//           return 26.0;
//       }
//     }

//     // 🔹 FIXED BOTTOM PADDING - NO NEGATIVE VALUES
//     double getBottomPadding() {
//       // ✅ TABLET ME ZERO PADDING - No gap
//       if (deviceType == 'smallTablet' || deviceType == 'largeTablet') {
//         return 0.0; // ✅ Zero margin for perfect fit
//       }
      
//       // ✅ PHONE LANDSCAPE - Minimal padding
//       if (!isPortrait) {
//         return 2.0;
//       }

//       // ✅ PHONE PORTRAIT - Adaptive padding
//       double basePadding;
//       if (screenHeight < 640) {
//         basePadding = 6.0;
//       } else if (screenHeight < 720) {
//         basePadding = 8.0;
//       } else if (screenHeight < 800) {
//         basePadding = 10.0;
//       } else if (screenHeight < 900) {
//         basePadding = 12.0;
//       } else {
//         basePadding = 14.0;
//       }
      
//       // Bottom inset consideration for phones with notch
//       return basePadding + (bottomInset * 0.05);
//     }

//     // 🔹 ADAPTIVE NAVBAR EXTRA HEIGHT FOR TABLETS (Gap fix alternative)
//     double getExtraHeightForTablets() {
//       if (deviceType == 'smallTablet' || deviceType == 'largeTablet') {
//         return 5.0; // ✅ Extra height to cover the gap
//       }
//       return 0.0;
//     }

//     // 🔹 ADAPTIVE NAVBAR COLOR
//     Color getNavBarColor() {
//       return mediaQuery.platformBrightness == Brightness.dark
//           ? Colors.grey.shade200
//           : Colors.grey.shade200;
//     }

//     // 🔹 ADAPTIVE BUTTON BACKGROUND COLOR
//     Color getButtonBackgroundColor() {
//       return mediaQuery.platformBrightness == Brightness.dark
//           ? Colors.grey.shade200
//           : Colors.white;
//     }

//     final double navBarHeight = getNavBarHeight();
//     final double iconSize = getIconSize();
//     final double bottomPadding = getBottomPadding();
//     final double extraHeight = getExtraHeightForTablets();
//     final Color navBarColor = getNavBarColor();
//     final Color buttonBgColor = getButtonBackgroundColor();

//     return Scaffold(
//       extendBody: true,
//       body: _getCurrentPage(),
//       bottomNavigationBar: Container(
//         margin: EdgeInsets.only(bottom: bottomPadding),
//         child: SizedBox(
//           height: navBarHeight + extraHeight, // ✅ Extra height for tablets
//           child: CurvedNavigationBar(
//             key: _bottomNavigationKey,
//             index: _page,
//             height: navBarHeight + extraHeight, // ✅ Same extra height here
//             items: [
//               Icon(Icons.event, size: iconSize),
//               Icon(Icons.library_add, size: iconSize),
//               Icon(Icons.home, size: iconSize),
//               Icon(Icons.people, size: iconSize),
//               Icon(Icons.settings, size: iconSize),
//             ],
//             color: navBarColor,
//             buttonBackgroundColor: buttonBgColor,
//             backgroundColor: Colors.transparent,
//             animationCurve: Curves.easeInOutCubic,
//             animationDuration: const Duration(milliseconds: 500),
//             onTap: (index) => setState(() => _page = index),
//             letIndexChange: (index) => true,
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mahendrapp/repository/community.dart';
import 'package:mahendrapp/repository/buildpagedashboard.dart';
import 'package:mahendrapp/repository/library.dart';
import 'package:mahendrapp/repository/myhome.dart';
import 'package:mahendrapp/repository/settingspage.dart';

class Curvedbottom extends StatefulWidget {
  const Curvedbottom({super.key});

  @override
  _CurvedbottomState createState() => _CurvedbottomState();
}

class _CurvedbottomState extends State<Curvedbottom> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        statusBarColor: Colors.grey,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  int _page = 2;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  Widget _getCurrentPage() {
    switch (_page) {
      case 0: return const BuildPageDashBoard();
      case 1: return const LibraryScreen();
      case 2: return const Myhome();
      case 3: return const Community();
      case 4: return const Settingspage();
      default: return const Myhome();
    }
  }

  // Helper method to determine device type
  String _getDeviceType(MediaQueryData mediaQuery) {
    final double shortestSide = mediaQuery.size.shortestSide;
    
    if (shortestSide < 600) {
      return 'phone';
    } else if (shortestSide < 900) {
      return 'smallTablet';
    } else if (shortestSide < 1200) {
      return 'largeTablet';
    } else {
      return 'desktop';
    }
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final double screenWidth = mediaQuery.size.width;
    final double screenHeight = mediaQuery.size.height;
    final double pixelRatio = mediaQuery.devicePixelRatio;
    final double bottomInset = mediaQuery.viewPadding.bottom;
    final bool isPortrait = mediaQuery.orientation == Orientation.portrait;
    final String deviceType = _getDeviceType(mediaQuery);

    // 🔹 DEBUG: Print device information
    if (kDebugMode) {
      print('Device: $deviceType, Screen: ${screenWidth}x$screenHeight, '
          'PixelRatio: $pixelRatio, BottomInset: $bottomInset, Portrait: $isPortrait');
    }

    // 🔹 ADAPTIVE NAVBAR HEIGHT (WITHIN 75 LIMIT)
    double getNavBarHeight() {
      switch (deviceType) {
        case 'phone':
          return isPortrait ? 60.0 : 50.0;
        case 'smallTablet': // 7-8 inch tablets
          return isPortrait ? 65.0 : 55.0; // Reduced from 68/58
        case 'largeTablet': // 10+ inch tablets
          return isPortrait ? 70.0 : 60.0; // Reduced from 72/62
        default:
          return 65.0;
      }
    }

    // 🔹 ADAPTIVE ICON SIZE
    double getIconSize() {
      switch (deviceType) {
        case 'phone':
          return isPortrait ? 24.0 : 20.0;
        case 'smallTablet':
          return isPortrait ? 28.0 : 24.0;
        case 'largeTablet':
          return isPortrait ? 30.0 : 26.0; // Slightly reduced
        default:
          return 26.0;
      }
    }

    // 🔹 FIXED BOTTOM PADDING - NO NEGATIVE VALUES
    double getBottomPadding() {
      // ✅ TABLET ME ZERO PADDING - No gap
      if (deviceType == 'smallTablet' || deviceType == 'largeTablet') {
        return 0.0;
      }
      
      // ✅ PHONE LANDSCAPE - Minimal padding
      if (!isPortrait) {
        return 2.0;
      }

      // ✅ PHONE PORTRAIT - Adaptive padding
      if (screenHeight < 640) {
        return 6.0;
      } else if (screenHeight < 720) return 8.0;
      else if (screenHeight < 800) return 10.0;
      else if (screenHeight < 900) return 24.0;
      else if (screenHeight < 1000) return 16.0;
      // else if (screenHeight < 1200) return 18.0;
      else return 14.0;
    }

    // 🔹 SAFE HEIGHT CALCULATION (MUST BE <= 75)
    double getSafeNavBarHeight() {
      double baseHeight = getNavBarHeight();
      
      // ✅ STRICTLY ENSURE HEIGHT DOESN'T EXCEED 75
      if (baseHeight > 75.0) {
        if (kDebugMode) {
          print('WARNING: Navbar height $baseHeight exceeds 75, clamping to 75');
        }
        return 75.0;
      }
      
      return baseHeight;
    }

    // 🔹 ADAPTIVE NAVBAR COLOR
    Color getNavBarColor() {
      return mediaQuery.platformBrightness == Brightness.dark
          ? Colors.grey.shade800
          : Colors.grey.shade200;
    }

    // 🔹 ADAPTIVE BUTTON BACKGROUND COLOR
    Color getButtonBackgroundColor() {
      return mediaQuery.platformBrightness == Brightness.dark
          ? Colors.grey.shade700
          : Colors.white;
    }

    final double safeNavBarHeight = getSafeNavBarHeight();
    final double iconSize = getIconSize();
    final double bottomPadding = getBottomPadding();
    final Color navBarColor = getNavBarColor();
    final Color buttonBgColor = getButtonBackgroundColor();

    // 🔹 FINAL VALIDATION
    if (kDebugMode) {
      print('Final NavBar Height: $safeNavBarHeight (Must be <= 75)');
    }

    return Scaffold(
      extendBody: true,
      body: _getCurrentPage(),
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(bottom: bottomPadding), 
        child: SizedBox(
          height: safeNavBarHeight,
          child: CurvedNavigationBar(
            key: _bottomNavigationKey,
            index: _page,
            height: safeNavBarHeight,
            items: [
              Icon(Icons.event, size: iconSize),
              Icon(Icons.library_add, size: iconSize),
              Icon(Icons.home, size: iconSize),
              Icon(Icons.people, size: iconSize),
              Icon(Icons.settings, size: iconSize),
            ],
            color: navBarColor,
            buttonBackgroundColor: buttonBgColor,
            backgroundColor: Colors.transparent,
            animationCurve: Curves.easeInOutCubic,
            animationDuration: const Duration(milliseconds: 500),
            onTap: (index) => setState(() => _page = index),
            letIndexChange: (index) => true,
          ),
        ),
      ),
    );
  }
}