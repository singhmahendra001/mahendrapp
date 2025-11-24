



//-- UI representation in Grid way------

// screens/practice_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/providers/buildpageprovider.dart';
import 'package:mahendrapp/repository/practicedetailspage.dart';
import 'package:mahendrapp/repository/quizscreen.dart';


class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

@override
Widget build(BuildContext context, WidgetRef ref) {
  final screenWidth = MediaQuery.of(context).size.width;
  final totalQuestions = ref.watch(totalquestionsProvider);
  final filteredPractices = ref.watch(filteredPracticesProvider);

  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      toolbarHeight: 0,
    ),
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ✅ HEADER (Fixed)
          Padding(
            padding: EdgeInsets.all(screenWidth * 0.04),
            child: _buildHeader(totalQuestions, screenWidth),
          ),

          SizedBox(height: screenWidth * 0.01),

          // ✅ SEARCH BAR (Fixed)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
            child: _buildSearchBar(ref, screenWidth),
          ),

          SizedBox(height: screenWidth * 0.02),

          // ✅ SCROLLABLE GRID ONLY
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(screenWidth * 0.04),
              child: _buildPracticeGrid(
                  filteredPractices, screenWidth, context),
            ),
          ),
        ],
      ),
    ),
  );
}


  Widget _buildHeader(int totalQuestions, double screenWidth) {
    return Center(
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Practice",
            style: GoogleFonts.aBeeZee(
              fontSize: screenWidth * 0.095,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: screenWidth * 0.01),
          Text(
            "$totalQuestions Questions",
            style: GoogleFonts.aBeeZee(
              fontSize: screenWidth * 0.045,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(WidgetRef ref, double screenWidth) {
    final filter = ref.watch(practiceFilterProvider);
    
    return Container(
      height: screenWidth * 0.12,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(screenWidth * 0.037),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          SizedBox(width: screenWidth * 0.04),
          Icon(
            Icons.search,
            color: Colors.grey[700],
            size: screenWidth * 0.06,
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: TextField(
              onChanged: (value) {
                ref.read(practiceFilterProvider.notifier).state = 
                  filter.copyWith(searchQuery: value);
              },
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: GoogleFonts.aBeeZee(
                  fontSize: screenWidth * 0.04,
                  color: Colors.grey[700],
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.04,
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
        ],
      ),
    );
  }

  Widget _buildPracticeGrid(List<PracticeItem> practices, double screenWidth, BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: screenWidth * 0.03,
        mainAxisSpacing: screenWidth * 0.03,
        childAspectRatio: 0.85, // Adjust based on content
      ),
      itemCount: practices.length,
      itemBuilder: (context, index) {
        final practice = practices[index];
        return _buildPracticeGridItem(practice, screenWidth, context);
      },
    );
  }

  Widget _buildPracticeGridItem(PracticeItem practice, double screenWidth, BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigate to practice detail page
        // Navigator.push(
        //   context, 
        //   MaterialPageRoute(
        //     builder: (context) => PracticeDetailPage(practice: practice),
        //   ),
        // );
          _handleItemTap(practice, context);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFFffe6ff),
          borderRadius: BorderRadius.circular(screenWidth * 0.077),
          border: Border.all(color: Colors.grey[300]!),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon/Image
              Container(
                width: screenWidth * 0.18,
                height: screenWidth * 0.18,
                decoration: BoxDecoration(
                  color: _getCategoryColor(practice.category),
                  borderRadius: BorderRadius.circular(screenWidth * 0.03),
                ),
                child: Icon(
                  _getCategoryIcon(practice.category),
                  color: Colors.white,
                  size: screenWidth * 0.08,
                ),
              ),
              SizedBox(height: screenWidth * 0.03),
              
              // Title
              Text(
                practice.title,
                style: GoogleFonts.aBeeZee(
                  fontSize: screenWidth * 0.04,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: screenWidth * 0.02),
              
              // // Subtitle
              // Text(
              //   practice.subtitle,
              //   style: GoogleFonts.aBeeZee(
              //     fontSize: screenWidth * 0.033,
              //     color: Colors.grey[600],
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
              
              // Spacer(),
              
              // Questions Count
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.025,
                  vertical: screenWidth * 0.015,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(screenWidth * 0.02),
                ),
                child: 
                SizedBox(
                  width: 100,
                  
                  child: Text(
                    maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                    "${practice.questions} Questions",
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenWidth * 0.03,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

void _handleItemTap(PracticeItem practice, BuildContext context) {
  switch (practice.actionType) {
    case ActionType.navigateToPage:
      Navigator.push(
        context, 
        MaterialPageRoute(
          builder: (context) => PracticeDetailPage(practice: practice),
        ),
      );
      break;
    
    case ActionType.openBottomSheet:
      _showCustomBottomSheet(practice, context);
      break;
  }
}

void _showCustomBottomSheet(PracticeItem practice, BuildContext context) {
  final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    // ✅ Yeh function grid items ke hisaab se height calculate karega
  double calculateHeight() {
    final int buttonCount = practice.practiceButtons.length;
    final int rows = (buttonCount / 2).ceil(); // 2 columns - kitni rows banegi
    final double buttonsHeight = rows * 85.0; // Har row ki approx height 85
    final double baseHeight = 180.0; // Header + main button ki fixed height
    final double totalHeight = baseHeight + buttonsHeight+200;
    
    // Maximum screen height ka 80% se zyada na ho
    return totalHeight > screenHeight * 0.9 ? screenHeight * 0.9 : totalHeight;
  }
  
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    // isScrollControlled: false,
    builder: (context) => Container(
      // height: MediaQuery.of(context).size.height * 0.7,
      height: calculateHeight(),
      // height: 1300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(screenWidth * 0.08),
          topRight: Radius.circular(screenWidth * 0.08),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, //added handle bottom sheet height according grid items--
        children: [
          // Header (same as before)
          Container(
            padding: EdgeInsets.all(screenWidth * 0.05),
            decoration: BoxDecoration(
              color: _getCategoryColor(practice.category),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(screenWidth * 0.08),
                topRight: Radius.circular(screenWidth * 0.08),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: screenWidth * 0.12,
                  height: screenWidth * 0.12,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(screenWidth * 0.02),
                  ),
                  child: Icon(
                    _getCategoryIcon(practice.category),
                    color: _getCategoryColor(practice.category),
                    size: screenWidth * 0.06,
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
                          fontSize: screenWidth * 0.045,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "${practice.questions} Questions",
                        style: GoogleFonts.aBeeZee(
                          fontSize: screenWidth * 0.035,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(screenWidth * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text(
                  //   "About this practice:",
                  //   style: GoogleFonts.aBeeZee(
                  //     fontSize: screenWidth * 0.04,
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                  // SizedBox(height: screenWidth * 0.03),
                  // Text(
                  //   practice.subtitle,
                  //   style: GoogleFonts.aBeeZee(
                  //     fontSize: screenWidth * 0.038,
                  //     color: Colors.grey[700],
                  //   ),
                  // ),
                  
                  // SizedBox(height: screenWidth * 0.05),
                  
                  // Dynamic Practice Buttons Section
                  _buildPracticeButtonsSection(practice, context),
              
                  SizedBox(height: screenWidth * 0.03),
                  
                  // Main Start Practice Button
                  _buildMainActionButton(practice, context),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}


Widget _buildPracticeButtonsSection(PracticeItem practice, BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Practice Categories:",
        style: GoogleFonts.aBeeZee(
          fontSize: MediaQuery.of(context).size.width * 0.04,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      SizedBox(height: MediaQuery.of(context).size.width * 0.03),
      
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: MediaQuery.of(context).size.width * 0.03,
          mainAxisSpacing: MediaQuery.of(context).size.width * 0.03,
          childAspectRatio: 1.8,
        ),
        itemCount: practice.practiceButtons.length,
        itemBuilder: (context, index) {
          final button = practice.practiceButtons[index];

          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                // ✅ Load sample questions for this practice
                final questions = getSampleQuestionsForPractice(practice);
                
                // ✅ Navigate to QuizScreen with data
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(
                      practiceButton: PracticeButton(
                        title: button.title,
                        level: button.level, 
                        questionCount: button.questionCount,
                        route: "/${button.title.toLowerCase().replaceAll(' ', '_')}",
                      ),
                      questions: questions,
                    ),
                  ),
                );
              },
              child: _buildPracticeButton(button, practice.category, context),
            ),
          );
        },
      ),
    ],
  );
}

// Remove InkWell from here - just return Container
Widget _buildPracticeButton(PracticeButton button, String category, BuildContext context) {
  final screenWidth = MediaQuery.of(context).size.width;
  
  return Container(
    decoration: BoxDecoration(
      color: _getCategoryColor(category).withOpacity(0.1),
      borderRadius: BorderRadius.circular(screenWidth * 0.04),
      border: Border.all(
        color: _getCategoryColor(category).withOpacity(0.3),
        width: 1,
      ),
    ),
    child: Padding(
      padding: EdgeInsets.all(screenWidth * 0.035),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            button.title,
            style: GoogleFonts.aBeeZee(
              fontSize: screenWidth * 0.033,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: screenWidth * 0.01),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.02,
                  vertical: screenWidth * 0.005,
                ),
                decoration: BoxDecoration(
                  color: _getLevelColor(button.level),
                  borderRadius: BorderRadius.circular(screenWidth * 0.01),
                ),
                child: Text(
                  button.level,
                  style: GoogleFonts.aBeeZee(
                    fontSize: screenWidth * 0.025,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Spacer(),
              Text(
                "${button.questionCount} Q",
                style: GoogleFonts.aBeeZee(
                  fontSize: screenWidth * 0.028,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildMainActionButton(PracticeItem practice, BuildContext context) {
  return Row(
    children: [
      Expanded(
        child: ElevatedButton(
          onPressed: () {
            // Navigator.pop(context);
            // Start all practice logic here
            // _startAllPractice(practice);
             final questions = getSampleQuestionsForPractice(practice);
          
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuizScreen(
                practiceButton: PracticeButton(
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
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            "Start All Practice",
            style: TextStyle(
              color: Colors.white, 
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    ],
  );
}

// Helper method for level colors
Color _getLevelColor(String level) {
  switch (level.toLowerCase()) {
    case "beginner":
      return Colors.green;
    case "intermediate":
      return Colors.orange;
    case "advanced":
      return Colors.red;
    case "expert":
      return Colors.purple;
    default:
      return Colors.blue;
  }
}

// Handle individual practice button tap
void _handlePracticeButtonTap(PracticeButton button, BuildContext context) {
  Navigator.pop(context); // Close bottom sheet
  // Navigate to specific practice screen
  print("Starting: ${button.title} with route: ${button.route}");
  // Add your navigation logic here
  // Navigator.pushNamed(context, button.route);
}

// Handle all practice start
void _startAllPractice(PracticeItem practice) {
  print("Starting all practice for: ${practice.title}");
  // Add your logic for starting all practice
}

  // Helper methods for category styling
  Color _getCategoryColor(String category) {
    switch (category) {
      case "Programming":
        return Colors.blue;
      case "AI":
        return Colors.purple;
      case "Database":
        return Colors.green;
      case "Data Visualization":
        return Colors.orange;
      case "Advanced":
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case "Programming":
        return Icons.code;
      case "AI":
        return Icons.smart_toy;
      case "Database":
        return Icons.storage;
      case "Data Visualization":
        return Icons.analytics;
      case "Advanced":
        return Icons.rocket_launch;
      default:
        return Icons.code;
    }
  }
}