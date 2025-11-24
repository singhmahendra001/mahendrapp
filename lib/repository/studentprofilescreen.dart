import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/providers/providers.dart';
import 'package:mahendrapp/providers/student_profile_provider.dart';
import 'package:mahendrapp/repository/CommunityProfileScreen.dart';
import 'package:qr_flutter/qr_flutter.dart';





// Main Profile Screen
class Studentprofilescreen extends ConsumerStatefulWidget {
  const Studentprofilescreen({super.key});

  @override
  ConsumerState<Studentprofilescreen> createState() =>
      _StudentprofilescreenState();
}

class _StudentprofilescreenState extends ConsumerState<Studentprofilescreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   // Initialize view model with ref
  //   ref.read(studentViewModelProvider).setRef(ref);
  // }

  // final controller = ScreenshotPlusController();

// Future<void> captureAndSave(BuildContext context) async {
//   try {
//     // ✅ Capture the widget as PNG (screenshot_plus syntax)
//     final Uint8List? image = await controller.capture();

//     if (image == null) return;

//     // ✅ Save file
//     final directory = await getApplicationDocumentsDirectory();
//     final filePath = "${directory.path}/my_id_card.png";

//     final file = File(filePath);
//     await file.writeAsBytes(image);

//     // ✅ Show snackbar
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("✅ ID Card saved as PNG")),
//     );
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("❌ Failed: $e")),
//     );
//   }
// }

