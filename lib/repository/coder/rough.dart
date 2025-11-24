// // profile_screen.dart
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final userProfile = ref.watch(userProfileProvider);
    
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               // Profile Image Section
//               _buildProfileImageSection(ref, userProfile),
//               const SizedBox(height: 24),
              
//               // Profile Data Section
//               _buildProfileDataSection(ref, userProfile),
//               const SizedBox(height: 24),
              
//               // Skills Section
//               _buildSkillsSection(userProfile),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileImageSection(WidgetRef ref, UserProfile userProfile) {
//     return Stack(
//       alignment: Alignment.bottomCenter,
//       children: [
//         CircleAvatar(
//           radius: _responsiveRadius(context),
//           backgroundColor: Colors.grey[300],
//           child: userProfile.profileImagePath != null
//               ? ClipOval(
//                   child: Image.file(
//                     File(userProfile.profileImagePath!),
//                     width: _responsiveImageSize(context),
//                     height: _responsiveImageSize(context),
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return _buildProfilePlaceholder(context);
//                     },
//                   ),
//                 )
//               : _buildProfilePlaceholder(context),
//         ),
//         Positioned(
//           bottom: 0,
//           right: 0,
//           child: GestureDetector(
//             onTap: () => _showImageSourceBottomSheet(ref),
//             child: Container(
//               padding: EdgeInsets.all(_responsiveIconPadding(context)),
//               decoration: BoxDecoration(
//                 color: Colors.grey[100],
//                 shape: BoxShape.circle,
//                 border: Border.all(color: Colors.white, width: 2),
//               ),
//               child: Icon(
//                 Icons.camera_alt,
//                 color: Colors.green,
//                 size: _responsiveIconSize(context),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildProfilePlaceholder(BuildContext context) {
//     return Icon(
//       Icons.person,
//       size: _responsiveIconSize(context) * 3,
//       color: Colors.grey,
//     );
//   }

//   Widget _buildProfileDataSection(WidgetRef ref, UserProfile userProfile) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         // Name and Username
//         Text(
//           userProfile.name,
//           style: TextStyle(
//             fontSize: _responsiveTextSize(context, 24),
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//           textAlign: TextAlign.center,
//         ),
//         const SizedBox(height: 4),
//         Text(
//           "@${userProfile.username}",
//           style: TextStyle(
//             fontSize: _responsiveTextSize(context, 16),
//             color: Colors.grey[600],
//           ),
//         ),
//         const SizedBox(height: 16),

//         // Checkbox Items
//         _buildCheckboxItem(
//           context: context,
//           isChecked: userProfile.isAIDeveloper,
//           text: "AI Developer Advocate",
//           onChanged: () => ref.read(userProfileProvider.notifier).toggleAIDeveloper(),
//         ),
//         const SizedBox(height: 8),
//         _buildCheckboxItem(
//           context: context,
//           isChecked: userProfile.isLocationSet,
//           text: userProfile.location,
//           onChanged: () => ref.read(userProfileProvider.notifier).toggleLocation(),
//         ),
//         const SizedBox(height: 16),

//         // Followers and Following
//         _buildFollowStats(context, userProfile),
//       ],
//     );
//   }

//   Widget _buildCheckboxItem({
//     required BuildContext context,
//     required bool isChecked,
//     required String text,
//     required VoidCallback onChanged,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         GestureDetector(
//           onTap: onChanged,
//           child: Container(
//             width: _responsiveCheckboxSize(context),
//             height: _responsiveCheckboxSize(context),
//             decoration: BoxDecoration(
//               color: isChecked ? Colors.green : Colors.transparent,
//               border: Border.all(
//                 color: isChecked ? Colors.green : Colors.grey,
//                 width: 2,
//               ),
//               borderRadius: BorderRadius.circular(4),
//             ),
//             child: isChecked
//                 ? Icon(
//                     Icons.check,
//                     color: Colors.white,
//                     size: _responsiveCheckboxSize(context) * 0.7,
//                   )
//                 : null,
//           ),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: _responsiveTextSize(context, 14),
//               color: Colors.black87,
//             ),
//             softWrap: true,
//             overflow: TextOverflow.visible,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildFollowStats(BuildContext context, UserProfile userProfile) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _buildStatItem(
//           context: context,
//           count: userProfile.followers,
//           label: "Followers",
//         ),
//         SizedBox(width: _responsiveSpacing(context, 24)),
//         _buildStatItem(
//           context: context,
//           count: userProfile.following,
//           label: "Following",
//         ),
//       ],
//     );
//   }

//   Widget _buildStatItem({
//     required BuildContext context,
//     required int count,
//     required String label,
//   }) {
//     return Column(
//       children: [
//         Text(
//           count.toString(),
//           style: TextStyle(
//             fontSize: _responsiveTextSize(context, 18),
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: _responsiveTextSize(context, 12),
//             color: Colors.grey[600],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSkillsSection(UserProfile userProfile) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Skills & Interests",
//           style: TextStyle(
//             fontSize: _responsiveTextSize(context, 18),
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: userProfile.skills.map((skill) {
//             return Chip(
//               label: Text(
//                 skill,
//                 style: TextStyle(
//                   fontSize: _responsiveTextSize(context, 12),
//                 ),
//               ),
//               backgroundColor: Colors.grey[100],
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   // Responsive helper methods
//   double _responsiveRadius(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     if (width < 350) return 45;
//     if (width < 400) return 55;
//     return 65;
//   }

//   double _responsiveImageSize(BuildContext context) {
//     return _responsiveRadius(context) * 2;
//   }

//   double _responsiveIconSize(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     if (width < 350) return 12;
//     if (width < 400) return 14;
//     return 16;
//   }

//   double _responsiveIconPadding(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     if (width < 350) return 6;
//     if (width < 400) return 7;
//     return 8;
//   }

//   double _responsiveTextSize(BuildContext context, double baseSize) {
//     final width = MediaQuery.of(context).size.width;
//     if (width < 350) return baseSize * 0.85;
//     if (width < 400) return baseSize * 0.9;
//     return baseSize;
//   }

//   double _responsiveCheckboxSize(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     if (width < 350) return 16;
//     if (width < 400) return 18;
//     return 20;
//   }

//   double _responsiveSpacing(BuildContext context, double baseSpacing) {
//     final width = MediaQuery.of(context).size.width;
//     if (width < 350) return baseSpacing * 0.7;
//     if (width < 400) return baseSpacing * 0.85;
//     return baseSpacing;
//   }

//   // Image Picker Method (same as before)
//   Future<void> _pickImage(WidgetRef ref, ImageSource source) async {
//     try {
//       final ImagePicker picker = ImagePicker();
//       final XFile? image = await picker.pickImage(source: source);
      
//       if (image != null) {
//         ref.read(userProfileProvider.notifier).updateProfileImage(image.path);
//       }
//     } catch (e) {
//       print('Error picking image: $e');
//     }
//   }

//   void _showImageSourceBottomSheet(WidgetRef ref) {
//     showModalBottomSheet(
//       context: ref.context,
//       builder: (BuildContext context) {
//         return SafeArea(
//           child: Wrap(
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.photo_library),
//                 title: const Text('Gallery'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickImage(ref, ImageSource.gallery);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.photo_camera),
//                 title: const Text('Camera'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickImage(ref, ImageSource.camera);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }