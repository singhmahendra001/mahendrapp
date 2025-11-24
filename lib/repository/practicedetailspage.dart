// screens/practice_detail_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/repository/quizscreen.dart';

class PracticeDetailPage extends ConsumerWidget {
  final PracticeItem practice;
  final PracticeButton? practiceButton; // ✅ Optional practice button

  const PracticeDetailPage({
    super.key, 
    required this.practice,
    this.practiceButton, // ✅ Add this parameter
  });

  // Sample questions function
  // List<Question> _getSampleQuestionsForPractice(PracticeItem practice) {
  //   // Practice ke according questions return karen
  //   return [
  //     Question(
  //       id: "1",
  //       questionText: "How are standard arithmetic operators applied to a matrix?",
  //       options: ["Column-wise", "Row-wise", "Element-wise", "Diagonal-wise"],
  //       correctAnswer: "Element-wise",
  //       explanation: "Arithmetic operators in matrices are applied element-wise.",
  //     ),
  //     Question(
  //       id: "2", 
  //       questionText: "What is the result of 2 + 2?",
  //       options: ["3", "4", "5", "6"],
  //       correctAnswer: "4",
  //       explanation: "Basic arithmetic addition.",
  //     ),
  //      Question(
  //       id: "3", 
  //       questionText: "What is the result of 2 * 2?",
  //       options: ["3", "4", "5", "6"],
  //       correctAnswer: "4",
  //       explanation: "Basic arithmetic addition.",
  //     ),
  //      Question(
  //       id: "4", 
  //       questionText: "What is the result of 2*3?",
  //       options: ["3", "4", "5", "6"],
  //       correctAnswer: "6",
  //       explanation: "Basic arithmetic addition.",
  //     ),
  //     // Add more practice-specific questions
  //   ];
  // }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: screenWidth * 0.06),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          practice.title,
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.05,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Practice Header
            _buildPracticeHeader(context, screenWidth),
            SizedBox(height: screenWidth * 0.06),
            
            // Practice Details
            _buildPracticeDetails(screenWidth),
            SizedBox(height: screenWidth * 0.06),
            
            // Start Practice Button
            _buildStartPracticeButton(context, screenWidth),
          ],
        ),
      ),
    );
  }

  Widget _buildStartPracticeButton(BuildContext context, double screenWidth) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // ✅ Practice ke liye questions generate karen
          final questions = getSampleQuestionsForPractice(practice);
          
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuizScreen(
                practiceButton: practiceButton ?? PracticeButton(
                  title: practice.title,
                  level: "All Levels", 
                  questionCount: practice.questions,
                  route: "/${practice.title.toLowerCase().replaceAll(' ', '_')}",
                ),
                questions: questions,
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _getCategoryColor(practice.category),
          padding: EdgeInsets.symmetric(vertical: screenWidth * 0.04),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(screenWidth * 0.03),
          ),
        ),
        child: Text(
          "Start Practice",
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.045,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ... rest of your existing methods (_buildPracticeHeader, _buildPracticeDetails, etc.)
  Widget _buildPracticeHeader(BuildContext context, double screenWidth) {
    return Container(
      padding: EdgeInsets.all(screenWidth * 0.05),
      decoration: BoxDecoration(
        color: _getCategoryColor(practice.category).withOpacity(0.1),
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
      ),
      child: Row(
        children: [
          Container(
            width: screenWidth * 0.2,
            height: screenWidth * 0.2,
            decoration: BoxDecoration(
              color: _getCategoryColor(practice.category),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getCategoryIcon(practice.category),
              color: Colors.white,
              size: screenWidth * 0.1,
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  practice.title,
                  style: GoogleFonts.aBeeZee(
                    fontSize: screenWidth * 0.055,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: screenWidth * 0.01),
                Text(
                  practice.subtitle,
                  style: GoogleFonts.aBeeZee(
                    fontSize: screenWidth * 0.04,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: screenWidth * 0.02),
                Text(
                  "${practice.questions} questions",
                  style: GoogleFonts.aBeeZee(
                    fontSize: screenWidth * 0.038,
                    color: _getCategoryColor(practice.category),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPracticeDetails(double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About this Practice",
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.05,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: screenWidth * 0.03),
        Text(
          _getPracticeDescription(practice.title),
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.04,
            color: Colors.grey[700],
            height: 1.5,
          ),
        ),
        SizedBox(height: screenWidth * 0.04),
        _buildPracticeStats(screenWidth),
      ],
    );
  }

  Widget _buildPracticeStats(double screenWidth) {
    return Container(
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(screenWidth * 0.03),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("questions", "${practice.questions}", Icons.fitness_center, screenWidth),
          _buildStatItem("Duration", "30 mins", Icons.timer, screenWidth),
          _buildStatItem("Level", "Beginner", Icons.school, screenWidth),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon, double screenWidth) {
    return Column(
      children: [
        Icon(icon, color: _getCategoryColor(practice.category), size: screenWidth * 0.06),
        SizedBox(height: screenWidth * 0.01),
        Text(
          value,
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.04,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          title,
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.03,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case "Programming": return Colors.blue;
      case "AI": return Colors.purple;
      case "Database": return Colors.green;
      case "Data Visualization": return Colors.orange;
      case "Advanced": return Colors.red;
      default: return Colors.blue;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case "Programming": return Icons.code;
      case "AI": return Icons.smart_toy;
      case "Database": return Icons.storage;
      case "Data Visualization": return Icons.analytics;
      case "Advanced": return Icons.rocket_launch;
      default: return Icons.code;
    }
  }

  String _getPracticeDescription(String title) {
    switch (title) {
      case "Introduction to Python":
        return "Learn the fundamentals of Python programming language. This practice covers basic syntax, data types, control structures, and functions to build a strong foundation in Python.";
      case "Understanding Artificial Intelligence":
        return "Explore the world of Artificial Intelligence. Understand machine learning concepts, neural networks, and AI applications in real-world scenarios.";
      case "SQL":
        return "Master SQL queries and database management. Learn to create, read, update, and delete data using structured query language.";
      case "Introduction to SQL":
        return "Get started with SQL basics. Learn about tables, relationships, and basic queries to interact with databases effectively.";
      case "Introduction to Power BI":
        return "Discover data visualization with Power BI. Learn to create interactive dashboards and reports from various data sources.";
      case "Intermediate":
        return "Take your skills to the next level with intermediate concepts and advanced techniques in your chosen field.";
      default:
        return "Practice and improve your skills through hands-on exercises and real-world scenarios.";
    }
  }
}