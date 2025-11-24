
class UserModelMentorGuide {
  final String name;
  final String review;
  final double rating;
  final String? profileImage; // Add this field

  UserModelMentorGuide({
    required this.name,
    required this.review,
    required this.rating,
    this.profileImage, // Make it optional
  });
}





class MentorFormModel {
  final String id;
  final String fullName;
  final String email;
  final String gender;
  final String currentRole;
  final String companyName;
  final String education;
  final String skills;
  final String about;
  final String profileImagePath;
  final String backgroundImagePath;

  MentorFormModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.gender,
    required this.currentRole,
    required this.companyName,
    required this.education,
    required this.skills,
    required this.about,
    required this.profileImagePath,
    required this.backgroundImagePath,
  });
}


//----xxxxxxxxxx------------Community Model-----------------xxxxxx----start here//


class CommunityModel {
  final String id;
  final String name;
  final String location;
  final String domain;
  final int membersCount;
  final String communityLogo;
  final String backgroundImage;
  final String organizerImage1;
  final String organizerImageWithDetails;
  final String about;
  final List<Event> events;
  final List<Leader> leaders;
  final Map<String, String> socialMedia;

  CommunityModel({
    required this.id,
    required this.name,
    required this.location,
    required this.domain,
    required this.membersCount,
    required this.communityLogo,
    required this.backgroundImage,
    required this.organizerImage1,
    required this.organizerImageWithDetails,
    required this.about,
    required this.events,
    required this.leaders,
    required this.socialMedia,
  });

  // Convert to Map for easy serialization
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'domain': domain,
      'membersCount': membersCount,
      'communityLogo': communityLogo,
      'backgroundImage': backgroundImage,
      'organizerImage1': organizerImage1,
      'organizerImageWithDetails': organizerImageWithDetails,
      'about': about,
      'events': events.map((event) => event.toMap()).toList(),
      'leaders': leaders.map((leader) => leader.toMap()).toList(),
      'socialMedia': socialMedia,
    };
  }

  // Create from Map for easy deserialization
  factory CommunityModel.fromMap(Map<String, dynamic> map) {
    return CommunityModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      domain: map['domain'] ?? '',
      membersCount: map['membersCount'] ?? 0,
      communityLogo: map['communityLogo'] ?? '',
      backgroundImage: map['backgroundImage'] ?? '',
      organizerImage1: map['organizerImage1'] ?? '',
      organizerImageWithDetails: map['organizerImageWithDetails'] ?? '',
      about: map['about'] ?? '',
      events: List<Event>.from((map['events'] ?? []).map((x) => Event.fromMap(x))),
      leaders: List<Leader>.from((map['leaders'] ?? []).map((x) => Leader.fromMap(x))),
      socialMedia: Map<String, String>.from(map['socialMedia'] ?? {}),
    );
  }
}

class Leader {
  final String id;
  final String leaderImage;
  final String name;
  final String jobRole;
  final String qualification;
  final bool isFollowed;

  Leader({
    required this.id,
    required this.leaderImage,
    required this.name,
    required this.jobRole,
    required this.qualification,
    this.isFollowed = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'leaderImage': leaderImage,
      'name': name,
      'jobRole': jobRole,
      'qualification': qualification,
      'isFollowed': isFollowed,
    };
  }

  factory Leader.fromMap(Map<String, dynamic> map) {
    return Leader(
      id: map['id'] ?? '',
      leaderImage: map['leaderImage'] ?? '',
      name: map['name'] ?? '',
      jobRole: map['jobRole'] ?? '',
      qualification: map['qualification'] ?? '',
      isFollowed: map['isFollowed'] ?? false,
    );
  }
}

class Event {
  final String id;
  final String name;
  final String type; // hackathon, ideathon, etc.
  final String date;

  Event({
    required this.id,
    required this.name,
    required this.type,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'date': date,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      date: map['date'] ?? '',
    );
  }
}



