import 'package:flutter/material.dart';
import 'package:mahendrapp/model/mentorsUserModel.dart';

class MentorsScreen extends StatefulWidget {
  const MentorsScreen({super.key});

  @override
  _MentorsScreenState createState() => _MentorsScreenState();
}

class _MentorsScreenState extends State<MentorsScreen> {
  // Sample data - you can replace this with your API data
  final List<Mentorsusermodel> mentors = [
    Mentorsusermodel(
      id: '1',
      name: 'Vedansh Dubey',
      designation: 'Assistant Manager HR',
      company: 'Wipro',
      education: 'MBA @XIMB, Ex-...',
      rating: 4.9,
      imageUrl: 'assets/images/vedansh.png', // Replace with actual image path
      isAvailable: true,
    ),
    Mentorsusermodel(
      id: '2',
      name: 'Rutwik Borkan',
      designation: 'Flipkart | Bain & Co.',
      company: '',
      education: 'Medalist, IIT Madras',
      rating: 4.9,
      imageUrl: 'assets/images/rutwik.png', // Replace with actual image path
      isAvailable: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Top Mentors'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: _buildMentors(),
    );
  }

  Widget _buildMentors() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
            'Top Mentors',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          TextButton(onPressed: (){}, child: Text(
            'View All',
            style: TextStyle(
              fontSize:14,
              fontWeight: FontWeight.normal,
              color: Colors.black87,
            ),
          ),)
            ],
          ),
          SizedBox(height: 16),
          _buildHorizontalMentorsList(),
        ],
      ),
    );
  }

  Widget _buildHorizontalMentorsList() {
    return SizedBox(
      height: 180, // Adjust height as needed
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mentors.length,
        itemBuilder: (context, index) {
          return Container(
            width: 255, // Fixed width for each card
            margin: EdgeInsets.only(right: 8),
            child: _buildMentorCard(mentors[index]),
          );
        },
      ),
    );
  }

  Widget _buildMentorCard(Mentorsusermodel mentor) {
    return Card(
      color: Colors.pink.shade200,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          _navigateToMentorDetail(mentor.id);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Image / and Rating-----
                 Column(
                  children: [
                                 Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[300],
                  image: mentor.imageUrl.isNotEmpty
                      ? DecorationImage(
                          image: AssetImage(mentor.imageUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: mentor.imageUrl.isEmpty
                    ? Icon(Icons.person, color: Colors.grey[600], size: 40)
                    : null,
              ),
              SizedBox(height: 10,),
               Container(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green, width: 0.5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, color: Colors.green, size: 12),
                              SizedBox(width: 2),
                              Text(
                                mentor.rating.toString(),
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                  ],
                 ),
              SizedBox(width: 16),
              
              // Mentor Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and Rating in same row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            mentor.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      
                       
                      ],
                    ),
                    
                    SizedBox(height: 4),
                    
                    // Availability Badge
                    if (mentor.isAvailable)
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green, width: 0.5),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, color: Colors.green, size: 8),
                            SizedBox(width: 4),
                            Text(
                              'Available',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                    SizedBox(height: 8),
                    
                    // Designation and Company
                    Text(
                      mentor.designation,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    SizedBox(height: 2),
                    
                    // Company with @ symbol
                    if (mentor.company.isNotEmpty)
                      Text(
                        '@${mentor.company}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    
                    SizedBox(height: 2),
                    
                    // Education
                    Text(
                      mentor.education,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    SizedBox(height: 8),
                    
                    // View Profile Button
                    Align(
                      alignment: Alignment.centerLeft,
                      child: InkWell(
                        onTap: () {
                          _navigateToMentorDetail(mentor.id);
                        },
                        child: Text(
                          'View Profile',
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToMentorDetail(String mentorId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MentorDetailPage(mentorId: mentorId),
      ),
    );
  }
}

class MentorDetailPage extends StatelessWidget {
  final String mentorId;

  const MentorDetailPage({super.key, required this.mentorId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mentor Profile'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 64, color: Colors.blue),
            SizedBox(height: 16),
            Text(
              'Mentor ID: $mentorId',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('This is a dummy profile page for mentor $mentorId'),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}

// class User {
//   final String id;
//   final String name;
//   final String designation;
//   final String company;
//   final String education;
//   final double rating;
//   final String imageUrl;
//   final bool isAvailable;

//   User({
//     required this.id,
//     required this.name,
//     required this.designation,
//     required this.company,
//     required this.education,
//     required this.rating,
//     required this.imageUrl,
//     required this.isAvailable,
//   });
// }