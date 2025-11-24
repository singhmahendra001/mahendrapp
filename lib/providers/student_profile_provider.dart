// import 'package:flutter_riverpod/legacy.dart';
// import 'package:mahendrapp/model/models.dart';

// final userProfileProvider = StateProvider<studentProfileModel>((ref) {
//   return studentProfileModel(
//     name: "Emily Borkan",
//     jobRole: 'Computer Science Student',
//           isLocationSet: true, // Checkbox state
//             location: "Abuja, Federal Capital Territory, Nigeria",
//             followers: 0,
//             following: 1,
//             skills:[
//               "Developer-Communities",
//               "Technical Blog",
//               "AI",
//               "Project",
//               "Python",
//               "Web-Design"
//             ],
//     profileImagePath:'assets/images/emily.png',
//     totalQuizSolved: 55,
//     successRate: 75.0,
//     experiencePoints: 50,
//     todayXP: 0,
//     last30DaysXP: [10, 20, 30, 40, 50, 40, 30, 20, 10, 15, 25, 35, 45, 50, 40, 30, 25, 35, 45, 50, 40, 35, 30, 25, 20, 15, 20, 25, 30, 50],
//     isSubscribed: false,
//   );
// });


// import 'package:flutter_riverpod/legacy.dart';
// import 'package:mahendrapp/model/models.dart';

// final aboutExpandedProvider = StateProvider<bool>((ref) => false);

// final studentProfileProvider = StateProvider<studentProfileModel>((ref) {
//   return studentProfileModel(
//     name: "Emily Borkan",
//     jobRole: 'Computer Science Student',
//       aboutText: "I design and execute developer marketing and advocacy strategies. My work has helped scale products and tools to 30,000+ developers. I specialize in creating engaging content, building developer communities, and driving product adoption through strategic partnerships and innovative marketing campaigns.",
//   linkedIn: "https://www.linkedin.com",
//   github: "https://github.com/johndoe",
//   twitter: "https://www.x.com",
//   instagram: "https://www.instagram.com/",
//               isLocationSet: true, // Checkbox state
//             location: "Sector-25 ,lucknow , India",
//             isFollowing: true,
//             followers: 0,
//             following: 1,
//               shares: 0,
//             skills:[
//               "Developer-Communities",
//               "Technical Blog",
//               "AI",
//               "Project",
//               "Python",
//               "Web-Design"
//             ],
//     totalQuizSolved: 55,
//     successRate: 75.0,
//     experiencePoints: 50,
//     todayXP: 0,
//     last30DaysXP: [10, 20, 30, 40, 50, 40, 30, 20, 10, 15, 25, 35, 45, 50, 40, 30, 25, 35, 45, 50, 40, 35, 30, 25, 20, 15, 20, 25, 30, 50],
//     isSubscribed: false,
//   );
// });
//----------------xxxxxxxxxxxxx-------------

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mahendrapp/model/models.dart';

final aboutExpandedProvider = StateProvider<bool>((ref) => false);

final studentProfileProvider = StateProvider<studentProfileModel>((ref) {
  return studentProfileModel(
    name: "Emily Borkan",
    jobRole: 'Computer Science Student',
    aboutText: "I design and execute developer marketing and advocacy strategies. My work has helped scale products and tools to 30,000+ developers. I specialize in creating engaging content, building developer communities, and driving product adoption through strategic partnerships and innovative marketing campaigns.",
    linkedIn: "https://www.linkedin.com/in/emily-borkan",
    github: "https://github.com/emilyborkan",
    twitter: "https://twitter.com/emilyborkan",
    instagram: "https://www.instagram.com/emilyborkan",
    isLocationSet: true,
    location: "Sector-25 ,lucknow , India",
    isFollowing: true,
    followers: 0,
    following: 1,
    shares: 0,
    skills: [
      "Developer-Communities",
      "Technical Blog",
      "AI",
      "Project",
      "Python",
      "Web-Design"
    ],
    totalQuizSolved: 55,
    successRate: 75.0,
    experiencePoints: 50,
    todayXP: 0,
    last30DaysXP: [10, 20, 30, 40, 50, 40, 30, 20, 10, 15, 25, 35, 45, 50, 40, 30, 25, 35, 45, 50, 40, 35, 30, 25, 20, 15, 20, 25, 30, 50],
    isSubscribed: false,

        communityIds: ["1", "3"], 
  );
});