//---- 

class CommunityData {
  static final Map<String, CommunityModel> communities = {
    '1': CommunityModel(
      id: '1',
      name: "Tech Innovators",
      location: "San Francisco",
      domain: "Technology",
      membersCount: 2500,
      communityLogo: "https://images.unsplash.com/photo-1569012871812-f38ee64cd54c?w=400",
      backgroundImage: "https://images.unsplash.com/photo-1556761175-b413da4baf72?w=800",
      organizerImage1: "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400",
      organizerImageWithDetails: "https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400",
      about: "We are a community of tech enthusiasts focused on innovation and collaboration. Our mission is to bring together developers, designers, and entrepreneurs to create amazing projects.",
      events: [
        Event(
          id: '1',
          name: "Annual Hackathon",
          type: "hackathon",
          date: "2024-03-15",
        ),
        Event(
          id: '2',
          name: "Startup Ideathon",
          type: "ideathon",
          date: "2024-04-20",
        ),
      ],
      leaders: [
        Leader(
          id: '1',
          leaderImage: "https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400",
          name: "John Doe",
          jobRole: "Community Lead",
          qualification: "MSc Computer Science",
          isFollowed: false,
        ),
        Leader(
          id: '2',
          leaderImage: "https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=400",
          name: "Jane Smith",
          jobRole: "Technical Director",
          qualification: "PhD in AI",
          isFollowed: true,
        ),
      ],
      socialMedia: {
        'facebook': 'https://facebook.com/community',
        'twitter': 'https://twitter.com/community',
        'linkedin': 'https://instagram.com/community',
        'instagram': 'https://instagram.com/community',
      },
    ),
    '2': CommunityModel(
      id: '2',
      name: "Design Thinkers",
      location: "New York",
      domain: "Design",
      membersCount: 1800,
      communityLogo: "https://images.unsplash.com/photo-1561070791-2526d30994b5?w=400",
      backgroundImage: "https://images.unsplash.com/photo-1558655146-364adaf1fcc9?w=800",
      organizerImage1: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400",
      organizerImageWithDetails: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400",
      about: "A community for designers to share ideas and collaborate on creative projects.",
      events: [
        Event(
          id: '3',
          name: "Design Workshop",
          type: "workshop",
          date: "2024-05-10",
        ),
      ],
      leaders: [
        Leader(
          id: '3',
          leaderImage: "https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400",
          name: "Sarah Wilson",
          jobRole: "Creative Director",
          qualification: "BFA Design",
          isFollowed: true,
        ),
      ],
      socialMedia: {
        'instagram': 'https://instagram.com/designthinkers',
        'website': 'https://designthinkers.com',
      },
    ),
    '3': CommunityModel(
      id: '3',
      name: "Lucknow Coders",
      location: "Lucknow",
      domain: "Design",
      membersCount: 1800,
      communityLogo: "https://images.unsplash.com/photo-1561070791-2526d30994b5?w=400",
      backgroundImage: "https://images.unsplash.com/photo-1558655146-364adaf1fcc9?w=800",
      organizerImage1: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400",
      organizerImageWithDetails: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400",
      about: "A community for designers to share ideas and collaborate on creative projects.",
      events: [
        Event(
          id: '3',
          name: "Design Workshop",
          type: "workshop",
          date: "2024-05-10",
        ),
      ],
      leaders: [
        Leader(
          id: '3',
          leaderImage: "https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400",
          name: "Sarah Wilson",
          jobRole: "Creative Director",
          qualification: "BFA Design",
          isFollowed: true,
        ),
      ],
      socialMedia: {
        'instagram': 'https://instagram.com/designthinkers',
        'website': 'https://designthinkers.com',
      },
    ),
  };

  static CommunityModel? getCommunityById(String id) {
    return communities[id];
  }

  static List<CommunityModel> getAllCommunities() {
    return communities.values.toList();
  }
}

