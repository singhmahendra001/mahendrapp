// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:mahendrapp/providers/studentProfileProvider.dart';


// class StudentProfileViewModel extends ChangeNotifier {
//   final Ref ref;
  
//   StudentProfileViewModel(this.ref); // Receive ref in constructor



//    updateProfileImage(String imagePath) {
//     final currentProfile = ref.read(studentProfileProvider);
//     ref.read(studentProfileProvider.notifier).state = 
//         currentProfile.copyWith(profileImagePath: imagePath);
//     notifyListeners();
//   }

//    void updateFollowers(int newFollowers) {
//   final currentFollowers = ref.read(studentProfileProvider);
//       ref.read(studentProfileProvider.notifier).state = 
//         currentFollowers.copyWith(followers: newFollowers);
//     notifyListeners();

//     state = state.copyWith(followers: newFollowers);
//   }

//   // void updateFollowing(int newFollowing) {
//   //   state = state.copyWith(following: newFollowing);
//   // }
//   // void updateShares(int newShares) {
//   //   state = state.copyWith(shares: newShares);
//   // }

//   // void incrementShare() {
//   //   state = state.copyWith(shares: state.shares + 1);
//   // }

//   //  void updateProfileImage(String? imagePath) {
//   //   state = state.copyWith(profileImagePath: imagePath);
//   // }
   
//   //  Future<void> _pickImage(WidgetRef ref, ImageSource source) async {
//   //   try {
//   //     final ImagePicker picker = ImagePicker();
//   //     final XFile? image = await picker.pickImage(source: source);
      
//   //     if (image != null) {
        
//   //       ref.read(studentProfileProvider.notifier).updateProfileImage(image.path);
//   //     }
//   //   } catch (e) {
//   //     print('Error picking image: $e');
//   //     // Handle error appropriately
//   //   }
//   // }

//   Future<void> pickImage(WidgetRef ref, ImageSource source) async {
//   try {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: source);
    
//     if (image != null) {
//       // Direct state update instead of calling updateProfileImage
//       final currentProfile = ref.read(studentProfileProvider);
//       ref.read(studentProfileProvider.notifier).state = 
//           currentProfile.copyWith(profileImagePath: image.path);
//     }
//   } catch (e) {
//     print('Error picking image: $e');
//     // Handle error appropriately
//   }
// }
    

//   void showImageSourceBottomSheet(WidgetRef ref) {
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
//                   pickImage(ref, ImageSource.gallery);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.photo_camera),
//                 title: const Text('Camera'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   pickImage(ref, ImageSource.camera);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
  
//   void _showMessageDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: const Text('Send Message'),
//         content: const Text('Message functionality would be implemented here.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//         ],
//       );
//     },
//   );
// }
//   void toggleFollow(WidgetRef ref) {
//   final currentProfile = ref.read(studentProfileProvider);
//   final newFollowers = currentProfile.followers + 1;
  
//   // ref.read(studentProfileProvider.notifier).updateFollowers(newFollowers);
  
//   // Show snackbar or other feedback
//   ScaffoldMessenger.of(ref.context).showSnackBar(
//     SnackBar(
//       content: Text('You are now following ${currentProfile.name}'),
//       duration: const Duration(seconds: 2),
//     ),
//   );
// }

//   void toggleSubscription() {
//     final currentProfile = ref.read(studentProfileProvider);
//     ref.read(studentProfileProvider.notifier).state = 
//         currentProfile.copyWith(isSubscribed: !currentProfile.isSubscribed);
//     notifyListeners();
//   }

//   void updateName(String newName) {
//     final currentProfile = ref.read(studentProfileProvider);
//     ref.read(studentProfileProvider.notifier).state = 
//         currentProfile.copyWith(name: newName);
//     notifyListeners();
//   }

// void addTodayXP(int xp) {
//   final currentProfile = ref.read(studentProfileProvider);
//   final newTodayXP = (currentProfile.todayXP ?? 0) + xp;
//   ref.read(studentProfileProvider.notifier).state = 
//       currentProfile.copyWith(todayXP: newTodayXP);
//   notifyListeners();
// }

// // You can also update the existing addExperiencePoints method:
// void addExperiencePoints(int xp) {
//   final currentProfile = ref.read(studentProfileProvider);
//   final newXP = currentProfile.experiencePoints + xp;
//   final newTodayXP = (currentProfile.todayXP ?? 0) + xp;
  