final qrData = {
  "id": "USR-XXXX77",
  "name": "Ritika Borkan",
  "skills":"Flutter , Dart , UI/UX, Firebase, API Integration , GetX , Riverpod",
  "jobRole": "Flutter Developer",
   "experience":" 2 years",
  "address": "Indira Nagar Sector-25 ,Lucknow",
  "institute": "Shikshart Tech Institute",
   "Projects":"Shikhart App , ChayanKaro App"
};


  
  


  @override
  Widget build(BuildContext context) {
    final studentProfile = ref.watch(studentProfileProvider);
  final profile = ref.watch(studentProfileProvider);
final allCommunities = ref.watch(communityListProvider);

// ✅ Filter: only communities selected by the user
final userCommunities = allCommunities
    .where((c) => profile.communityIds.contains(c.id))
    .toList();

    return Scaffold(
      appBar: AppBar(
        // title: const Text('Profile'),
        // backgroundColor: Colors.blue,
        // foregroundColor: Colors.white,
        toolbarHeight: 0,
      ),
      body: Column(
        children: [
          // Header section (fixed)
          // Container(
          //   padding: const EdgeInsets.all(16),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.grey.withOpacity(0.3),
          //         blurRadius: 2,
          //         offset: const Offset(0, 2),
          //       ),
          //     ],
          //   ),
          //   child: _buildProfileHeader(),
          // ),
          // Scrollable content (starts after Resume/Share buttons)
          Expanded(
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 16,
                        bottom: 0,
                        left: 0,
                        right: 0,
                      ),
                      child: _buildProfileHeader(),
                    ),
                    // _buildFollowStats(),
                    _buildFollowStats( studentProfile),
                    // _buildHorizontalIdCard(),
                    _buildAbout( ref,studentProfile),
                    // _buildShareSectionCompact(ref),
                    _buildSkillsSection(studentProfile),
                     _buildShareSectionResponsive(ref),
                    _buildStudentIdCard(),
                    _buildSubscriptionCard(),
                    _buildMenuList(),
                    _buildPerformanceSection(),
                    _buildExperiencePoint(),
                    // _buildAchievementsSection(),
                    buildUserCommunities(userCommunities),

                    _buildAnimatedAchievementsSection(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // Floating action button for notifications
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     // Simulate adding XP
      //     // ref.read(studentViewModelProvider).addExperiencePoints(2);
      //     // _showNotification(context, '+2 XP');
      //   },
      //   child: Text("Edit"),
      // ),
      floatingActionButton: RawMaterialButton(
        onPressed: () {
          // Your action here
        },
        fillColor: Colors.purple.shade300,
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        constraints: const BoxConstraints(
          minWidth: 100, // Increased width
          minHeight: 40, // Reduced height
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.edit, color: Colors.white),
            SizedBox(width: 8),
            Text(
              "Edit",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showNotification(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Notification: $message'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Profile Header Widget
  Widget _buildProfileHeader() {
    final userProfile = ref.watch(studentProfileProvider);
    final viewModel = ref.watch(studentViewModelProvider);

    return Column(
      children: [
        //----xxxx-- update profile--
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CircleAvatar(
              radius: 65,
              backgroundColor: Colors.grey[300],
              child: userProfile.profileImagePath != null
                  ? ClipOval(
                      child: Image.file(
                        File(userProfile.profileImagePath!),
                        width: 180,
                        height: 180,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.grey,
                          );
                        },
                      ),
                    )
                  : const Icon(Icons.person, size: 60, color: Colors.grey),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                // onTap: () => showImageSourceBottomSheet(ref),
                onTap: () => viewModel.showImageSourceBottomSheet(ref),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.green,
                    size: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          userProfile.name,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          userProfile.jobRole,
          style: GoogleFonts.aBeeZee(
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on, size: 14, color: Colors.green),
            Text(
                                 userProfile.location,
              style: GoogleFonts.aBeeZee(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Colors.grey.shade700
              ),
            ),
          ],
        ),
        // const SizedBox(height: 16),
      ],
    );
  }

  //------xxxx------ID card -----xxx ----------Section----
  // Widget _builStudentIdCards() {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: Text("ID Card"),
  //       actions: [
  //         IconButton(
  //           icon: Icon(Icons.download),
  //           onPressed: (){}
  //           // captureAndSave,
  //         )
  //       ],
  //     ),

  //     body: Center(
  //       // child:
  //       //  Screenshot(
  //         // controller: screenshotController,
  //         child: _buildHorizontalIdCard(),
  //       // ),
  //     ),
  //   );
  // }

  // ✅ Wallet-Style Horizontal ID Card
  String buildFormattedText(Map<String, dynamic> data) {
  return '''
ID: ${data["id"]}
Name: ${data["name"]}
Job Role: ${data["jobRole"]}
Experience: ${data["experience"]}
Skills: ${data["skills"]}
Address: ${data["address"]}
Institute: ${data["institute"]}
Projects: ${data["Projects"]}
''';
}

  Widget _buildStudentIdCard() {
    // final qrString = jsonEncode(qrData);

      final qrString = buildFormattedText(qrData);
       return Padding(
      padding: const EdgeInsets.only(left: 16,right: 16),
      child: Container(
        width: double.infinity,
        height: 200,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff2C5364), Color(0xff0F2027)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 12,
              offset: Offset(0, 6),
            )
          ],
        ),
      
        child: Row(
          children: [
            // ✅ Left Side - Profile
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // College / Company Name
                Text(
                  "SHIKSHART TECH INSTITUTE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
      
                SizedBox(height: 6),
      
                CircleAvatar(
                  radius: 32,
                  backgroundImage: AssetImage("assets/images/emily.png"),
                ),
      
                SizedBox(height: 10),
                
      
                Text(
                  "Ritika Borkan",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w600),
                ),
      
                Text(
                  "Flutter Developer",
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w400),
                ),
                
                Text(
                  "USR-XXXX77",
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
      
            Spacer(),
      
            // ✅ Right Side - QR + Details
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SizedBox(height: 17,),
                
                QrImageView(
                   data: qrString,  
                  // data :userData,
                   size: 100,
                   backgroundColor: Colors.white,
                  ),
      
              
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget buildScannedData(Map<String, dynamic> userData) {
  return Card(
    margin: EdgeInsets.all(16),
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("User Details", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),

          buildRow("ID", userData["id"]),
          buildRow("Name", userData["name"]),
          buildRow("Skills", userData["skills"]),
          buildRow("Experience", userData["experience"]),
          buildRow("Job Role", userData["jobRole"]),
          buildRow("Address", userData["address"]),
          buildRow("Institute", userData["institute"]),
          buildRow("Projects", userData["Projects"]),
        ],
      ),
    ),
  );
}

Widget buildRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        Text("$title: ",
            style: TextStyle(fontWeight: FontWeight.bold)),
        Expanded(child: Text(value)),
      ],
    ),
  );
}



  //-- follow section---
  Widget _buildFollowStats(studentProfileModel userProfile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildStatItem(
          context: context,
          count: userProfile.followers,
          label: " Followers",
        ),
        SizedBox(width: _responsiveSpacing(context, 24)),
        _buildStatItem(
          context: context,
          count: userProfile.following,
          label: " Following",
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required BuildContext context,
    required int count,
    required String label,
  }) {
    return Row(
      children: [
        Text(
          count.toString(),
          style: GoogleFonts.aBeeZee(
            fontSize: _responsiveTextSize(context, 24),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.aBeeZee(
            fontSize: _responsiveTextSize(context, 20),
            color: Colors.grey[800],
          ),
        ),
      ],
    );
  }

Widget _buildActionButton({
  required VoidCallback onTap,
  required IconData icon,
  required bool isFollow,
  required double btnPadding,
  required double iconSize,
  required double borderRadius,
  required bool showText,
  String text = '',
}) {
  return ElevatedButton(
    onPressed: onTap,
    style: ElevatedButton.styleFrom(
      backgroundColor: isFollow ? Colors.green : Colors.white,
      side: isFollow ? BorderSide.none : const BorderSide(color: Colors.white, width: 1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      padding: EdgeInsets.symmetric(vertical: btnPadding),
      elevation: 0,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showText)
          Text(
            text,
            style: GoogleFonts.aBeeZee(
              fontSize: iconSize * 0.8,
              fontWeight: FontWeight.w500,
              color: isFollow ? Colors.white : Colors.green,
            ),
          ),
        if (showText) const SizedBox(width: 6),

        Icon(
          icon,
          size: iconSize,
          color: isFollow ? Colors.white : Colors.green,
        ),
      ],
    ),
  );
}
Widget _buildCircleShareButton({
  required IconData icon,
  required double iconSize,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Center(
        child: Icon(
          icon,
          size: iconSize,
          color: Colors.green,
        ),
      ),
    ),
  );
}