Future<void> openSocialLink(String? url) async {
  if (url == null || url.isEmpty) return;

  final uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // ✅ Opens app if installed
    );
  } else {
    throw "Could not launch $url";
  }
}

final communityListProvider = Provider<List<CommunityModel>>((ref) {
  return [
    CommunityModel(
      id: "1",
      name: "Tech Innovators",
      location: "Delhi",
      domain: "Artificial Intelligence",
      membersCount: 1200,
      communityLogo: "assets/images/emily.png",
      backgroundImage: "assets/ai_bg.png",
      organizerImage1: "assets/org1.png",
      organizerImageWithDetails: "assets/org1_detail.png",
      about: "We help developers learn AI.",
      events: [],
      leaders: [],
      socialMedia: {
        "instagram": "https://instagram.com/aiindia",
        "linkedin": "https://linkedin.com/company/aiindia"
      },
    ),

    CommunityModel(
      id: "2",
      name: "Flutter Developers",
      location: "Lucknow",
      domain: "Mobile Development",
      membersCount: 540,
      communityLogo: "assets/images/micheal.png",
      backgroundImage: "assets/flutter_bg.png",
      organizerImage1: "assets/org2.png",
      organizerImageWithDetails: "assets/org2_detail.png",
      about: "A community for Flutter developers.",
      events: [],
      leaders: [],
      socialMedia: {},
    ),

    CommunityModel(
      id: "3",
      name: "Lucknow Coders",
      location: "Mumbai",
      domain: "Programming",
      membersCount: 950,
      communityLogo: "assets/images/micheal.png",
      backgroundImage: "assets/python_bg.png",
      organizerImage1: "assets/org3.png",
      organizerImageWithDetails: "assets/org3_detail.png",
      about: "Learn Python with real projects.",
      events: [],
      leaders: [],
      socialMedia: {},
    ),
  ];
});







// Provider for handling social media launches
// class SocialMediaService {
//   Future<void> launchSocialMedia(String url, {String? fallbackUrl}) async {
//     try {
//       final uri = Uri.parse(url);
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(
//           uri,
//           mode: LaunchMode.externalApplication,
//         );
//       } else if (fallbackUrl != null) {
//         final fallbackUri = Uri.parse(fallbackUrl);
//         if (await canLaunchUrl(fallbackUri)) {
//           await launchUrl(
//             fallbackUri,
//             mode: LaunchMode.externalApplication,
//           );
//         }
//       }
//     } catch (e) {
//       print('Error launching URL: $e');
//     }
//   }
// }

// final socialMediaServiceProvider = Provider<SocialMediaService>((ref) {
//   return SocialMediaService();
// });

  //   void updateFollowers(int newFollowers) {
  //   state = state.copyWith(followers: newFollowers);
  // }

  // void updateFollowing(int newFollowing) {
  //   state = state.copyWith(following: newFollowing);
  // }
  // void updateShares(int newShares) {
  //   state = state.copyWith(shares: newShares);
  // }

  // void incrementShare() {
  //   state = state.copyWith(shares: state.shares + 1);
  // }

// Riverpod provider for achievements data
final achievementsProvider = StateProvider<List<Achievement>>((ref) {
  return [
    Achievement(
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBj7GqC-k4BB0ISy2nMkudWFxr2G7EuVmRTg&s',
      title: 'Certificates',
    ),
    Achievement(
      imageUrl: 'https://coursera-badge-assets.s3.amazonaws.com/preview/85ba3dce8f0e411c844bad5cd82a6126.png',
      title: 'Project Excellence',
    ),
    // Achievement(
    //   imageUrl: 'https://example.com/achievement2.jpg',
    //   title: 'Innovation Award',
    // ),
    Achievement(
      imageUrl: 'https://img.freepik.com/free-vector/leadership-background-flat-style_23-2147946403.jpg?semt=ais_hybrid&w=740&q=80',
      title: 'Team Leadership',
    ),
    // Achievement(
    //   imageUrl: 'https://example.com/achievement4.jpg',
    //   title: 'Best Design',
    // ),
    // Add more achievements as needed
  ];
}

);