// Add these to your existing models.dart file

class Hackathon {
  final String id;
  final String name;
  final String date;
  final String prize;
  final int participants;

  Hackathon({
    required this.id,
    required this.name,
    required this.date,
    required this.prize,
    required this.participants,
  });
}

class Ideathon {
  final String id;
  final String name;
  final String date;
  final String theme;
  final int participants;

  Ideathon({
    required this.id,
    required this.name,
    required this.date,
    required this.theme,
    required this.participants,
  });
}

class Speaker {
  final String id;
  final String name;
  final String expertise;
  final String company;
  final String image;

  Speaker({
    required this.id,
    required this.name,
    required this.expertise,
    required this.company,
    required this.image,
  });
}

class Channel {
  final String id;
  final String name;
  final int members;
  final String description;

  Channel({
    required this.id,
    required this.name,
    required this.members,
    required this.description,
  });
}



//----xxxxxxxxxx------------Community Model-----------------xxxxxx----end  here//


//---xxxxxxxxx------------student Profile  Model-----------------xxxxxx----start here//

// class studentProfileModel {
//   final String name;
//   final String jobRole;
//   final String? profileImagePath;
//    final bool isLocationSet;
//   final String location;
//   final bool isFollowing ;
//   final int followers;
//   final int following;
//    final int shares; // A
//     final List<String> skills;

//   final int totalQuizSolved;
//   final double successRate;
//   final int experiencePoints;
//   final int? todayXP;
//   final List<int> last30DaysXP;
//   final bool isSubscribed;

//   studentProfileModel({
//     required this.name,
//     required this.jobRole,
//     this.profileImagePath,
//      required this.isLocationSet,
//     required this.location,
//     required this.isFollowing,
//     required this.followers,
//     required this.following,
//     required this.shares,
//      required this.skills,
//     required this.totalQuizSolved,
//     required this.successRate,
//     required this.experiencePoints,
//     required this.todayXP,
//     required this.last30DaysXP,
//     required this.isSubscribed,
//   });

//   studentProfileModel copyWith({
//     String? name,
//     String? profileImagePath,
//     bool ? isFollowing,
//      int? followers,
//     int? following,
//         int? shares,
//     int? totalQuizSolved,
//     double? successRate,
//     int? experiencePoints,
//      int? todayXP, 
//     List<int>? last30DaysXP,
//     bool? isSubscribed,
//   }) {
//     return studentProfileModel(
//       name: name ?? this.name,
//       jobRole: jobRole ?? jobRole,
//          isLocationSet: isLocationSet ?? this.isLocationSet,
//       location: location ?? this.location,
//       isFollowing: isFollowing ?? this.isFollowing,
//       followers: followers ?? this.followers,
//       following: following ?? this.following,
//          shares: shares ?? this.shares,
//       skills: skills ?? this.skills,
//       todayXP: todayXP??this.todayXP,
//       profileImagePath: profileImagePath ?? this.profileImagePath,
//       totalQuizSolved: totalQuizSolved ?? this.totalQuizSolved,
//       successRate: successRate ?? this.successRate,
//       experiencePoints: experiencePoints ?? this.experiencePoints,
//       last30DaysXP: last30DaysXP ?? this.last30DaysXP,
//       isSubscribed: isSubscribed ?? this.isSubscribed,
//     );
//   }
// }
class studentProfileModel {
  final String name;
  final String jobRole;
  final String? profileImagePath;
  final bool isLocationSet;
  final String location;
  final bool isFollowing;
  final int followers;
  final int following;
  final int shares;
  final List<String> skills;
  final int totalQuizSolved;
  final double successRate;
  final int experiencePoints;
  final int? todayXP;
  final List<int> last30DaysXP;
  final bool isSubscribed;
  final String aboutText; // Add this
  final String? linkedIn; // Add this
  final String? github; // Add this
  final String? twitter; // Add this
  final String? instagram; // Add this
    final List<String> communityIds;   // for showing community by id in profile page


