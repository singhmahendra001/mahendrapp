  // ✅ PINNED SEARCH BAR BACKGROUND
                // AnimatedPositioned(
                //   duration: const Duration(milliseconds: 300),
                //   top: isSearchBarPinned ? 0 : -pinnedBarHeight,
                //   left: 0,
                //   right: 0,
                //   height: pinnedBarHeight,
                //   child: AnimatedOpacity(
                //     duration: const Duration(milliseconds: 300),
                //     opacity: isSearchBarPinned ? 1 : 0,
                //     child: Container(
                //       decoration: BoxDecoration(
                //         color: Colors.grey[100],
                //         boxShadow: [
                //           BoxShadow(
                //             color: Colors.black.withOpacity(0.1),
                //             blurRadius: 6,
                //             offset: Offset(0, 3),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),

                // ✅ SEARCH BAR STACK
                // Positioned(
                //   top: searchTop,
                //   left: horizontalPadding,
                //   child: Row(
                //     children: [
                //       // ✅ SEARCHBAR WITH NEW HEIGHT
                //       AnimatedContainer(
                //         duration: const Duration(milliseconds: 350),
                //         curve: Curves.easeInOutCubic,
                //         width: searchBarWidth.clamp(
                //           isTablet ? w * 0.60 : w * 0.65,
                //           isTablet ? w * 0.85 : w * 0.92,
                //         ),
                //         child: Container(
                //           height: searchBarHeight,
                //           decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(
                //                 isTablet ? h * 0.025 : h * 0.03),
                //             color: searchBarBackgroundColor,
                //             boxShadow: [
                //               BoxShadow(
                //                 color: Colors.black.withOpacity(0.2),
                //                 blurRadius: 6,
                //                 offset: Offset(0, 3),
                //               ),
                //             ],
                //           ),
                //           child: Row(
                //             children: [
                //               SizedBox(width: w * 0.03),
                //               Icon(Icons.search,
                //                   color: Colors.grey, size: iconSize),
                //               SizedBox(width: w * 0.02),
                //               Expanded(
                //                 child: TextField(
                //                   controller: searchController,
                //                   style: TextStyle(fontSize: fontSize),
                //                   decoration: InputDecoration(
                //                     hintText: 'Search destinations...',
                //                     hintStyle: TextStyle(
                //                       fontSize: fontSize,
                //                       color: Colors.grey,
                //                     ),
                //                     border: InputBorder.none,
                //                   ),
                //                 ),
                //               ),
                //               IconButton(
                //                 icon: Icon(Icons.mic,
                //                     color: Colors.grey, size: iconSize),
                //                 onPressed: () {},
                //               ),
                //               SizedBox(width: w * 0.015),
                //             ],
                //           ),
                //         ),
                //       ),

                //       // ✅ ICONS OPACITY WITH SCROLL
                //       AnimatedOpacity(
                //         opacity: searchBarIconOpacity,
                //         duration: const Duration(milliseconds: 300),
                //         child: AnimatedContainer(
                //           duration: const Duration(milliseconds: 350),
                //           margin: EdgeInsets.only(left: 8 * shrinkFactor),
                //           child: Row(
                //             children: [
                //               CircleAvatar(
                //                 radius: avatarRadius,
                //                 backgroundColor: Colors.white,
                //                 child: Icon(Icons.notification_add,
                //                     size: iconSize - 1),
                //               ),
                //               SizedBox(width: w * 0.015),
                //               CircleAvatar(
                //                 radius: avatarRadius,
                //                 backgroundColor: Colors.white,
                //                 child: Icon(Icons.person,
                //                     size: iconSize - 1),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),






                // Widget _buildSearchSection() {
//   return Container(
//     color: Colors.white,
//     height: 50, // ✅ FIXED HEIGHT → removes infinite height error
//     child: LayoutBuilder(
//       builder: (context, constraints) {
        
//         final h = constraints.maxHeight;
//         final w = constraints.maxWidth;

//         double searchTop = h < 850
//             ? (1 - offset).clamp(0, 1)     //-- change search bar to increase value 1
//             : (h * 0.22 - offset).clamp(0, h * 0.22);
//         // double searchTop = 0;

//         double headerIconOpacity = 1.0 - (offset / 50).clamp(0.0, 1.0);
//         double searchBarIconOpacity = (offset / 50).clamp(0.0, 1.0);

//         final bool isTablet = w > 600;
//         final bool isSmallPhone = h < 700;

//         final double searchBarHeight = isTablet
//             ? (h * 0.45)
//             : (h * 0.32);

//         final double pinnedBarHeight = isTablet ? h * 0.40 : h * 0.36;

//         double iconSpace = isTablet ? 100 : 80;
//         double shrinkFactor = ((offset - 30) / 50).clamp(0.0, 1.0);

//         double searchBarWidth = w -
//             (16 * 2) -
//             (iconSpace * shrinkFactor);

//         return Stack(
//           clipBehavior: Clip.none,
//           children: [
//             // pinned background
//             AnimatedPositioned(
//               duration: const Duration(milliseconds: 300),
//               top: offset >= 160 ? 0 : -pinnedBarHeight,
//               left: 0,
//               right: 0,
//               height: pinnedBarHeight,
//               child: AnimatedOpacity(
//                 duration: const Duration(milliseconds: 300),
//                 opacity: offset >= 160 ? 1 : 0,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         blurRadius: 6,
//                         offset: Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // main searchbar
//             Positioned(
//               top: searchTop,
//               left: 16,
//               child: Row(
//                 children: [
//                   AnimatedContainer(
//                     duration: const Duration(milliseconds: 350),
//                     width: searchBarWidth.clamp(
//                       isTablet ? w * 0.60 : w * 0.65,
//                       isTablet ? w * 0.85 : w * 0.92,
//                     ),
//                     child: Container(
//                       height: 45,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(30),
//                         color: Colors.white,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 6,
//                             offset: Offset(0, 3),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         children: [
//                           const SizedBox(width: 12),
//                           const Icon(Icons.search, color: Colors.grey),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: TextField(
//                               controller: searchController,
//                               decoration: const InputDecoration(
//                                 hintText: 'Search destinations...',
//                                 border: InputBorder.none,
//                               ),
//                             ),
//                           ),
//                           IconButton(
//                             icon: const Icon(Icons.mic, color: Colors.grey),
//                             onPressed: () {},
//                           ),
//                           const SizedBox(width: 12),
//                         ],
//                       ),
//                     ),
//                   ),

//                   AnimatedOpacity(
//                     opacity: searchBarIconOpacity,
//                     duration: const Duration(milliseconds: 300),
//                     child: Row(
//                       children: const [
//                         SizedBox(width: 10),
//                         CircleAvatar(
//                           radius: 17,
//                           child: Icon(Icons.notifications),
//                         ),
//                         SizedBox(width: 10),
//                         CircleAvatar(
//                           radius: 17,
//                           child: Icon(Icons.person),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         );
//       },
//     ),
//   );
// }