Widget _buildShareSectionResponsive(WidgetRef ref) {
  final viewModel = ref.read(studentViewModelProvider);
  final width = MediaQuery.of(context).size.width;

  // 🔥 Responsive values
  final bool compact = width < 360;
  final double padding = compact ? 3 : 5;
  final double iconSize = compact ? 20 : 24;
  final double radius = compact ? 36 : 48;

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
    // color: Colors.grey.shade100,
    child: Row(
      children: [

        // ✅ 1. Message (Expanded)
        Expanded(
          child: Container(
            margin: EdgeInsets.only(right: compact ? 6 : 8),
            child: _buildActionButton(
              onTap: () => _showMessageDialog(context),
              icon: Icons.message,
              isFollow: false,
              btnPadding: padding,
              iconSize: iconSize,
              borderRadius: radius,
              showText: !compact,
              text: "Message",
            ),
          ),
        ),

        // ✅ 2. Follow (Expanded)
        Expanded(
          child: Container(
            margin: EdgeInsets.only(left: compact ? 6 : 8),
            child: _buildActionButton(
              onTap: () => viewModel.toggleFollow(ref),
              icon: Icons.add,
              isFollow: true,
              btnPadding: padding,
              iconSize: iconSize,
              borderRadius: radius,
              showText: !compact,
              text: "Follow",
            ),
          ),
        ),

        // ✅ 3. Share (Circle Button)
        Container(
          width: compact ? 40 : 48,
          height: compact ? 40 : 48,
          margin: EdgeInsets.only(left: compact ? 6 : 10),
          child: _buildCircleShareButton(
            icon: Icons.share,
            iconSize: iconSize,
            onTap: () {},
          ),
        ),
      ],
    ),
  );
}

void _showMessageDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Send Message'),
        content: const Text('Message functionality would be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}
//--XXXX ---------START About section code  here-----------xxxxxxxxxx


// Riverpod state for about section expansion
// final aboutExpandedProvider = StateProvider<bool>((ref) => false);
// final aboutExpandedProvider = StateProvider<bool>((ref) => false);

Widget _buildAbout(WidgetRef ref, studentProfileModel profile) {
  final isExpanded = ref.watch(aboutExpandedProvider);
  
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // About Text with expand/collapse
        _buildAboutText(ref, profile.aboutText, isExpanded),
        
        const SizedBox(height: 16),
        
        // Social Media Links
        // _buildSocialMediaLinks(profile),
        buildSocialMediaRow( ref),
      ],
    ),
  );
}