  studentProfileModel({
    required this.name,
    required this.jobRole,
    this.profileImagePath,
    required this.isLocationSet,
    required this.location,
    required this.isFollowing,
    required this.followers,
    required this.following,
    required this.shares,
    required this.skills,
    required this.totalQuizSolved,
    required this.successRate,
    required this.experiencePoints,
    required this.todayXP,
    required this.last30DaysXP,
    required this.isSubscribed,
    required this.aboutText, // Add this
    this.linkedIn,
    this.github,
    this.twitter,
    this.instagram,
        required this.communityIds,       // ✅ required

  });

  studentProfileModel copyWith({
    String? name,
    String? profileImagePath,
    bool? isFollowing,
    int? followers,
    int? following,
    int? shares,
    int? totalQuizSolved,
    double? successRate,
    int? experiencePoints,
    int? todayXP,
    List<int>? last30DaysXP,
    bool? isSubscribed,
    String? aboutText,
    String? linkedIn,
    String? github,
    String? twitter,
    String? instagram,
    List<String>? communityIds,       // ✅ ADD

  }) {
    return studentProfileModel(
      name: name ?? this.name,
      jobRole: jobRole,
      isLocationSet: isLocationSet,
      location: location,
      isFollowing: isFollowing ?? this.isFollowing,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      shares: shares ?? this.shares,
      skills: skills,
      todayXP: todayXP ?? this.todayXP,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      totalQuizSolved: totalQuizSolved ?? this.totalQuizSolved,
      successRate: successRate ?? this.successRate,
      experiencePoints: experiencePoints ?? this.experiencePoints,
      last30DaysXP: last30DaysXP ?? this.last30DaysXP,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      aboutText: aboutText ?? this.aboutText,
      linkedIn: linkedIn ?? this.linkedIn,
      github: github ?? this.github,
      twitter: twitter ?? this.twitter,
      instagram: instagram ?? this.instagram,
       communityIds: communityIds ?? this.communityIds,
    );
  }
}

// Achievement model
class Achievement {
  final String imageUrl;
  final String title;

  Achievement({
    required this.imageUrl,
    required this.title,
  });
}

//---xxxxxxxxx------------student User  Model-----------------xxxxxx----end here//





//-------xxxxxxxxxx------- Build Page Practice model------xxxxx
// models/practice_model.dart
class PracticeStats {
  final int recentScore;
  final String lastProjectName;
  final double progressPercentage;
  final int totalPracticeSessions;
  final int shippedProjects;

  PracticeStats({
    required this.recentScore,
    required this.lastProjectName,
    required this.progressPercentage,
    required this.totalPracticeSessions,
    required this.shippedProjects,
  });
}

class PracticeSection {
  final String title;
  final String subtitle;
  final String iconPath;
  

  PracticeSection({
    required this.title,
    required this.subtitle,
    required this.iconPath,
  
  });
}

// ----Practice screen page model------xxxxx
class PracticeItem {
  final String title;
  final String subtitle;
  final String category;
  final int questions;
  final String iconPath;
  final ActionType actionType;
   final List<PracticeButton> practiceButtons; // New field


  PracticeItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.questions,
    required this.iconPath,
    required this.actionType,
   required this.practiceButtons, 
  });
}
enum ActionType {
  navigateToPage,
  openBottomSheet,
  // future ke liye aur actions add kar sakte hain
}

class PracticeButton {
  final String title;
  final String level;
  final int questionCount;
  final String route; // or whatever action you want

  PracticeButton({
    required this.title,
    required this.level,
    required this.questionCount,
    required this.route,
  });
}
// class PracticeFilter {
//   final String searchQuery;
//   final String selectedCategory;

//   PracticeFilter({
//     required this.searchQuery,
//     required this.selectedCategory,
//   });
// }

