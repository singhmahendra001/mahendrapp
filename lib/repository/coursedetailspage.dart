import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/course_model.dart';

class CourseDetailPage extends StatefulWidget {
  final String courseId;

  const CourseDetailPage({super.key, required this.courseId});

  @override
  _CourseDetailPageState createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> {
  late CourseDetailsModel _course;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCourseData();
  }

  void _loadCourseData() {
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _course = _getCourseData(widget.courseId);
        _isLoading = false;
      });
    });
  }

  CourseDetailsModel _getCourseData(String courseId) {
    return CourseDetailsModel(
      id: courseId,
      title: 'Full Stack Development Course',
      description:
          'Complete full stack development course with Flutter and Firebase',
      price: 45000.0,
      currency: '₹',
      duration: 'Oct 31/2025 to Fri 28/2026',
      validity: '1 year',
      features: [
        CourseFeature(
          title: 'Course Duration',
          icon: Icons.calendar_today,
          value: 'Oct 31/2025 to Fri 28/2026',
        ),
        CourseFeature(title: 'Validity', icon: Icons.timer, value: '1 year'),
        CourseFeature(title: 'Quiz / Assignments', icon: Icons.assignment),
        CourseFeature(title: 'Exam Guidance', icon: Icons.school),
        CourseFeature(title: 'Job Assistance', icon: Icons.work),
      ],
      skills: [
        'Part',
        'Flutter Framework',
        'API',
        'Models',
        'UI/UX',
        'Firebase',
        'MVVM Architecture',
      ],
      faqs: [
        FAQ(
          question: 'What is the mode of delivery for this program?',
          answer:
              'This program is delivered online with live sessions and recorded lectures.',
        ),
        FAQ(
          question: 'What kind of career support does the program provide?',
          answer:
              'We provide job assistance, resume building, and interview preparation.',
        ),
        FAQ(
          question: 'Will I receive a certificate upon completing the program?',
          answer:
              'Yes, you will receive a certificate upon successful completion.',
        ),
        FAQ(
          question: 'What is the refund policy of the program?',
          answer: 'We offer a 7-day refund policy from the date of enrollment.',
        ),
      ],
      instructors: [
        Instructor(
          name: 'John Doe',
          role: 'Senior Flutter Developer',
          experience: '5+ years experience',
          imageUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        ),
        Instructor(
          name: 'Jane Smith',
          role: 'Full Stack Developer',
          experience: '7+ years experience',
          imageUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
        ),
        Instructor(
          name: 'Mike Johnson',
          role: 'Mobile App Architect',
          experience: '8+ years experience',
          imageUrl: 'https://randomuser.me/api/portraits/men/2.jpg',
        ),
      ],
      hasCertificate: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: isSmallScreen ? 40 : 56,
        title: Text(
          _isLoading ? 'Loading...' : _course.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.red.shade100,
        foregroundColor: Colors.black,
        titleTextStyle: GoogleFonts.aBeeZee(
          fontSize: isSmallScreen ? 16 : 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share, color: Colors.green, size: isSmallScreen ? 20 : 24),
            onPressed: _isLoading ? null : _shareCourse,
            tooltip: 'Share Course',
          ),
        ],
      ),
      body: _isLoading
          ? _buildLoadingIndicator()
          : SafeArea(
              // ✅ Wrap entire body in SafeArea to handle notches and system UI
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Course Image
                          _buildCourseImage(isTablet),
                          
                          // Content with responsive padding
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmallScreen ? 12 : 16,
                              vertical: isSmallScreen ? 12 : 16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: isSmallScreen ? 12 : 20),
                                _buildAboutCourse(isSmallScreen),
                                SizedBox(height: isSmallScreen ? 16 : 24),
                                _buildSkillsSection(isSmallScreen),
                                SizedBox(height: isSmallScreen ? 16 : 24),
                                _buildFAQSection(isSmallScreen),
                                SizedBox(height: isSmallScreen ? 16 : 24),
                                _buildInstructorSection(isSmallScreen),
                                SizedBox(height: isSmallScreen ? 16 : 24),
                                _buildCertificateSection(isSmallScreen),
                                // Add extra space at the bottom for the fixed section
                                SizedBox(height: isSmallScreen ? 60 : 80),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Fixed bottom section - Now properly positioned
                  _buildBottomFixedSection(isSmallScreen, isTablet),
                ],
              ),
            ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading course details...'),
        ],
      ),
    );
  }

  Widget _buildCourseImage(bool isTablet) {
    return Container(
      width: double.infinity,
      height: isTablet ? 300 : 200,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Image.asset(
        'assets/images/Fullstackcourse1.png', 
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.image, size: 64, color: Colors.grey[600]);
        },
      ),
    );
  }

  Widget _buildAboutCourse(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About this course:',
          style: GoogleFonts.aBeeZee(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: isSmallScreen ? 12 : 16),
        ..._course.features.map((feature) => _buildInfoItem(feature, isSmallScreen)),
      ],
    );
  }

  Widget _buildInfoItem(CourseFeature feature, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 6 : 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: isSmallScreen ? 28 : 32,
            height: isSmallScreen ? 28 : 32,
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              feature.icon, 
              size: isSmallScreen ? 16 : 18, 
              color: Colors.green
            ),
          ),
          SizedBox(width: isSmallScreen ? 8 : 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature.title,
                  style: GoogleFonts.aBeeZee(
                    fontWeight: FontWeight.w500, 
                    fontSize: isSmallScreen ? 13 : 14
                  ),
                ),
                if (feature.value != null && feature.value!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      feature.value!,
                      style: TextStyle(
                        color: Colors.grey[800], 
                        fontSize: isSmallScreen ? 12 : 13
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills you gain:',
          style: GoogleFonts.aBeeZee(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: isSmallScreen ? 12 : 16),
        Wrap(
          spacing: isSmallScreen ? 8 : 12,
          runSpacing: isSmallScreen ? 6 : 8,
          children: _course.skills
              .map((skill) => _buildSkillChip(skill, isSmallScreen))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSkillChip(String skill, bool isSmallScreen) {
    return Chip(
      label: Text(
        skill, 
        style: TextStyle(fontSize: isSmallScreen ? 11 : 12)
      ),
      backgroundColor: Color(0xFFffb3ff),
      visualDensity: VisualDensity.compact,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
        side: BorderSide(
          color: Color(0xFFffb3ff),
          width: 1.2,
        ),
      ),
    );
  }

  Widget _buildFAQSection(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Frequently Asked Questions ?',
          style: GoogleFonts.aBeeZee(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: isSmallScreen ? 12 : 16),
        ..._course.faqs.map((faq) => _buildFAQItem(faq, isSmallScreen)),
      ],
    );
  }

  Widget _buildFAQItem(FAQ faq, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 6 : 8),
      child: ExpansionTile(
        tilePadding: EdgeInsets.symmetric(horizontal: 4),
        leading: Icon(Icons.help_outline, color: Colors.green, size: isSmallScreen ? 18 : 24),
        title: Text(
          faq.question, 
          style: GoogleFonts.aBeeZee(
            fontSize: isSmallScreen ? 13 : 14,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 12 : 16, 
              vertical: isSmallScreen ? 6 : 8
            ),
            child: Text(
              faq.answer, 
              style: GoogleFonts.aBeeZee(
                fontSize: isSmallScreen ? 11 : 12,
                fontWeight: FontWeight.normal,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructorSection(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Instructors :',
          style: GoogleFonts.aBeeZee(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: isSmallScreen ? 12 : 16),
        ..._course.instructors
            .map((instructor) => _buildInstructorCard(instructor, isSmallScreen))
            ,
      ],
    );
  }

  Widget _buildInstructorCard(Instructor instructor, bool isSmallScreen) {
    return Card(
      color: Color(0xFFffe6ff),
      margin: EdgeInsets.symmetric(vertical: isSmallScreen ? 6 : 8),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Circular instructor image
            Container(
              width: isSmallScreen ? 50 : 60,
              height: isSmallScreen ? 50 : 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[300],
                image: instructor.imageUrl != null
                    ? DecorationImage(
                        image: NetworkImage(instructor.imageUrl!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: instructor.imageUrl == null
                  ? Icon(
                      Icons.person, 
                      size: isSmallScreen ? 24 : 30, 
                      color: Colors.grey[600]
                    )
                  : null,
            ),
            SizedBox(width: isSmallScreen ? 12 : 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    instructor.name,
                    style: TextStyle(
                      fontSize: isSmallScreen ? 14 : 16, 
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    instructor.role,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: isSmallScreen ? 12 : 14,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    instructor.experience,
                    style: TextStyle(
                      color: Colors.grey[600], 
                      fontSize: isSmallScreen ? 11 : 12
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCertificateSection(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get a Certificate:',
          style: GoogleFonts.aBeeZee(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: isSmallScreen ? 12 : 16),
        Container(
          width: double.infinity,
          height: isSmallScreen ? 200 : 250,
          decoration: BoxDecoration(
            color: Color(0xFFffe6ff),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Image.asset(
            'assets/images/certificate.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.card_membership, size: 48, color: Colors.grey[600]),
                  SizedBox(height: 8),
                  Text('Certificate Image'),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBottomFixedSection(bool isSmallScreen, bool isTablet) {
    if (_isLoading) return SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 8 : 12,
        vertical: isSmallScreen ? 4 : 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(0),
          topRight: Radius.circular(0),
        ),
      ),
      child: SafeArea(
        // ✅ SafeArea only for bottom to handle system navigation bar
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_course.currency}${_course.price.toInt()}',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 20 : 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _buyNow,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 20 : 24,
                  vertical: isSmallScreen ? 10 : 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 2,
              ),
              child: Text(
                'BUY NOW',
                style: TextStyle(
                  fontSize: isSmallScreen ? 14 : 16, 
                  fontWeight: FontWeight.bold
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _shareCourse() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sharing course: ${_course.title}'))
    );
  }

  void _buyNow() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Purchase'),
        content: Text(
          'Do you want to purchase "${_course.title}" for ${_course.currency}${_course.price.toInt()}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Course purchased successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Confirm'),
          ),
        ],
      ),
    );
  }
}