//   ref.read(studentProfileProvider.notifier).state = 
//       currentProfile.copyWith(
//         experiencePoints: newXP,
//         todayXP: newTodayXP,
//       );
//   notifyListeners();
// }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mahendrapp/providers/student_profile_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class StudentProfileViewModel extends ChangeNotifier {
  final Ref ref;

  StudentProfileViewModel(this.ref);

  void updateProfileImage(String imagePath) {
    final currentProfile = ref.read(studentProfileProvider);
    ref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(profileImagePath: imagePath);
    notifyListeners();
  }

  void updateFollowers(int newFollowers) {
    final currentProfile = ref.read(studentProfileProvider);
    ref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(followers: newFollowers);
    notifyListeners();
  }

  Future<void> pickImage(WidgetRef wref, ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: source);

      if (image != null) {
        final currentProfile = wref.read(studentProfileProvider);
        wref.read(studentProfileProvider.notifier).state =
            currentProfile.copyWith(profileImagePath: image.path);
        // If you want ViewModel-level notify, you can call notifyListeners();
      }
    } catch (e) {
      // handle error
      debugPrint('Error picking image: $e');
    }
  }

  void showImageSourceBottomSheet(WidgetRef wref) {
    showModalBottomSheet(
      context: wref.context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(wref, ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(wref, ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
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

  void toggleFollow(WidgetRef wref) {
    final currentProfile = wref.read(studentProfileProvider);
    final isFollowing = currentProfile.isFollowing ?? false;
    final updatedFollowers = isFollowing
        ? (currentProfile.followers - 1).clamp(0, double.infinity).toInt()
        : currentProfile.followers + 1;

    wref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(
          followers: updatedFollowers,
          isFollowing: !isFollowing,
        );

    ScaffoldMessenger.of(wref.context).showSnackBar(
      SnackBar(
        content: Text(
            isFollowing ? 'You unfollowed ${currentProfile.name}' : 'You are now following ${currentProfile.name}'),
        duration: const Duration(seconds: 2),
      ),
    );

    notifyListeners();
  }

  void toggleSubscription() {
    final currentProfile = ref.read(studentProfileProvider);
    ref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(isSubscribed: !currentProfile.isSubscribed);
    notifyListeners();
  }

  void updateName(String newName) {
    final currentProfile = ref.read(studentProfileProvider);
    ref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(name: newName);
    notifyListeners();
  }

  void addTodayXP(int xp) {
    final currentProfile = ref.read(studentProfileProvider);
    final newTodayXP = (currentProfile.todayXP ?? 0) + xp;
    ref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(todayXP: newTodayXP);
    notifyListeners();
  }

  void addExperiencePoints(int xp) {
    final currentProfile = ref.read(studentProfileProvider);
    final newXP = (currentProfile.experiencePoints ?? 0) + xp;
    final newTodayXP = (currentProfile.todayXP ?? 0) + xp;

    ref.read(studentProfileProvider.notifier).state =
        currentProfile.copyWith(
      experiencePoints: newXP,
      todayXP: newTodayXP,
    );
    notifyListeners();
  }
    



}



// ...existing code...
class UrlLauncherService {
  Future<void> openUrl(String url, BuildContext context) async {
    try {
      final Uri webUri = Uri.parse(url);
      Uri? appUri;

      final host = webUri.host.toLowerCase();

      if (host.contains('linkedin.com')) {
        final segments = webUri.pathSegments;
        if (segments.isNotEmpty) {
          // try LinkedIn app profile deep link
          appUri = Uri.tryParse('linkedin:///${segments.join('/')}');
        }
      } else if (host.contains('instagram.com')) {
        final segments = webUri.pathSegments;
        final username = segments.isNotEmpty ? segments.first : '';
        if (username.isNotEmpty) {
          // Instagram app deep link for a user
          // appUri = Uri.tryParse('instagram://user?username=$username');
          appUri = Uri.tryParse('instagram://user?username=$username');
        } else {
          // generic instagram scheme fallback
          appUri = Uri.tryParse('instagram://');
        }
      } else if (host.contains('github.com')) {
        final username = webUri.pathSegments.isNotEmpty ? webUri.pathSegments.first : '';
        if (username.isNotEmpty) appUri = Uri.tryParse('github://$username');
      } else if (host.contains('twitter.com') || host.contains('x.com')) {
        final username = webUri.pathSegments.isNotEmpty ? webUri.pathSegments.first : '';
        if (username.isNotEmpty) appUri = Uri.tryParse('twitter://user?screen_name=$username');
      }

      // Try app URI first (opens native app if installed)
      if (appUri != null && await canLaunchUrl(appUri)) {
        await launchUrl(appUri, mode: LaunchMode.externalApplication);
        return;
      }

      // Fallback to web URL (browser)
      if (await canLaunchUrl(webUri)) {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
        return;
      }

      // Last-resort Android intent for Instagram (may work on some devices)
      if (host.contains('instagram.com')) {
        final intentUri = Uri.tryParse('intent://${webUri.host}${webUri.path}#Intent;package=com.instagram.android;scheme=https;end');
        if (intentUri != null && await canLaunchUrl(intentUri)) {
          await launchUrl(intentUri);
          return;
        }
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open link')),
      );
    } catch (e) {
      debugPrint('openUrl error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error opening link')),
      );
    }
  }
}

final urlLauncherProvider = Provider<UrlLauncherService>((ref) => UrlLauncherService());
// ...existing code...