// models/practice_model.dart mein PracticeFilter class update karein
class PracticeFilter {
  final String searchQuery;
  final String selectedCategory;

  PracticeFilter({
    required this.searchQuery,
    required this.selectedCategory,
  });

  // CopyWith method add karein
  PracticeFilter copyWith({
    String? searchQuery,
    String? selectedCategory,
  }) {
    return PracticeFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}



//models for quiz----
// providers/quiz_provider.dart

// Quiz State
class QuizState {
  final List<Question> questions;
  final int currentQuestionIndex;
  final Map<int, String?> userAnswers;
  final bool isQuizCompleted;
  final int score;
   String feedbackMessage ;
   bool showFeedback ; 


  QuizState({
    required this.questions,
    this.currentQuestionIndex = 0,
    this.userAnswers = const {},
    this.isQuizCompleted = false,
    this.score = 0,
      this.feedbackMessage = "",
     this.showFeedback = false,
    
  });

  QuizState copyWith({
    List<Question>? questions,
    int? currentQuestionIndex,
    Map<int, String?>? userAnswers,
    bool? isQuizCompleted,
    int? score,
    String? feedbackMessage,
    bool? showFeedback
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      userAnswers: userAnswers ?? this.userAnswers,
      isQuizCompleted: isQuizCompleted ?? this.isQuizCompleted,
      score: score ?? this.score,
      feedbackMessage: feedbackMessage ?? this.feedbackMessage,
      showFeedback: showFeedback?? this.showFeedback,
    );
  }

  int get totalQuestions => questions.length;
  Question get currentQuestion => questions[currentQuestionIndex];
  bool get isLastQuestion => currentQuestionIndex == questions.length - 1;
  bool get isAnswerSelected => userAnswers[currentQuestionIndex] != null;
}

// Question Model
class Question {
  final String id;
  final String questionText;
  final List<String> options;
  final String correctAnswer;
  final String explanation;

  Question({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

List<Question> getSampleQuestionsForPractice(PracticeItem practice) {
    // Practice ke according questions return karen
    return [
      Question(
        id: "1",
        questionText: "How are standard arithmetic operators applied to a matrix?",
        options: ["Column-wise", "Row-wise", "Element-wise", "Diagonal-wise"],
        correctAnswer: "Element-wise",
        explanation: "Arithmetic operators in matrices are applied element-wise.",
      ),
      Question(
        id: "2", 
        questionText: "What is the result of 2 + 2?",
        options: ["3", "4", "5", "6"],
        correctAnswer: "4",
        explanation: "Basic arithmetic addition.",
      ),
       Question(
        id: "3", 
        questionText: "What is the result of 2 * 2?",
        options: ["3", "4", "5", "6"],
        correctAnswer: "4",
        explanation: "Basic arithmetic addition.",
      ),
       Question(
        id: "4", 
        questionText: "What is the result of 2*3?",
        options: ["3", "4", "5", "6"],
        correctAnswer: "6",
        explanation: "Basic arithmetic addition.",
      ),
      // Add more practice-specific questions
    ];
  }





  //----xxxxx------- LIBRARY  SCREEN MODELS ----

  class Tutorial {
  final String id;
  final String title;
  final String category;

  Tutorial({required this.id, required this.title, required this.category});
}

class LearningPath {
  final String id;
  final String title;
  final String type;

  LearningPath({required this.id, required this.title, required this.type});
}

class Book {
  final String id;
  final String booktitle;
  final String bookdescription;
  final String author;
  final String imageUrl; // Add this field

  Book({
    required this.id, 
    required this.booktitle, 
    required this.bookdescription, 
    required this.author,
    required this.imageUrl, // Add to constructor
  });
}

class BottomSheetItem {
  final String title;
  final String bookdescription;
  final bool isSelected;

  BottomSheetItem({required this.title,required this.bookdescription, required this.isSelected});
}