// Widget _buildAboutText(WidgetRef ref, String aboutText, bool isExpanded) {
//   // For responsive design - show 2.5 lines initially
//   const initialMaxLines = 2; // This will show approximately 2.5 lines
  
//   return LayoutBuilder(
//     builder: (context, constraints) {
//       return Padding(
//         padding: const EdgeInsets.only(left: 10,right: 10),
//         child: Column(
        
//           children: [
//             Text(
//               // aboutText,
//               '" $aboutText "  ',
//               style: GoogleFonts.aBeeZee(
//                 fontSize: 16,
//                 color: Colors.black87,
//                 height: 1.4,
//               ),
//               maxLines: isExpanded ? null : initialMaxLines,
//               overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
//             ),
            
//             if (_needsExpansion(aboutText, constraints.maxWidth))
//               GestureDetector(
//                 onTap: () => ref.read(aboutExpandedProvider.notifier).state = !isExpanded,
//                 child: Container(
//                   padding: const EdgeInsets.only(top: 6.0),
//                   child: Text(
//                     isExpanded ? 'see less' : 'see more',
//                     style: TextStyle(
//                       color: Colors.blue.shade600,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       );
//     },
//   );
// }
Widget _buildAboutText(WidgetRef ref, String aboutText, bool isExpanded) {
  return Padding(
    padding: const EdgeInsets.only(left: 10, right: 10),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final textStyle = GoogleFonts.aBeeZee(
          fontSize: 16,
          color: Colors.grey.shade600,
          height: 1.6,
          fontWeight:FontWeight.w100
        );

        if (isExpanded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '" $aboutText "',
                style: textStyle,
              ),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: () => ref.read(aboutExpandedProvider.notifier).state = false,
                child: Text(
                  'see less',
                  style: GoogleFonts.aBeeZee(
                    color: Colors.red,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ), 
              ),
            ],
          );
        }

        // Create a text painter to measure text
        final textPainter = TextPainter(
          text: TextSpan(text: '" $aboutText "', style: textStyle),
          maxLines: 2, // We only want 2 full lines + partial 3rd line
          textDirection: TextDirection.ltr,
        );

        textPainter.layout(maxWidth: constraints.maxWidth);

        // Check if text exceeds 2 lines
        if (!textPainter.didExceedMaxLines) {
          return Text(
            '" $aboutText "',
            style: textStyle,
          );
        }

        // Find the position where we should cut the text for 2.5 lines
        final maxLines = 2;
        final endIndex = textPainter.getPositionForOffset(Offset(
          constraints.maxWidth,
          textPainter.preferredLineHeight * (maxLines + 0.5), // 2.5 lines
        )).offset;

        String displayedText = aboutText;
        String hiddenText = '';

        if (endIndex < aboutText.length) {
          displayedText = aboutText.substring(0, endIndex - 10); // Adjust for "see more"
          hiddenText = aboutText.substring(endIndex - 10);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '" $displayedText',
                    style: textStyle,
                  ),
                  TextSpan(
                    text: hiddenText.isNotEmpty ? '... ' : '',
                    style: textStyle,
                  ),
                  if (hiddenText.isNotEmpty)
                    TextSpan(
                      text: 'see more',
                      style: GoogleFonts.aBeeZee(
                        color: Colors.green,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          ref.read(aboutExpandedProvider.notifier).state = true;
                        },
                    ),
                  if (hiddenText.isEmpty)
                    TextSpan(
                      text: '"',
                      style: textStyle,
                    ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );
}




