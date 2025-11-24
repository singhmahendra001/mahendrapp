

class Mentorsusermodel {
  final String id;
  final String name;
  final String designation;
  final String company;
  final String education;
  final double rating;
  final String imageUrl;
  final bool isAvailable;

  Mentorsusermodel({
    required this.id,
    required this.name,
    required this.designation,
    required this.company,
    required this.education,
    required this.rating,
    required this.imageUrl,
    required this.isAvailable,
  });
}
 final List<Mentorsusermodel> mentors = [
    Mentorsusermodel(
      id: '1',
      name: 'Vedansh Dubey',
      designation: 'Assistant Manager HR',
      company: 'Wipro',
      education: 'MBA @XIMB, Ex-...',
      rating: 4.9,
      imageUrl: 'assets/images/micheal.png', // Replace with actual image path
      isAvailable: true,
    ),
    Mentorsusermodel(
      id: '2',
      name: 'Ritika Borkan',
      designation: 'Flipkart | Bain & Co.',
      company: '',
      education: 'Medalist, IIT Madras',
      rating: 4.9,
      imageUrl: 'assets/images/emily.png', // Replace with actual image path
      isAvailable: true,
    ),
  ];
// 🔹 Model Class success stories----------
class SuccessStory {
  final String id;
  final String name;
  final String details;
  final String imageUrl;
  final String company;
  final String position;

  SuccessStory({
    required this.id,
    required this.name,
    required this.details,
    required this.imageUrl,
    required this.company,
    required this.position,
  });
}