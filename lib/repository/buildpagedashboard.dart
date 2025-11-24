
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/providers/buildpageprovider.dart';
import 'package:mahendrapp/repository/mentorguide.dart';
import 'package:mahendrapp/repository/practicescreen.dart';

//-- new responsive code---

class BuildPageDashBoard extends ConsumerWidget {
  const BuildPageDashBoard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final practiceStats = ref.watch(practiceStatsProvider);
    final practiceSections = ref.watch(practiceSectionsProvider);
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(screenWidth * 0.04), // Responsive padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, ref),
              SizedBox(height: screenWidth * 0.06),
              _buildProgressCircle(ref, practiceStats, screenWidth),
              SizedBox(height: screenWidth * 0.08),
              _buildContinuePractice(practiceSections[2], screenWidth),
              SizedBox(height: screenWidth * 0.08),
              _buildRecentScore(practiceStats, screenWidth),
              SizedBox(height: screenWidth * 0.05),
              _buildPracticeGrid(practiceSections, ref, screenWidth),
              SizedBox(height: screenWidth * 0.06),
              _buildReviewCard(ref, screenWidth),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildHeader(BuildContext context, WidgetRef ref) {
  final screenWidth = MediaQuery.of(context).size.width;
  
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Welcome Section
      Row(
        children: [
          Expanded(
            child: SizedBox(
              height: screenWidth * 0.11,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back,  ",
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenWidth * 0.055,
                      color: Colors.greenAccent.shade700,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Alex Johnson!",
                      style: GoogleFonts.aBeeZee(
                        fontSize: screenWidth * 0.065,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: screenWidth * 0.02),
      
      // Build Your Brain Section
      Text(
        "Build Your Brain ->",
        style: GoogleFonts.aBeeZee(
          fontSize: screenWidth * 0.048,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    ],
  );
}

Widget _buildProgressCircle(WidgetRef ref, PracticeStats stats, double screenWidth) {
  final double radius = screenWidth * 0.16; // Responsive radius
  final double progress = stats.progressPercentage.clamp(0.0, 1.0);
  final double angle = (2 * pi * progress) - pi / 2;
  final double x = radius * cos(angle);
  final double y = radius * sin(angle);

  return Center(
    child: Stack(
      alignment: Alignment.center,
      children: [
        // Responsive Progress Circle
        SizedBox(
          width: screenWidth * 0.35,
          height: screenWidth * 0.35,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: screenWidth * 0.02,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.greenAccent.shade700),
          ),
        ),

        // Responsive Profile Image
        Container(
          width: screenWidth * 0.3,
          height: screenWidth * 0.3,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: screenWidth * 0.01),
            image: const DecorationImage(
              image: AssetImage("assets/images/brain.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Responsive Percentage Text
        Transform.translate(
          offset: Offset(x, y),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.025,
              vertical: screenWidth * 0.01,
            ),
            decoration: BoxDecoration(
              color: Colors.greenAccent.shade700,
              borderRadius: BorderRadius.circular(screenWidth * 0.03),
            ),
            child: Text(
              "${(progress * 100).toInt()}%",
              style: TextStyle(
                color: Colors.white,
                fontSize: screenWidth * 0.03,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildContinuePractice(PracticeSection section, double screenWidth) {
  return GestureDetector(
    onTap: () => print("Continue Practice clicked"),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(screenWidth * 0.03),
      decoration: BoxDecoration(
        color: Colors.greenAccent.shade400,
        borderRadius: BorderRadius.circular(screenWidth * 0.03),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            section.title,
            style: GoogleFonts.aBeeZee(
              fontSize: screenWidth * 0.045,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildRecentScore(PracticeStats stats, double screenWidth) {
  return Container(
    padding: EdgeInsets.all(screenWidth * 0.04),
    decoration: BoxDecoration(
      color: const Color(0xFFffe6ff),
      borderRadius: BorderRadius.circular(screenWidth * 0.03),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Recent Score",
                style: GoogleFonts.aBeeZee(
                  fontSize: screenWidth * 0.04,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: screenWidth * 0.02),
              Text(
                "${stats.recentScore}%",
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
        
        SizedBox(
          height: screenWidth * 0.15,
          child: VerticalDivider(
            width: screenWidth * 0.08,
            thickness: 1,
            color: Colors.grey,
          ),
        ),
        
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Shipped Code!",
                style: GoogleFonts.aBeeZee(
                  fontSize: screenWidth * 0.04,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: screenWidth * 0.02),
              Text(
                "Data Science tutorial",
                style: TextStyle(
                  fontSize: screenWidth * 0.04,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildPracticeGrid(List<PracticeSection> sections, WidgetRef ref, double screenWidth) {
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: screenWidth * 0.03,
      mainAxisSpacing: screenWidth * 0.03,
      childAspectRatio: 0.85,
    ),
    itemCount: 2,
    itemBuilder: (context, index) {
      return _buildPracticeCard(context,sections[index], ref, screenWidth);
    },
  );
}

Widget _buildPracticeCard(BuildContext context, PracticeSection section, WidgetRef ref, double screenWidth) {
  return GestureDetector(
    // onTap: () {
    //   ref.read(sectionClickProvider.notifier).state = section.title;
    //   print("${section.title} clicked");
    // },

    onTap: () {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
    ),
    builder: (context) => _buildPracticeBottomSheet(context,section),
  );
},

    child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFFffe6ff),
        borderRadius: BorderRadius.circular(screenWidth * 0.03),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: screenWidth * 0.15,
              height: screenWidth * 0.15,
              child: Image.asset(section.iconPath),
            ),
            SizedBox(height: screenWidth * 0.03),
            Text(
              section.title,
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.045,
                fontWeight: FontWeight.bold,
                color: Colors.purpleAccent,
              ),
            ),
            SizedBox(height: screenWidth * 0.01),
            Text(
              section.subtitle,
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.035,
                color: Colors.grey[600],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    ),
  );
}


Widget _buildPracticeBottomSheet(BuildContext context, PracticeSection section) {
  final width = MediaQuery.of(context).size.width;

  // ✅ Yahan dynamic content ban raha hai
  final bool isPractice = section.title == "Practice";

  return Container(
    padding: EdgeInsets.symmetric(
      vertical: width * 0.06,
      horizontal: width * 0.05,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 15,
          offset: const Offset(0, -2),
        ),
      ],
    ),

    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // handle bar
        Container(
          width: 45,
          height: 5,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(height: width * 0.05),

        // ✅ Round Icon — Practice / Shipped Code ke hisab se change
        Container(
          padding: EdgeInsets.all(width * 0.04),
          decoration: BoxDecoration(
            color: isPractice ? Colors.orange.shade300 : Colors.blue.shade300,
            shape: BoxShape.circle,
          ),
          child: Icon(
            isPractice ? Icons.fitness_center : Icons.code,
            size: width * 0.06,
            color: Colors.white,
          ),
        ),

        SizedBox(height: width * 0.06),

        // ✅ Title change hoga
        Text(
          isPractice ? "See all practice sets" : "Ship your code here",
          style: GoogleFonts.aBeeZee(
            fontSize: width * 0.055,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        SizedBox(height: width * 0.02),

        // ✅ Subtitle change hoga
        Text(
          isPractice
              ? "We couldn’t find any practice for your courses.\nBrowse all practice to keep learning."
              : "You haven’t shipped any code yet.\nStart building to see progress here.",
          textAlign: TextAlign.center,
          style: GoogleFonts.aBeeZee(
            fontSize: width * 0.038,
            color: Colors.grey.shade700,
          ),
        ),

        SizedBox(height: width * 0.06),

        // ✅ Button text change hoga
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              isPractice ? Navigator.push(context, MaterialPageRoute(builder: (context)=>PracticeScreen())):Navigator.push(context, MaterialPageRoute(builder: (context)=>MentorPageGuidePage()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.greenAccent.shade700,
              padding: EdgeInsets.symmetric(vertical: width * 0.035),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              isPractice ? "All Practice" : "View Code",
              style: GoogleFonts.aBeeZee(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ),
        SizedBox(height: width * 0.099),
      ],
    ),
  );
}



Widget _buildReviewCard(WidgetRef ref, double screenWidth) {
  final reviewCard = ref.watch(reviewCardProvider);
  
  return GestureDetector(
    onTap: () {
      ref.read(sectionClickProvider.notifier).state = reviewCard.title;
      print("${reviewCard.title} clicked");
    },
    child: Container(
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: const Color(0xFFffe6ff),
        borderRadius: BorderRadius.circular(screenWidth * 0.03),
      ),
      child: Row(
        children: [
          SizedBox(
            width: screenWidth * 0.16,
            height: screenWidth * 0.16,
            child: Image.asset(reviewCard.iconPath),
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reviewCard.title,
                  style: GoogleFonts.aBeeZee(
                    fontSize: screenWidth * 0.045,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: screenWidth * 0.01),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.02,
                    vertical: screenWidth * 0.01,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent.shade700,
                    borderRadius: BorderRadius.circular(screenWidth * 0.02),
                  ),
                  child: Text(
                    "${reviewCard.stats.mistakesFound} issues",
                    style: GoogleFonts.aBeeZee(
                      color: Colors.black,
                      fontSize: screenWidth * 0.025,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: screenWidth * 0.01),
                Text(
                  reviewCard.subtitle,
                  style: GoogleFonts.aBeeZee(
                    fontSize: screenWidth * 0.035,
                    color: Colors.grey.shade800,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}}