Widget buildSocialMediaRow(WidgetRef ref) {
  final profile = ref.watch(studentProfileProvider);

  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      if (profile.linkedIn != null)
        _socialIcon(
          icon: FontAwesomeIcons.linkedin,
          iconcolor: Colors.blue,
          onTap: () => openSocialLink(profile.linkedIn),
          
        ),
      if (profile.github != null)
        _socialIcon(
          icon: FontAwesomeIcons.github,
          iconcolor: Colors.black,
          onTap: () => openSocialLink(profile.github),
        ),
      if (profile.twitter != null)
        _socialIcon(
          icon: FontAwesomeIcons.twitter,
          iconcolor: Colors.blue,
          onTap: () => openSocialLink(profile.twitter),
      
        ),
      if (profile.instagram != null)
        _socialIcon(
          icon: FontAwesomeIcons.instagram,
          iconcolor: Colors.red,
          onTap: () => openSocialLink(profile.instagram),
        ),
    ],
  );
}

Widget _socialIcon({required IconData icon,Color ? iconcolor, required VoidCallback onTap}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(50),
    child: Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // color: Colors.grey.shade100,
      ),
      child: Icon(icon,color: iconcolor, size: 22),
    ),
  );
}


// Improved helper function for responsive text expansion check
bool _needsExpansion(String text, double maxWidth) {
  if (text.isEmpty) return false;
  
  final textPainter = TextPainter(
    text: TextSpan(
      text: text,
      style: const TextStyle(
        fontSize: 16,
        height: 1.4,
        fontFamily: 'ABeeZee', // Match your GoogleFonts
      ),
    ),
    maxLines: 3, // Check for 3 lines (will show as ~2.5 lines visually)
    textDirection: TextDirection.ltr,
  );
  
  textPainter.layout(maxWidth: maxWidth - 32); // Account for padding
  return textPainter.didExceedMaxLines;
}

//--XXXX ---------END About section code  here-----------xxxxxxxxxx


