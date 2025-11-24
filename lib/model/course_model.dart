import 'package:flutter/material.dart';

class Course {
  final String id;
  final String title;
  final String subtitle;
  final String batchType;
  final String status;
  final String price;
  final String language;
  final String category;
  final String startDate;
  final String endDate;
  final String imageUrl;

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.batchType,
    required this.status,
    required this.price,
    required this.language,
    required this.category,
    required this.startDate,
    required this.endDate,
    required this.imageUrl,
  });


}



class CourseModel {
  final String imageUrl, title, days, price, rating, reviews;
  CourseModel({
    required this.imageUrl,
    required this.title,
    required this.days,
    required this.price,
    required this.rating,
    required this.reviews,
  });
}

class Event {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String date;
  final String location;

  Event({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.date,
    required this.location,
  });
}

//---- communty page  models----

class CommunityModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String location;
  final String category;
  final bool isRequestApproved; // New field for request status

  CommunityModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.location,
    required this.category,
    this.isRequestApproved = false, // Default false
  });

  // Copy with method for updating approval status
  CommunityModel copyWith({bool? isRequestApproved}) {
    return CommunityModel(
      id: id,
      name: name,
      description: description,
      imageUrl: imageUrl,
      location: location,
      category: category,
      isRequestApproved: isRequestApproved ?? this.isRequestApproved,
    );
  }
}


//-------------- Detailed Course Model ----------------

class CourseDetailsModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String currency;
  final String duration;
  final String validity;
  final List<CourseFeature> features;
  final List<String> skills;
  final List<FAQ> faqs;
  final List<Instructor> instructors;
  final bool hasCertificate;

  CourseDetailsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.currency,
    required this.duration,
    required this.validity,
    required this.features,
    required this.skills,
    required this.faqs,
    required this.instructors,
    required this.hasCertificate,
  });

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price']?.toDouble() ?? 0.0,
      currency: json['currency'] ?? '₹',
      duration: json['duration'],
      validity: json['validity'],
      features: List<CourseFeature>.from(
          (json['features'] ?? []).map((x) => CourseFeature.fromJson(x))),
      skills: List<String>.from(json['skills'] ?? []),
      faqs: List<FAQ>.from((json['faqs'] ?? []).map((x) => FAQ.fromJson(x))),
      instructors: List<Instructor>.from(
          (json['instructors'] ?? []).map((x) => Instructor.fromJson(x))),
      hasCertificate: json['hasCertificate'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'currency': currency,
      'duration': duration,
      'validity': validity,
      'features': features.map((x) => x.toJson()).toList(),
      'skills': skills,
      'faqs': faqs.map((x) => x.toJson()).toList(),
      'instructors': instructors.map((x) => x.toJson()).toList(),
      'hasCertificate': hasCertificate,
    };
  }
}

class CourseFeature {
  final String title;
  final IconData icon;
  final String? value;

  CourseFeature({
    required this.title,
    required this.icon,
    this.value,
  });

  factory CourseFeature.fromJson(Map<String, dynamic> json) {
    return CourseFeature(
      title: json['title'],
      icon: _getIconData(json['icon']),
      value: json['value'],
    );
  }

  static IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'calendar':
        return Icons.calendar_today;
      case 'timer':
        return Icons.timer;
      case 'assignment':
        return Icons.assignment;
      case 'school':
        return Icons.school;
      case 'work':
        return Icons.work;
      default:
        return Icons.info;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'icon': _getIconName(icon),
      'value': value,
    };
  }

  static String _getIconName(IconData icon) {
    if (icon == Icons.calendar_today) return 'calendar';
    if (icon == Icons.timer) return 'timer';
    if (icon == Icons.assignment) return 'assignment';
    if (icon == Icons.school) return 'school';
    if (icon == Icons.work) return 'work';
    return 'info';
  }
}

class FAQ {
  final String question;
  final String answer;

  FAQ({
    required this.question,
    required this.answer,
  });

  factory FAQ.fromJson(Map<String, dynamic> json) {
    return FAQ(
      question: json['question'],
      answer: json['answer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'answer': answer,
    };
  }
}

class Instructor {
  final String name;
  final String role;
  final String experience;
  final String? imageUrl;

  Instructor({
    required this.name,
    required this.role,
    required this.experience,
    this.imageUrl,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      name: json['name'],
      role: json['role'],
      experience: json['experience'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'role': role,
      'experience': experience,
      'imageUrl': imageUrl,
    };
  }
}