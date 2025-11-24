import 'package:flutter/material.dart';
import 'package:mahendrapp/repository/doubtspage.dart';
import 'package:mahendrapp/repository/mentorguide.dart';

class MentorProfile extends StatefulWidget {
  final String userId; // Add userId parameter

  const MentorProfile({super.key, required this.userId});

  @override
  _MentorProfileState createState() => _MentorProfileState();
}

//-- about tab--
IconData _getIconForIndex(int index) {
  if (index == 0) return Icons.school;
  if (index == 1) return Icons.workspace_premium;
  if (index == 2) return Icons.emoji_events;
  return Icons.star;
}

Color _getColorForIndex(int index) {
  if (index == 0) return Colors.blue;
  if (index == 1) return Colors.green;
  if (index == 2) return Colors.orange;
  return Colors.purple;
}

//-------- services tab variables start ------
int _selectedServiceTab = 0;

// Text controller for chat input
final TextEditingController _messageController = TextEditingController();

// Dummy Data Lists - Add these to your state class
List<LiveClass> liveClasses = [
  LiveClass(
    title: "Flutter Basics Live",
    instructor: "John Doe",
    date: "Today, 3:00 PM",
    duration: "2 hours",
    price: "Free",
    students: 45,
    image:
        "https://images.unsplash.com/photo-1555066931-4365d14bab8c?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
  LiveClass(
    title: "Advanced Dart Programming",
    instructor: "Jane Smith",
    date: "Tomorrow, 2:00 PM",
    duration: "3 hours",
    price: "₹2009.99",
    students: 32,
    image:
        "https://images.unsplash.com/photo-1547658719-da2b51169166?ixlib=rb-4.0.3&auto=format&fit=crop&w=1964&q=80",
  ),
  LiveClass(
    title: "UI/UX Design Workshop",
    instructor: "Mike Johnson",
    date: "Dec 25, 11:00 AM",
    duration: "4 hours",
    price: "₹4009.99",
    students: 78,
    image:
        "https://images.unsplash.com/photo-1561070791-2526d30994b5?ixlib=rb-4.0.3&auto=format&fit=crop&w=2000&q=80",
  ),
];

List<Course> courses = [
  Course(
    title: "Complete Flutter Development",
    instructor: "John Doe",
    rating: 4.8,
    students: 1250,
    price: "₹7999.99",
    duration: "32 hours",
    lessons: 45,
    image:
        "https://images.unsplash.com/photo-1633356122544-f134324a6cee?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
  Course(
    title: "Dart Masterclass",
    instructor: "John Doe",
    rating: 4.9,
    students: 890,
    price: "₹5999.99",
    duration: "18 hours",
    lessons: 28,
    image:
        "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
  Course(
    title: "Firebase for Flutter",
    instructor: "John Doe",
    rating: 4.7,
    students: 670,
    price: "₹4099.99",
    duration: "15 hours",
    lessons: 22,
    image:
        "https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
  Course(
    title: "Complete Flutter Development",
    instructor: "John Doe",
    rating: 4.8,
    students: 1250,
    price: "₹7999.99",
    duration: "32 hours",
    lessons: 45,
    image:
        "https://images.unsplash.com/photo-1633356122544-f134324a6cee?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
  Course(
    title: "Dart Masterclass",
    instructor: "John Doe",
    rating: 4.9,
    students: 890,
    price: "₹5999.99",
    duration: "18 hours",
    lessons: 28,
    image:
        "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
  Course(
    title: "Firebase for Flutter",
    instructor: "John Doe",
    rating: 4.7,
    students: 670,
    price: "₹4099.99",
    duration: "15 hours",
    lessons: 22,
    image:
        "https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
  ),
];

// Chat messages list
List<ChatMessage> messages = [
  ChatMessage(
    text: "Hello! I have a doubt about Flutter widgets.",
    isMe: false,
    time: "10:00 AM",
  ),
  ChatMessage(
    text: "Hi! I'd be happy to help. What's your doubt?",
    isMe: true,
    time: "10:01 AM",
  ),
  ChatMessage(
    text:
        "I'm confused about the difference between Stateless and Stateful widgets.",
    isMe: false,
    time: "10:02 AM",
  ),
  ChatMessage(
    text:
        "Stateless widgets are immutable while Stateful widgets can change their state during runtime.",
    isMe: true,
    time: "10:03 AM",
  ),
];
//-------- services tab end ------

class _MentorProfileState extends State<MentorProfile>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late MentorUserModel user;
  bool _isLoading = true;

  //----- Navigate to doubtspage -----
  _navigateToDoubtsPage() {
    // Pehle current tab ko update karo
    setState(() {
      _selectedServiceTab = 2; // Doubts tab ka index
    });

    // Phir navigate karo
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => DoubtsPage()),
    // );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DoubtsPage()),
    ).then((value) {
      // Jab DoubtsPage se wapas aayein tab kisi aur tab par switch karo
      setState(() {
        _selectedServiceTab = 1; // Live Classes tab par switch karo
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initializeUserData();
  }

  void _initializeUserData() {
    // Simulate API call with userId
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        user = UserRepository.getUserById(widget.userId);
        _isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }


// -- new responsive start code---
// Add these responsive helper methods at the top of your state class
double get _screenWidth => MediaQuery.of(context).size.width;
double get _screenHeight => MediaQuery.of(context).size.height;
bool get _isMobile => _screenWidth < 600;
bool get _isTablet => _screenWidth >= 600 && _screenWidth < 1200;
bool get _isDesktop => _screenWidth >= 1200;

double get _responsivePadding => _isMobile ? 16.0 : _isTablet ? 24.0 : 32.0;
double get _responsiveIconSize => _isMobile ? 24.0 : _isTablet ? 28.0 : 32.0;
double get _responsiveTitleSize => _isMobile ? 20.0 : _isTablet ? 24.0 : 28.0;
double get _responsiveSubtitleSize => _isMobile ? 14.0 : _isTablet ? 16.0 : 18.0;

@override
Widget build(BuildContext context) {
  return Scaffold(
    body: _isLoading
        ? Center(
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[700]!),
            ),
          )
        : _buildMainContent(),
    // floatingActionButton: _buildResponsiveFAB(),
  );
}

Widget _buildResponsiveFAB() {
  final fabSize = _isMobile ? 110.0 : _isTablet ? 130.0 : 150.0;
  final fabHeight = _isMobile ? 40.0 : _isTablet ? 45.0 : 50.0;
  final fontSize = _isMobile ? 14.0 : _isTablet ? 15.0 : 16.0;

  return Container(
    margin: EdgeInsets.only(
      bottom: _isMobile ? 16.0 : 24.0,
      right: _isMobile ? 16.0 : 24.0,
    ),
    height: fabHeight,
    width: fabSize,
    child: FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MentorPageGuidePage()),
        );
      },
      elevation: 4.0,
      backgroundColor: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFA020F0),
              Color(0xFFE040FB),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
         
        ),
        child: Center(
          child: Text(
            'Be Mentor',
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    ),
  );
}

Widget _buildMainContent() {
  return Column(
    children: [
      // Profile Header
      _buildProfileHeader(),
      
      // Tabs and Content
      Expanded(
            
        child:SafeArea(
          top: false,
          bottom: true,
          child: DefaultTabController(
            length: 3,
            child: Column(
              children: [
                // Sticky Tab Bar
                Material(
                  elevation: 2,
                  child: Container(
                    width: double.infinity,
                    constraints: BoxConstraints(
                      minHeight: _isMobile ? 48.0 : 56.0,
                    ),
                    child: TabBar(
                      controller: _tabController,
                      labelColor: Colors.blue[700],
                      unselectedLabelColor: Colors.grey[600],
                      indicatorColor: Colors.blue[700],
                      indicatorWeight: 3,
                      indicatorSize: TabBarIndicatorSize.label,
                      labelStyle: TextStyle(
                        fontSize: _isMobile ? 14.0 : 16.0,
                        fontWeight: FontWeight.w600,
                      ),
                      unselectedLabelStyle: TextStyle(
                        fontSize: _isMobile ? 14.0 : 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                      tabs: [
                        Tab(text: 'About'),
                        Tab(text: 'Services'),
                        Tab(text: 'Reviews'),
                      ],
                    ),
                  ),
                ),
                
                // Tab Content
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildAboutTab(),
                      _buildServicesTab(),
                      _buildReviewsTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}

Widget _buildProfileHeader() {
  final headerHeight = _isMobile ? 0.34 : _isTablet ? 0.30 : 0.28;
  final backgroundHeight = _isMobile ? 0.28 : _isTablet ? 0.25 : 0.22;
  final profileImageSize = _isMobile ? 120.0 : _isTablet ? 140.0 : 160.0;
  final whiteCardHeight = _isMobile ? 160.0 : _isTablet ? 180.0 : 200.0;

  return SizedBox(
    height: _screenHeight * headerHeight,
    child: Stack(
      children: [
        // Background Image
        Container(
          height: _screenHeight * backgroundHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(user.backgroundImage),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Back Button
        Positioned(
          top: MediaQuery.of(context).padding.top + (_isMobile ? 2.0 : 4.0),
          right: _isMobile ? 12.0 : 20.0,
           child: Container(
            decoration: BoxDecoration(
              // color: Colors.white.withOpacity(0.9),
              // shape: BoxShape.circle,
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.black12,
              //     blurRadius: 4,
              //     offset: Offset(0, 2),
              //   ),
              // ],
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Colors.black,
                size: _responsiveIconSize - 1,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),

        // Profile Content
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: SizedBox(
            height: _screenHeight * backgroundHeight,
            child: Stack(
              alignment: Alignment.topLeft,
              children: [
                // Background White Card
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: whiteCardHeight,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(_isMobile ? 20.0 : 30.0),
                        topRight: Radius.circular(_isMobile ? 20.0 : 30.0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 15,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                ),

                // Profile Image + Username + Details
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: _isMobile ? 20.0 : 30.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Profile Image
                        Container(
                          width: profileImageSize,
                          height: profileImageSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: _isMobile ? 4.0 : 5.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.grey[300],
                            backgroundImage: Image.asset(user.profileImage).image,
                          ),
                        ),

                        SizedBox(height: _isMobile ? 8.0 : 12.0),

                        // Username and Details
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: _responsivePadding,
                          ),
                          child: Column(
                            children: [
                              Text(
                                user.name,
                                style: TextStyle(
                                  fontSize: _isMobile ? 18.0 : _isTablet ? 22.0 : 24.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: _isMobile ? 2.0 : 4.0),
                              Text(
                                user.post,
                                style: TextStyle(
                                  fontSize: _isMobile ? 14.0 : _isTablet ? 16.0 : 18.0,
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: _isMobile ? 1.0 : 2.0),
                              Text(
                                user.company,
                                style: TextStyle(
                                  fontSize: _isMobile ? 12.0 : 14.0,
                                  color: Colors.grey[600],
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildAboutTab() {
  return SingleChildScrollView(
    physics: BouncingScrollPhysics(),
    padding: EdgeInsets.all(_responsivePadding),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About Me",
          style: TextStyle(
            fontSize: _responsiveTitleSize - 4,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: _isMobile ? 12.0 : 16.0),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(_isMobile ? 16.0 : 20.0),
          decoration: BoxDecoration(
            color: Color(0xFFf9e6ff),
            borderRadius: BorderRadius.circular(_isMobile ? 12.0 : 16.0),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Text(
            user.about,
            style: TextStyle(
              fontSize: _isMobile ? 14.0 : 16.0,
              height: 1.6,
              color: Colors.grey[700],
            ),
            textAlign: TextAlign.justify,
          ),
        ),
        SizedBox(height: _isMobile ? 20.0 : 24.0),

        // Education and Achievements Section
        Text(
          "Education and Achievements",
          style: TextStyle(
            fontSize: _responsiveTitleSize - 6,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: _isMobile ? 12.0 : 16.0),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(_isMobile ? 16.0 : 20.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(_isMobile ? 12.0 : 16.0),
            border: Border.all(color: Colors.grey[200]!),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: user.educationAchievements
                .asMap()
                .entries
                .map(
                  (entry) => Padding(
                    padding: EdgeInsets.only(bottom: _isMobile ? 12.0 : 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          _getIconForIndex(entry.key),
                          size: _isMobile ? 18.0 : 20.0,
                          color: _getColorForIndex(entry.key),
                        ),
                        SizedBox(width: _isMobile ? 8.0 : 12.0),
                        Expanded(
                          child: Text(
                            "• ${entry.value}",
                            style: TextStyle(
                              fontSize: _isMobile ? 13.0 : 15.0,
                              height: 1.5,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        SizedBox(height: _isMobile ? 20.0 : 24.0),

        // Skills & Expertise
        Text(
          "Skills & Expertise",
          style: TextStyle(
            fontSize: _responsiveTitleSize - 6,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: _isMobile ? 12.0 : 16.0),
        Wrap(
          spacing: _isMobile ? 8.0 : 12.0,
          runSpacing: _isMobile ? 8.0 : 12.0,
          children: user.skills
              .map((skill) => _buildSkillChip(skill))
              .toList(),
        ),
        SizedBox(height: _isMobile ? 20.0 : 24.0),
      ],
    ),
  );
}

Widget _buildSkillChip(String skill) {
  final chipFontSize = _isMobile ? 12.0 : _isTablet ? 13.0 : 14.0;
  
  return Chip(
    label: Text(
      skill,
      style: TextStyle(
        color: Colors.white,
        fontSize: chipFontSize,
        fontWeight: FontWeight.w500,
      ),
    ),
    backgroundColor: Colors.green,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}

Widget _buildServicesTab() {
  return Column(
    
    children: [
      // Tab Buttons
      Align(
        alignment: Alignment.topLeft,
        child: Container(
          width: _isMobile ? 300.0 : _isTablet ? 400.0 : 500.0,
          height: _isMobile ? 45.0 : 50.0,
          margin: EdgeInsets.all(_responsivePadding),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              Expanded(child: _buildServiceTabButton("Live Classes", 0)),
              Expanded(child: _buildServiceTabButton("Courses", 1)),
              Expanded(child: _buildServiceTabButton("Doubts ?", 2)),
            ],
          ),
        ),
      ),

      // Tab Content
      Expanded(
        child: IndexedStack(
          index: _selectedServiceTab,
          children: [
            _buildLiveClassesTab(),
            _buildCoursesTab(),
          ],
        ),
      ),
    ],
  );
}

Widget _buildServiceTabButton(String title, int index) {
  final buttonFontSize = _isMobile ? 14.0 : _isTablet ? 15.0 : 16.0;
  
  return GestureDetector(
    onTap: () {
      if (index == 2) {
        _navigateToDoubtsPage();
        return;
      }
      setState(() {
        _selectedServiceTab = index;
      });
    },
    child: Container(
      margin: EdgeInsets.all(_isMobile ? 4.0 : 6.0),
      decoration: BoxDecoration(
        color: _selectedServiceTab == index ? Colors.green : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: _selectedServiceTab == index ? [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ] : null,
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: _selectedServiceTab == index ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: buttonFontSize,
          ),
        ),
      ),
    ),
  );
}

Widget _buildLiveClassesTab() {
  final cardPadding = _isMobile ? 8.0 : 16.0;
  
  return ListView.builder(
    physics: BouncingScrollPhysics(),
    padding: EdgeInsets.all(cardPadding),
    itemCount: liveClasses.length,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: cardPadding),
        child: _buildLiveClassCard(liveClasses[index]),
      );
    },
  );
}

Widget _buildLiveClassCard(LiveClass liveClass) {
  final imageHeight = _isMobile ? 120.0 : _isTablet ? 140.0 : 160.0;
  final titleSize = _isMobile ? 16.0 : _isTablet ? 18.0 : 20.0;
  final contentPadding = _isMobile ? 12.0 : 16.0;

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Color(0xFFf9e6ff),
      borderRadius: BorderRadius.circular(_isMobile ? 12.0 : 16.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: imageHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_isMobile ? 12.0 : 16.0),
              topRight: Radius.circular(_isMobile ? 12.0 : 16.0),
            ),
            image: DecorationImage(
              image: NetworkImage(liveClass.image),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: contentPadding / 2,
                right: contentPadding / 2,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: _isMobile ? 8.0 : 12.0,
                    vertical: _isMobile ? 4.0 : 6.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "LIVE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: _isMobile ? 10.0 : 12.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(contentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                liveClass.title,
                style: TextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: _isMobile ? 6.0 : 8.0),
              _buildInfoRow(Icons.person, liveClass.instructor),
              SizedBox(height: _isMobile ? 6.0 : 8.0),
              Row(
                children: [
                  _buildInfoRow(Icons.schedule, liveClass.date, flex: 1),
                  SizedBox(width: _isMobile ? 12.0 : 16.0),
                  _buildInfoRow(Icons.timer, liveClass.duration, flex: 1),
                ],
              ),
              SizedBox(height: _isMobile ? 6.0 : 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    liveClass.price,
                    style: TextStyle(
                      fontSize: _isMobile ? 16.0 : 18.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  _buildInfoRow(Icons.people, "${liveClass.students} students"),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildInfoRow(IconData icon, String text, {int flex = 0}) {
  final iconSize = _isMobile ? 14.0 : 16.0;
  final fontSize = _isMobile ? 12.0 : 14.0;
  
  Widget row = Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: iconSize, color: Colors.black54),
      SizedBox(width: 4),
      Flexible(
        child: Text(
          text,
          style: TextStyle(fontSize: fontSize, color: Colors.black54),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
  
  return flex > 0 ? Expanded(flex: flex, child: row) : row;
}

Widget _buildCoursesTab() {
  final padding = _isMobile ? 12.0 : 16.0;
  
  return ListView.builder(
    physics: BouncingScrollPhysics(),
    padding: EdgeInsets.all(padding),
    itemCount: courses.length,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: padding),
        child: _buildCourseCard(courses[index]),
      );
    },
  );
}

Widget _buildCourseCard(Course course) {
  final imageSize = _isMobile ? 80.0 : _isTablet ? 100.0 : 120.0;
  final titleSize = _isMobile ? 14.0 : _isTablet ? 16.0 : 18.0;
  final padding = _isMobile ? 12.0 : 16.0;

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Color(0xFFf9e6ff),
      borderRadius: BorderRadius.circular(_isMobile ? 12.0 : 16.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: imageSize,
          height: imageSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_isMobile ? 12.0 : 16.0),
              bottomLeft: Radius.circular(_isMobile ? 12.0 : 16.0),
            ),
            image: DecorationImage(
              image: NetworkImage(course.image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: _isMobile ? 4.0 : 6.0),
                Text(
                  "By ${course.instructor}",
                  style: TextStyle(
                    fontSize: _isMobile ? 11.0 : 13.0,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: _isMobile ? 6.0 : 8.0),
                Row(
                  children: [
                    _buildInfoRow(Icons.star, course.rating.toString()),
                    SizedBox(width: _isMobile ? 8.0 : 12.0),
                    _buildInfoRow(Icons.people, "${course.students} students"),
                  ],
                ),
                SizedBox(height: _isMobile ? 6.0 : 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      course.price,
                      style: TextStyle(
                        fontSize: _isMobile ? 14.0 : 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      "${course.lessons} lessons",
                      style: TextStyle(
                        fontSize: _isMobile ? 11.0 : 13.0,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildReviewsTab() {
  return ListView.builder(
    physics: BouncingScrollPhysics(),
    padding: EdgeInsets.all(_responsivePadding),
    itemCount: user.reviews.length,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: _isMobile ? 12.0 : 16.0),
        child: _buildReviewCard(user.reviews[index]),
      );
    },
  );
}

Widget _buildReviewCard(Review review) {
  final padding = _isMobile ? 12.0 : 16.0;
  final titleSize = _isMobile ? 14.0 : 16.0;
  final contentSize = _isMobile ? 12.0 : 14.0;

  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(_isMobile ? 12.0 : 16.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Padding(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  review.reviewerName,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: _isMobile ? 14.0 : 16.0),
                  SizedBox(width: 4),
                  Text(
                    review.rating.toString(),
                    style: TextStyle(
                      fontSize: contentSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber[800],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: _isMobile ? 4.0 : 6.0),
          Text(
            review.date,
            style: TextStyle(
              fontSize: _isMobile ? 11.0 : 13.0,
              color: Colors.grey[500],
            ),
          ),
          SizedBox(height: _isMobile ? 6.0 : 8.0),
          Text(
            review.review,
            style: TextStyle(
              fontSize: contentSize,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
        ],
      ),
    ),
  );


}
}

// Updated UserModel with ID
class MentorUserModel {
  final String id;
  final String name;
  final String post;
  final String company;
  final String about;
  final List<String> skills;
  List<String> educationAchievements;
  final List<Service> services;
  final List<Review> reviews;
  final String backgroundImage;
  final String profileImage;

  MentorUserModel({
    required this.id,
    required this.name,
    required this.post,
    required this.company,
    required this.about,
    required this.skills,
    required this.educationAchievements,
    required this.services,
    required this.reviews,
    required this.backgroundImage,
    required this.profileImage,
  });
}

class Service {
  final String title;
  final String description;
  final String icon;

  Service({required this.title, required this.description, required this.icon});
}

class Review {
  final String reviewerName;
  final String review;
  final double rating;
  final String date;

  Review({
    required this.reviewerName,
    required this.review,
    required this.rating,
    required this.date,
  });
}

// User Repository to get user by ID
class UserRepository {
  static final Map<String, MentorUserModel> _users = {
    '1': MentorUserModel(
      id: '1',
      name: "Vedansh dubey",
      post: "Senior Flutter Developer",
      company: "Tech Solutions Inc.",
      about:
          "Experienced software developer with 5+ years in mobile and web development. Passionate about creating efficient and scalable solutions. Specialized in Flutter, Dart, and modern web technologies.",
      skills: [
        "Flutter",
        "Dart",
        "Firebase",
        "UI/UX Design",
        "REST APIs",
        "Git",
        "JavaScript",
      ],
      educationAchievements: [
        "Bachelor of Technology in Computer Science - ABC University (2020-2024)",
        "Certified Flutter Developer - Google Developers",
        "Winner of National Coding Competition 2023",
        "Published research paper on Mobile App Development",
        "Dean's List for Academic Excellence 2022",
      ],
      backgroundImage:
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
      // profileImage: "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
      profileImage: 'assets/images/micheal.png',
      services: [
        Service(
          title: "Mobile App Development",
          description:
              "Building cross-platform mobile applications using Flutter and React Native",
          icon: "📱",
        ),
        Service(
          title: "Web Development",
          description:
              "Creating responsive web applications with modern frameworks",
          icon: "🌐",
        ),
        Service(
          title: "UI/UX Design",
          description:
              "Designing user-friendly interfaces with focus on user experience",
          icon: "🎨",
        ),
      ],
      reviews: [
        Review(
          reviewerName: "Alice Johnson",
          review:
              "Excellent work! Delivered the project on time with great quality. The attention to detail was impressive.",
          rating: 4.8,
          date: "2024-01-15",
        ),
        Review(
          reviewerName: "Bob Smith",
          review:
              "Very professional and skilled developer. Highly recommended! Will definitely work with again.",
          rating: 5.0,
          date: "2024-01-10",
        ),
        Review(
          reviewerName: "Alice Johnson",
          review:
              "Excellent work! Delivered the project on time with great quality. The attention to detail was impressive.",
          rating: 4.8,
          date: "2024-01-15",
        ),
        Review(
          reviewerName: "Bob Smith",
          review:
              "Very professional and skilled developer. Highly recommended! Will definitely work with again.",
          rating: 5.0,
          date: "2024-01-10",
        ),
        Review(
          reviewerName: "Alice Johnson",
          review:
              "Excellent work! Delivered the project on time with great quality. The attention to detail was impressive.",
          rating: 4.8,
          date: "2024-01-15",
        ),
        Review(
          reviewerName: "Bob Smith",
          review:
              "Very professional and skilled developer. Highly recommended! Will definitely work with again.",
          rating: 5.0,
          date: "2024-01-10",
        ),
      ],
    ),
    '2': MentorUserModel(
      id: '2',
      name: "Ritika Borkan",
      post: "UI/UX Designer",
      company: "Creative Designs Ltd.",
      about:
          "Creative UI/UX designer with 4 years of experience in creating beautiful and functional designs.",
      skills: ["Figma", "Adobe XD", "UI Design", "UX Research", "Prototyping"],
      educationAchievements: [
        "Bachelor of Technology in Computer Science - ABC University (2020-2024)",
        "Certified Flutter Developer - Google Developers",
        "Winner of National Coding Competition 2023",
        "Published research paper on Mobile App Development",
        "Dean's List for Academic Excellence 2022",
      ],
      backgroundImage:
          "https://images.unsplash.com/photo-1558655146-9f40138edfeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
      // profileImage: "https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80",
      profileImage: 'assets/images/emily.png',
      services: [
        Service(
          title: "UI Design",
          description: "Creating beautiful and intuitive user interfaces",
          icon: "🎨",
        ),
        Service(
          title: "UX Research",
          description: "User research and usability testing",
          icon: "🔍",
        ),
      ],
      reviews: [
        Review(
          reviewerName: "Mike Wilson",
          review: "Amazing designer! Transformed our app completely.",
          rating: 4.9,
          date: "2024-01-20",
        ),
      ],
    ),
  };

  static MentorUserModel getUserById(String id) {
    return _users[id] ?? _users['1']!; // Fallback to user 1 if not found
  }
}

//---services models for live classes, courses, chat messages

// Data Models
class LiveClass {
  final String title;
  final String instructor;
  final String date;
  final String duration;
  final String price;
  final int students;
  final String image;

  LiveClass({
    required this.title,
    required this.instructor,
    required this.date,
    required this.duration,
    required this.price,
    required this.students,
    required this.image,
  });
}

class Course {
  final String title;
  final String instructor;
  final double rating;
  final int students;
  final String price;
  final String duration;
  final int lessons;
  final String image;

  Course({
    required this.title,
    required this.instructor,
    required this.rating,
    required this.students,
    required this.price,
    required this.duration,
    required this.lessons,
    required this.image,
  });
}

class ChatMessage {
  final String text;
  final bool isMe;
  final String time;

  ChatMessage({required this.text, required this.isMe, required this.time});
}