// Alternative compact version for smaller screens

        
        // Follow Button
  


  //--- skill section--
  Widget _buildSkillsSection(studentProfileModel studentProfile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   "Skills & Interests",
        //   style: TextStyle(
        //     fontSize: _responsiveTextSize(context, 18),
        //     fontWeight: FontWeight.bold,
        //     color: Colors.black87,
        //   ),
        // ),
        // const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: studentProfile.skills.map((skill) {
            return Chip(
              label: Text(
                skill,
                style: GoogleFonts.aBeeZee(fontSize: _responsiveTextSize(context, 14)),
              ),
              backgroundColor: const Color(0xFFffccff),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Color(0xFFffccff), width: 1.2),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  double _responsiveTextSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    if (width < 350) return baseSize * 0.85;
    if (width < 400) return baseSize * 0.9;
    return baseSize;
  }

  double _responsiveSpacing(BuildContext context, double baseSpacing) {
    final width = MediaQuery.of(context).size.width;
    if (width < 350) return baseSpacing * 0.7;
    if (width < 400) return baseSpacing * 0.85;
    return baseSpacing;
  }

  // Subscription Card Widget
  Widget _buildSubscriptionCard() {
    final userProfile = ref.watch(studentProfileProvider);
    final viewModel = ref.watch(studentViewModelProvider);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      // Remove default Card color and use gradient
      color: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF660066), // Medium purple
              Color(0xFF990099), // Purple color
            ],
          ),
          borderRadius: BorderRadius.circular(
            12,
          ), // Match Card's default borderRadius
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.star,
                    color: userProfile.isSubscribed
                        ? Colors.amber
                        : Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    userProfile.isSubscribed
                        ? 'Subscribed'
                        : 'Subscribe to Shikshart',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors
                          .white, // White text for better contrast on purple
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Unlimited access to all lessons on the Mobile App and Desktop......',
                style: GoogleFonts.aBeeZee(
                  fontSize: 16,
                  color: Colors.white.withOpacity(
                    0.8,
                  ), // Semi-transparent white
                ),
              ),
              if (!userProfile.isSubscribed) ...[
                const SizedBox(height: 12),
                FractionallySizedBox(
                  widthFactor: 0.5, // 50% width
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple,
                      minimumSize: const Size.fromHeight(
                        35,
                      ), // sirf height control
                    ),
                    child: const Text('SUBSCRIBE'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Menu List Widget
  Widget _buildMenuList() {
    return Card(
      color: const Color(0xFFffe6ff),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          _buildMenuTile(
            icon: Icons.notifications,
            title: 'Notification',
            onTap: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: const Divider(height: 1),
          ),
          _buildMenuTile(
            icon: Icons.leaderboard,
            title: 'LeaderBoard',
            onTap: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: const Divider(height: 1),
          ),
          _buildMenuTile(
            icon: Icons.library_books,
            title: 'My Library',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(title, style: GoogleFonts.aBeeZee()),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  // Performance Section Widget
  Widget _buildPerformanceSection() {
    final userProfile = ref.watch(studentProfileProvider);

    return Card(
      color: const Color(0xFFffe6ff),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Performance chart',
              style: GoogleFonts.aBeeZee(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            // Level-up graph section
            Text(
              'Level-up Graph',
              style: GoogleFonts.aBeeZee(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Quiz Solved: ${userProfile.totalQuizSolved}',
                      style: GoogleFonts.aBeeZee(fontSize: 12),
                    ),
                    Text(
                      'Success Rate: ${userProfile.successRate}%',
                      style: GoogleFonts.aBeeZee(fontSize: 12),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Level Up!',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // XP Chart
            _buildXPChart(userProfile.last30DaysXP),
            const SizedBox(height: 16),
            // Experience Points
            // const Text(
            //   'Experience Points:',
            //   style: TextStyle(fontWeight: FontWeight.w500),
            // ),
            // const SizedBox(height: 8),
            // Row(
            //   children: [
            //     Text(
            //       '${userProfile.experiencePoints} XP',
            //       style: const TextStyle(
            //         fontSize: 20,
            //         fontWeight: FontWeight.bold,
            //         color: Colors.blue,
            //       ),
            //     ),
            //     const SizedBox(width: 8),
            //     const Text(
            //       'last 30 days',
            //       style: TextStyle(fontSize: 12, color: Colors.grey),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperiencePoint() {
    final userProfile = ref.watch(studentProfileProvider);

    return Card(
      color: const Color(0xFFffe6ff),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Text(
              'Experience Points',
              style: GoogleFonts.aBeeZee(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // XP Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Total XP
                Column(
                  children: [
                    Text(
                      '${userProfile.experiencePoints} XP',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const Text(
                      'Last 30 days',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),

                // Today's XP
                Column(
                  children: [
                    Text(
                      '${userProfile.todayXP ?? 0} XP',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const Text(
                      'Today',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            AspectRatio(
              aspectRatio: 2,
              child: Column(
                children: [
                  // Y-axis labels and chart
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment
                          .end, // Changed to 'end' for bottom alignment
                      children: [
                        // Y-axis labels
                        const Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('50', style: TextStyle(fontSize: 10)),
                            Text('40', style: TextStyle(fontSize: 10)),
                            Text('30', style: TextStyle(fontSize: 10)),
                            Text('20', style: TextStyle(fontSize: 10)),
                            Text('10', style: TextStyle(fontSize: 10)),
                          ],
                        ),
                        const SizedBox(width: 8),

                        // Chart bars
                        Expanded(
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.end, // Bars grow from bottom
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildChartBar(10, 0.2),
                              _buildChartBar(20, 0.4),
                              _buildChartBar(30, 0.6),
                              _buildChartBar(40, 0.8),
                              _buildChartBar(50, 1.0, isToday: true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // X-axis labels
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('06 October', style: TextStyle(fontSize: 10)),
                      Text(
                        'Today',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Updated Helper method to build chart bars (bottom to top)
  Widget _buildChartBar(int xp, double heightFactor, {bool isToday = false}) {
    return Column(
      children: [
        // Empty space above the bar (pushes bar to bottom)
        Expanded(
          flex: (20 - (heightFactor * 10)).toInt(), // Calculate remaining space
          child: Container(),
        ),
        // Chart bar
        Container(
          width: 20,
          height: 120 * heightFactor, // Bar height
          decoration: BoxDecoration(
            color: isToday ? Colors.blue : Colors.blue.withOpacity(0.6),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 4),
        // XP value label
        Text(
          '$xp',
          style: TextStyle(
            fontSize: 10,
            fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  // XP Chart Widget
  Widget _buildXPChart(List<int> last30DaysXP) {
    return SizedBox(
      height: 100,
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: last30DaysXP.map((xp) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: _getBarColor(xp),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(2),
                        topRight: Radius.circular(2),
                      ),
                    ),
                    height: (xp / 50) * 60, // Scale to fit container
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('1', style: TextStyle(fontSize: 10)),
              Text('30', style: TextStyle(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Color _getBarColor(int xp) {
    if (xp >= 40) return Colors.green;
    if (xp >= 30) return Colors.blue;
    if (xp >= 20) return Colors.orange;
    return Colors.grey;
  }

 // ---- Community Section -----
// Widget buildUserCommunities(List<CommunityModel> list) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       // ✅ Section Header
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16),
//         child: Text(
//           "Your Communities  ->",
//           style: GoogleFonts.aBeeZee(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),

//       const SizedBox(height: 16),

//       // ✅ Horizontal List
//       SizedBox(
//         height: 120,
//         child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemCount: list.length,
//           itemBuilder: (context, index) {
//             final community = list[index];

//             return InkWell(
//               onTap: () {
//                  Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => CommunityProfileScreen(communityId: community.id)
//                   ),
//                 );
//               },
//               child: Container(
//                 width: 120,
//                 // color: const  Color(0xFFffe6ff),
//                 margin: const EdgeInsets.only(left: 12),
//                 child: Column(
//                   children: [
//                     CircleAvatar(
//                       radius: 28,
//                       backgroundImage: AssetImage(community.communityLogo),
//                     ),
//                     const SizedBox(height: 6),
//                     Text(
//                       community.name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     ],
//   );
// }
//-------xxx ------- upper code gives error null UI crashed cause of image loading
// ...existing code...
Widget buildUserCommunities(List<CommunityModel> list) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // ✅ Section Header
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          "Your Communities  ->",
          style: GoogleFonts.aBeeZee(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      const SizedBox(height: 16),

      // ✅ Horizontal List
      SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: list.length,
          itemBuilder: (context, index) {
            final community = list[index];

            // choose image provider depending on value (asset or network)
            final ImageProvider imageProvider;
            if (community.communityLogo.toLowerCase().startsWith('http')) {
              imageProvider = NetworkImage(community.communityLogo);
            } else {
              imageProvider = AssetImage(community.communityLogo) as ImageProvider;
            }

            return Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Material(
                color: Colors.transparent, // ensure InkWell works
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    // safe navigation: push CommunityProfileScreen with id
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CommunityProfileScreen(communityId: community.id),
                      ),
                    );
                  },
                  child: SizedBox(
                    width: 120,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: imageProvider,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          community.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}
// ...existing code...


  // Achievements Section Widget

  Widget _buildAnimatedAchievementsSection() {
    return Consumer(
      builder: (context, ref, child) {
        final achievements = ref.watch(achievementsProvider);

        return Card(
          color: const Color(0xFFffe6ff),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Over all Achievements ->',
                  style: GoogleFonts.aBeeZee(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Auto-scrolling horizontal cards
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    physics: const BouncingScrollPhysics(),
                    // itemCount: achievements.length * 2, // Duplicate for infinite scroll effect
                    itemCount: achievements.length,
                    itemBuilder: (context, index) {
                      final actualIndex = index % achievements.length;
                      final achievement = achievements[actualIndex];
                      return _buildAchievementCard(achievement);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Container(
      width: 150, // Fixed width for each card
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFffe6ff),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image container
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
                bottom: Radius.circular(12),
              ),
              image: DecorationImage(
                image: NetworkImage(achievement.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Title container
          // Container(
          //   width: double.infinity,
          //   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          //   decoration: BoxDecoration(
          //     color: Colors.grey.withOpacity(0.05),
          //     borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
          //   ),
          //   child: Text(
          //     achievement.title,
          //     style: const TextStyle(
          //       fontSize: 12,
          //       fontWeight: FontWeight.w500,
          //     ),
          //     textAlign: TextAlign.center,
          //     maxLines: 2,
          //     overflow: TextOverflow.ellipsis,
          //   ),
          // ),
        ],
      ),
    );
  }
}
