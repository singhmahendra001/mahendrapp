import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mahendrapp/model/course_model.dart';
import 'package:mahendrapp/model/mentorsUserModel.dart';
import 'package:mahendrapp/repository/mentorprofile.dart' hide Course;
import 'package:mahendrapp/repository/coursedetailspage.dart';
import 'package:mahendrapp/repository/studentprofilescreen.dart';

class Myhome extends StatefulWidget {
  const Myhome({super.key});

  @override
  State<Myhome> createState() => _MyhomeState();
}

class _MyhomeState extends State<Myhome> {
  //--- Search bar controller ---
  
  late double _screenWidth;
  late double _screenHeight;
  late bool _isTablet;
  late bool _isMobile;
  double get _responsiveHorizontalPadding => _isTablet
      ? _screenWidth * 0.05
      : (_screenWidth * 0.04).clamp(16.0, double.infinity);

  double get _responsiveIconSize =>
      _isTablet ? _screenWidth * 0.03 : _screenWidth * 0.045;

  double get _responsiveSubtitleSize => _isTablet ? 16.0 : 14.0;
  // Scroll-based state values
  bool _isSearchBarPinned = false;
  double _searchBarIconOpacity = 0.0;
  double _shrinkFactor = 0.0;
  double _offset = 0.0;

  // Getters for responsive values
  double get _horizontalPadding => _isTablet
      ? _screenWidth * 0.05
      : (_screenWidth * 0.04).clamp(16.0, double.infinity);
  double get _pinnedBarHeight => _isMobile
      ? 70.0
      : _isTablet
      ? 80.0
      : 90.0;
  double get _searchBarHeight => _isMobile
      ? 50.0
      : _isTablet
      ? 55.0
      : 60.0;
  double get _iconSize =>
      _isTablet ? _screenWidth * 0.03 : _screenWidth * 0.045;
  double get _fontSize => _isTablet ? 16.0 : 14.0;
  double get _avatarRadius => _isMobile
      ? 18.0
      : _isTablet
      ? 20.0
      : 22.0;

  // Dynamic calculations
  double get _searchTop => (190 - _offset).clamp(0.0, 190.0);
  double get _searchBarWidth => _screenWidth * 0.8;
  Color get _searchBarBackgroundColor => _isSearchBarPinned
      ? Colors.white.withOpacity(0.95)
      : Colors.white.withOpacity(0.5 + (_offset / 300).clamp(0.0, 0.5));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize screen dimensions
    _screenWidth = MediaQuery.of(context).size.width;
    _screenHeight = MediaQuery.of(context).size.height;
    _isTablet = _screenWidth > 600;
    _isMobile = !_isTablet;
  }

  void _handleScroll() {
    setState(() {
      _offset = _scrollController.offset;
      _isSearchBarPinned = _offset >= 160;
      _searchBarIconOpacity = (_offset / 50).clamp(0.0, 1.0);
      _shrinkFactor = ((_offset - 30) / 50).clamp(0.0, 1.0);
    });
  }

  //--- Search bar controller end ---

  TextEditingController searchController = TextEditingController();

  //--Success story data ----
  final PageController _successStoryPageController = PageController(
    viewportFraction: 0.7,
    initialPage: 1,
  );

  int _currentSucessPage = 1;

  final List<SuccessStory> successStories = [
    SuccessStory(
      id: '1',
      name: 'John Doe',
      details:
          'Placed at Google as Senior Product Manager. Cracked FAANG interview with 5 offers in hand, chose Meta with 3.5x salary hike. Placed at Google as Senior Product Manager with 3.5x salary hike.',
      imageUrl: 'assets/images/emily.png',
      company: 'Google',
      position: 'Senior Product Manager',
    ),
    SuccessStory(
      id: '2',
      name: 'Sarah Smith',
      details: 'Cracked FAANG interview with 5 offers in hand, chose Meta.',
      imageUrl: 'assets/images/micheal.png',
      company: 'Meta',
      position: 'Product Designer',
    ),
    SuccessStory(
      id: '3',
      name: 'Mike Johnson',
      details: 'From startup to Microsoft with 4x package improvement.',
      imageUrl: 'assets/images/emily.png',
      company: 'Microsoft',
      position: 'Lead Engineer',
    ),
    SuccessStory(
      id: '4',
      name: 'Emily Brown',
      details: 'Transitioned from non-tech to Amazon Product Manager role.',
      imageUrl: 'assets/images/emily.png',
      company: 'Amazon',
      position: 'Product Manager',
    ),
    SuccessStory(
      id: '5',
      name: 'David Wilson',
      details: 'Got promoted to Director level at Uber within 2 years.',
      imageUrl: 'assets/images/david.png',
      company: 'Uber',
      position: 'Director of Product',
    ),
  ];

  // @override
  // void initState() {
  //   super.initState();
  //   _successStoryPageController.addListener(() {
  //     setState(() {
  //       _currentSucessPage = _successStoryPageController.page!.round();
  //     });
  //   });
  // }

  // @override
  // void dispose() {
  //   _successStoryPageController.dispose();
  //   super.dispose();

  List<Course> courses = [
    Course(
      id: 'course1',
      title: "Full Stack Development",
      subtitle: "Offline Batch",
      batchType: "FULL STACK DEVELOPMENT WITH AI OFFLINE COURSE",
      status: "New",
      price: "₹6,999/-",
      language: "English",
      category: "Software Development",
      startDate: "18 Jul 2025",
      endDate: "11 Jun 2027",
      imageUrl: "assets/images/fullstackimage.png", // Add your image path
    ),
    Course(
      id: 'course2',
      title: "Flutter Development",
      subtitle: "Offline Batch",
      batchType: "FLUTTER DEVELOPMENT WITH AI OFFLINE COURSE",
      status: "New",
      price: "₹6,999/-",
      language: "English",
      category: "Software Development",
      startDate: "18 Jul 2025",
      endDate: "11 Jun 2027",
      imageUrl: "assets/images/fullstackimage.png", // Add your image path
    ),
    // Add more courses as needed
  ];

  // 🔹 Course list
  final List<CourseModel> coursesb = [
    CourseModel(
      imageUrl: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
      title: 'Iconic Brazil',
      days: '8 days',
      price: '\$659/person',
      rating: '4.6',
      reviews: '56 reviews',
    ),
    CourseModel(
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
      title: 'Beach Paradise',
      days: '6 days',
      price: '\$720/person',
      rating: '4.8',
      reviews: '48 reviews',
    ),
    CourseModel(
      imageUrl: 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
      title: 'Rio Discovery',
      days: '5 days',
      price: '\$499/person',
      rating: '4.5',
      reviews: '37 reviews',
    ),
  ];

  // 🔹 Event list
  final List<Event> events = [
    Event(
      title: "Tech Conference 2024",
      subtitle: "Annual Technology Summit",
      imageUrl: "assets/images/event1.png",
      date: "Dec 15, 2024",
      location: "Convention Center",
    ),
    Event(
      title: "AI & ML Workshop",
      subtitle: "Hands-on Learning Experience",
      imageUrl: "assets/images/event3.png",
      date: "Feb 10, 2025",
      location: "Tech Institute",
    ),
    Event(
      title: "Startup Pitch Competition",
      subtitle: "Innovate and Win Prizes",
      imageUrl: "assets/images/event2.png",
      date: "Jan 20, 2025",
      location: "Business Hub",
    ),
    Event(
      title: "AI & ML Workshop",
      subtitle: "Hands-on Learning Experience",
      imageUrl: "assets/images/event3.png",
      date: "Feb 10, 2025",
      location: "Tech Institute",
    ),
    Event(
      title: "Startup Pitch Competition",
      subtitle: "Innovate and Win Prizes",
      imageUrl: "assets/images/event2.png",
      date: "Jan 20, 2025",
      location: "Business Hub",
    ),
  ];

 

  // ---- search bar function
  late PageController _pageController;
  int _currentPage = 0;
  late Timer _timer;
  double offset = 0.0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    //--- Scroll Listener ---
    _scrollController.addListener(() {
      setState(() {
        offset = _scrollController.offset;
      });
    });

    //-- Page Controller and Auto-scroll Timer --
    _pageController = PageController(viewportFraction: 1.0);

    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < events.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });

    //--sucessstorycontroller
    _successStoryPageController.addListener(() {
      setState(() {
        _currentSucessPage = _successStoryPageController.page!.round();
      });
    });
  }

  //--- sucess story -- function
  // @override
  // void initState() {
  //   super.initState();
  // _successStoryPageController.addListener(() {
  //   setState(() {
  //     _currentSucessPage = _successStoryPageController.page!.round();
  //   });
  // });
  // }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    _scrollController.dispose();
    searchController.dispose();
    _successStoryPageController.dispose();

    super.dispose();
  }

  @override
    Widget build(BuildContext context) {
      // 🔹 Scroll-based animation values
      double searchTop = (190 - offset).clamp(0, 190);
      double headerIconOpacity = 1.0 - (offset / 50).clamp(0.0, 1.0);
      double searchBarIconOpacity = (offset / 50).clamp(0.0, 1.0);
      // 🔹 Background color animation based on scroll
      bool isSearchBarPinned = offset >= 160; // when search bar stops at top
      Color searchBarBackgroundColor = isSearchBarPinned
          ? Colors.white.withOpacity(0.95)
          : Colors.white.withOpacity(0.5 + (offset / 300).clamp(0.0, 0.5));
      Color iconsBackgroundColor = isSearchBarPinned
          ? Colors.white
          : Colors.white.withOpacity(0.8);
      // 🔹 Search bar width calculation
      double totalWidth = MediaQuery.of(context).size.width;
      double horizontalPadding = 32; // 16 left + 16 right
      double iconSpace = 80; // Space for icons when shown
      // Smooth animation factor - starts shrinking only after 30px scroll
      double shrinkFactor = ((offset - 30) / 50).clamp(0.0, 1.0);
      // Initial full width, then gradually shrink to make space for icons
      double searchBarWidth =
          totalWidth - horizontalPadding - (iconSpace * shrinkFactor);
      bool showHeaderBackground = offset >= 170;
     return Scaffold(
    backgroundColor: Colors.grey[100],
    appBar: PreferredSize(
      preferredSize: const Size.fromHeight(0.0),
      child: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
      ),
    ),
    body: MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;
          final w = constraints.maxWidth;
          final headerHeight = h * 0.28;
          final searchBarHeight = h * 0.055;
          final pinnedBarHeight = h * 0.06;
          final fabSize = w * 0.18;
          final fabTop = h * 0.78;
          final fabLeft = w * 0.75;
          return Stack(
            children: [
              ClipRRect(
                child: Image.asset(
                  'assets/images/shikshart.jpg',
                  height: headerHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                top: 0,
                left: 0,
                right: 0,
                height: showHeaderBackground ? h * 0.09 : 0,
                child: AnimatedOpacity(
                  opacity: showHeaderBackground ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: h * 0.025, right: w * 0.04),
                        child: CircleAvatar(
                          radius: w * 0.035,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.notification_add, size: w * 0.035),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: h * 0.025, right: w * 0.04),
                        child: CircleAvatar(
                          radius: w * 0.035,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person, size: w * 0.035),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ListView(
                controller: _scrollController,
                children: [
                  SizedBox(height: headerHeight - h * 0.02),
                  SafeArea(child: _buildBody()),
                ],
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                top: isSearchBarPinned ? 0 : -pinnedBarHeight,
                left: 0,
                right: 0,
                height: pinnedBarHeight,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: isSearchBarPinned ? 1 : 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: searchTop,
                left: w * 0.04 < 16.0 ? 16.0 : w * 0.04,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOutCubic,
                      width: (() {
                        final double minW = w * 0.65;
                        final double maxW = w * 0.92;
                        double base = (searchBarWidth > 0)
                            ? searchBarWidth
                            : w * 0.80;
                        return base.clamp(minW, maxW);
                      })(),
                      child: Container(
                        height: searchBarHeight,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(h * 0.03),
                          color: searchBarBackgroundColor,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: w * 0.04),
                            Icon(Icons.search, color: Colors.grey, size: w * 0.05),
                            SizedBox(width: w * 0.03),
                            Expanded(
                              child: TextField(
                                controller: searchController,
                                style: TextStyle(fontSize: w * 0.04),
                                decoration: const InputDecoration(
                                  hintText: 'Search destinations...',
                                  hintStyle: TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.mic, color: Colors.grey, size: w * 0.05),
                              onPressed: () {},
                            ),
                            SizedBox(width: w * 0.02),
                          ],
                        ),
                      ),
                    ),
                    AnimatedOpacity(
                      opacity: searchBarIconOpacity,
                      duration: const Duration(milliseconds: 300),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        margin: EdgeInsets.only(left: 8 * shrinkFactor),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: w * 0.045,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.notification_add,
                                  size: w * 0.04, color: Colors.black),
                            ),
                            SizedBox(width: w * 0.02),
                            CircleAvatar(
                              radius: w * 0.045,
                              backgroundColor: Colors.white,
                              // child: Icon(Icons.person,
                              //     size: w * 0.04, color: Colors.black),
                              child: IconButton(onPressed: (){
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Studentprofilescreen(),
                                  ),
                                );
                              }, icon: Icon(Icons.person,
                                  size: w * 0.04, color: Colors.black)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: fabTop,
                left: fabLeft,
                child: SizedBox(
                  height: fabSize,
                  width: fabSize,
                  child: FloatingActionButton(
                    onPressed: () {},
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    child: Container(
                      width: fabSize,
                      height: fabSize,
                      decoration: BoxDecoration(
                        color: Colors.purpleAccent.shade200,
                        borderRadius: BorderRadius.circular(fabSize * 0.3),
                        border: Border.all(
                            color: Colors.purpleAccent, width: fabSize * 0.04),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purpleAccent.withOpacity(0.8),
                            blurRadius: fabSize * 0.22,
                            spreadRadius: fabSize * 0.05,
                          )
                        ],
                      ),
                      child: Image.asset('assets/images/ai4.png',
                          fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
    }



  // 🧩 Body Section
  Widget _buildBody() {
    return Container(
      transform: Matrix4.translationValues(0, -40, 0), // overlap effect
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      padding: const EdgeInsets.all(4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          // 🔹 Combined Cards
          _buildCombinedCardsSection(),
        ],
      ),
    );
  }

  // 🧩 Combined Cards Section
  Widget _buildCombinedCardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
    
      children: [
        const SizedBox(height: 37),
      
        // _buildSearchSection(),
        
        _buildCoursesSection(),
        // SizedBox(height: 4),
        _buildEventSection(),
        _buildMentors(),
        _buildSuccess(),
        // _buildSuccessStory(),
        // _buildSectionHeader(title: 'Upcoming Tours', onSeeAll: () {}),
        // const SizedBox(height: 17),
        // _buildCourseCardsRow(),
      ],
    );
  }


Widget _buildSearchSection() {
  // ✅ PINNING CONDITION ADD KAREN
  bool isSearchBarPinned = offset >= 160; // 🎯 YEH THRESHOLD VALUE HAI
  
  return SizedBox(
    // color: Colors.yellow, // background color fpr search bar
    height: isSearchBarPinned ? 70 : 50, // ✅ HEIGHT CHANGE WHEN PINNED
    child: LayoutBuilder(
      builder: (context, constraints) {
        final h = constraints.maxHeight;
        final w = constraints.maxWidth;

        // ✅ SEARCH TOP POSITION PINNING KE SAATH UPDATE KAREN
        double searchTop = isSearchBarPinned 
            ? 10 // 🎯 FIXED POSITION WHEN PINNED
            : h < 850
                ? (1 - offset).clamp(0, 1)
                : (h * 0.22 - offset).clamp(0, h * 0.22);

        double headerIconOpacity = 1.0 - (offset / 50).clamp(0.0, 1.0);
        double searchBarIconOpacity = isSearchBarPinned ? 1.0 : (offset / 50).clamp(0.0, 1.0); // ✅ ALWAYS VISIBLE WHEN PINNED

        final bool isTablet = w > 600;
        final bool isSmallPhone = h < 700;

        final double searchBarHeight = isTablet ? (h * 0.45) : (h * 0.32);
        final double pinnedBarHeight = isTablet ? h * 0.40 : h * 0.36;

        double iconSpace = isTablet ? 100 : 80;
        double shrinkFactor = ((offset - 30) / 50).clamp(0.0, 1.0);

        // ✅ SEARCH BAR WIDTH PINNING KE SAATH UPDATE KAREN
        double searchBarWidth = isSearchBarPinned 
            ? w - 132 // 🎯 FIXED WIDTH WHEN PINNED (accounting for icons)
            : w - (16 * 2) - (iconSpace * shrinkFactor);

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // ✅ PINNED BACKGROUND - UPDATED WITH isSearchBarPinned
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              top: isSearchBarPinned ? 0 : -pinnedBarHeight, // 🎯 YAHAN SE PIN HO RAHA HAI
              left: 0,
              right: 0,
              height: pinnedBarHeight,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: isSearchBarPinned ? 1 : 0, // 🎯 OPACITY CONTROL
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ✅ MAIN SEARCHBAR - UPDATED FOR PINNED STATE
            Positioned(
              top: searchTop,
              left: 16,
              right: isSearchBarPinned ? 16 : null, // 🎯 FULL WIDTH CONTROL WHEN PINNED
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    width: searchBarWidth.clamp(
                      isTablet ? w * 0.60 : w * 0.65,
                      isTablet ? w * 0.85 : w * 0.92,
                    ),
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white, 
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          const Icon(Icons.search, color: Colors.grey),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: const InputDecoration(
                                hintText: 'Search destinations...',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.mic, color: Colors.grey),
                            onPressed: () {},
                          ),
                          const SizedBox(width: 12),
                        ],
                      ),
                    ),
                  ),

                  // ✅ ICONS - ALWAYS VISIBLE WHEN PINNED
                  AnimatedOpacity(
                    opacity: searchBarIconOpacity,
                    duration: const Duration(milliseconds: 300),
                    child: Row(
                      children: const [
                        SizedBox(width: 10),
                        CircleAvatar(
                          radius: 17,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.notifications, size: 18),
                        ),
                        SizedBox(width: 10),
                        CircleAvatar(
                          radius: 17,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person, size: 18),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );
}

  //----- course section--
  Widget _buildCoursesSection() {
    return Container(
      margin: EdgeInsets.all(0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const Text(
            //   "Courses",
            //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Courses",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(onPressed: () {}, child: Text("Explore All")),
              ],
            ),
            const SizedBox(height: 4),

            // Large Course Card with Horizontal Scroll - Fixed height and horizontal only
            SizedBox(
              height: 300, // Reduced height to prevent overflow
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const ClampingScrollPhysics(), // Better scrolling feel
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return Container(
                    width:
                        MediaQuery.of(context).size.width *
                        0.66, // 85% of screen width
                    margin: const EdgeInsets.only(right: 4),
                    child: _buildLargeCourseCard(courses[index]),
                  );
                },
              ),
            ),
            const SizedBox(height: 0),

            
          ],
        ),
      ),
    );
  }

  Widget _buildLargeCourseCard(Course course) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CourseDetailPage(courseId: course.id),
        ),
      ),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          color: const Color(0xFFf9e6ff),
          padding: const EdgeInsets.all(4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize:
                MainAxisSize.min, // Important: prevents vertical expansion
            children: [
              // Header with title and status badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.title,
                          style: const TextStyle(
                            fontSize: 16, // Reduced font size
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          maxLines: 2, // Prevent text overflow
                          overflow: TextOverflow.ellipsis,
                        ),
                        //   const SizedBox(height: 4),
                        //   Text(
                        //     course.subtitle,
                        //     style: const TextStyle(
                        //       fontSize: 12, // Reduced font size
                        //       color: Colors.black54,
                        //     ),
                        //     maxLines: 2,
                        //     overflow: TextOverflow.ellipsis,
                        //   ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green),
                    ),
                    child: Text(
                      course.status,
                      style: const TextStyle(
                        fontSize: 10, // Reduced font size
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
      
              const SizedBox(height: 8),
      
              // Category
              Text(
                course.category,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
      
              const SizedBox(height: 8),
      
              // Course Image - Fixed size
              Container(
                width: double.infinity,
                height: 120, // Reduced image height
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey[200],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    course.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 120,
                  ),
                ),
              ),
      
              const SizedBox(height: 8),
      
              // Date range - Compact layout
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              const TextSpan(
                                text: 'Starts: ',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black54,
                                ),
                              ),
                              TextSpan(
                                text: course.startDate,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const TextSpan(
                                text: '     Ends: ',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black54,
                                ),
                              ),
                              TextSpan(
                                text: course.endDate,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      
              const SizedBox(height: 4),
      
              // Price and Language
              Row(
                children: [
                  Text(
                    course.subtitle,
                    style: const TextStyle(
                      fontSize: 12, // Reduced font size
                      color: Colors.black54,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(width: 25),
                  Text(
                    course.price,
                    style: const TextStyle(
                      fontSize: 16, // Slightly reduced
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      course.language,
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ),
                ],
              ),
      
              const SizedBox(height: 6),
      
              // Buttons - Compact size
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 36, // Reduced button height
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.green,
                          side: const BorderSide(color: Colors.green),
                          padding: const EdgeInsets.symmetric(vertical: 0),
                        ),
                        child: const Text(
                          'EXPLORE',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 36, // Reduced button height
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 0),
                        ),
                        child: const Text(
                          'BUY NOW',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---- Events section ------
  Widget _buildEventSection() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.21, // 70% of screen height
      child: Column(
        children: [
          // Section Header
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Events",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // Full Screen PageView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.horizontal,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemCount: events.length,
              itemBuilder: (context, index) {
                return _buildEventCard(events[index]);
              },
            ),
          ),
          const SizedBox(height: 5),
          // / Page Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(events.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? Colors.blue
                      : Colors.grey.withOpacity(0.5),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // Event Card Widget
  Widget _buildEventCard(Event event) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => EventDetailsPage(event: event)),
      ),
      child: Container(
        margin: const EdgeInsets.all(0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Background Image
              SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Image.asset(event.imageUrl, fit: BoxFit.cover),
              ),

              ///----- text and button on events images----
              // Gradient Overlay
            ],
          ),
        ),
      ),
    );
  }

  // 🧩 Section Header Widget
  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onSeeAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: const Text(
            'Courses',
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  // 🧩 Course Cards Row
  // Widget _buildCourseCardsRow() {
  //   return SizedBox(
  //     height: 250,
  //     child: ListView.builder(
  //       scrollDirection: Axis.horizontal,
  //       itemCount: courses.length,
  //       itemBuilder: (context, index) {
  //         return _buildCourseCard(coursesb[index]);
  //       },
  //     ),
  //   );
  // }

  // 🧩 Course Card
  Widget _buildCourseCard(CourseModel course) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.65,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFf9e6ff),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 12,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              course.imageUrl,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              course.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              course.days,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              'from ${course.price}',
              style: const TextStyle(color: Colors.black54),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(course.rating),
                const Spacer(),
                const Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🧩 Event Card---- UI end

  //---mentors card ---UI start---
  Widget _buildMentors() {
    return Padding(
      padding: EdgeInsets.all(0),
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
              TextButton(
                onPressed: () {},
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.green,
                  ),
                ),
              ),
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
      color: const Color(0xFFf9e6ff),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green, width: 0.5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, color: Colors.white, size: 12),
                        SizedBox(width: 2),
                        Text(
                          mentor.rating.toString(),
                          style: TextStyle(
                            color: Colors.white,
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
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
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
                                color: Colors.white,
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
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                    SizedBox(height: 2),

                    // Education
                    Text(
                      mentor.education,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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
        // builder: (context) => MentorDetailPage(mentorId: mentorId),
        // builder: (context) => MentorProfile2(userId: mentorId),
        builder: (context) => MentorProfile(userId: mentorId),
      ),
    );
  }

  //-- success story build -----
  Widget _buildSuccess() {
    return Padding(
      padding: EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Success Stories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          _buildSuccessStory(),
        ],
      ),
    );
  }

  Widget _buildSuccessStory() {
    return SizedBox(
      height: 300, // 👈 thoda height badha diya
      child: PageView.builder(
        controller: _successStoryPageController,
        itemCount: successStories.length,
        itemBuilder: (context, index) {
          return _buildStoryCard(successStories[index], index);
        },
      ),
    );
  }

  Widget _buildStoryCard(SuccessStory story, int index) {
    final bool isCenterCard = index == _currentSucessPage;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(
        vertical: isCenterCard ? 10 : 30,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFFf9e6ff),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: isCenterCard ? 15 : 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _navigateToStoryDetail(story.id),
            child: Padding(
              padding: EdgeInsets.all(isCenterCard ? 20 : 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // 🔹 Profile Image
                  Container(
                    width: isCenterCard ? 80 : 60,
                    height: isCenterCard ? 80 : 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.blue,
                        width: isCenterCard ? 3 : 2,
                      ),
                      image: story.imageUrl.isNotEmpty
                          ? DecorationImage(
                              image: AssetImage(story.imageUrl),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: story.imageUrl.isEmpty
                        ? Icon(
                            Icons.person,
                            color: Colors.grey[400],
                            size: isCenterCard ? 35 : 25,
                          )
                        : null,
                  ),
                  const SizedBox(height: 10),

                  // 🔹 Name
                  Text(
                    story.name,
                    style: TextStyle(
                      fontSize: isCenterCard ? 18 : 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontFamily: 'Almendra',
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // 🔹 Company & Position
                  Text(
                    '${story.position} at ${story.company}',
                    style: TextStyle(
                      fontSize: isCenterCard ? 14 : 12,
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),

                  // 🔹 Details (Full visible, no bottom clipping)
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Text(
                        '"${story.details}"',
                        style: TextStyle(
                          fontSize: isCenterCard ? 16 : 12,
                          color: Colors.black,
                          height: 1.4,
                          fontFamily: 'Almendra',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToStoryDetail(String storyId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StoryDetailPage(storyId: storyId),
      ),
    );
  }

  //--- you can put new widget build upper than this bracket
}

//--- dummy page for events--
// Event Details Page - Dummy Page
class EventDetailsPage extends StatelessWidget {
  final Event event;

  const EventDetailsPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(event.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Event Title
            Text(
              event.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // Event Subtitle
            Text(
              event.subtitle,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // Event Details
            _buildDetailRow(Icons.calendar_today, event.date),
            const SizedBox(height: 12),
            _buildDetailRow(Icons.location_on, event.location),

            const SizedBox(height: 30),

            // Description
            const Text(
              'About this Event:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'This is a detailed description of the ${event.title}. '
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
              'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            // Register Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Registration logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Registered for ${event.title}'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'REGISTER FOR EVENT',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 24),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

//-----------------   Mentors details page section ----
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

//------ Dummy page for success story

class StoryDetailPage extends StatelessWidget {
  final String storyId;
  const StoryDetailPage({super.key, required this.storyId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Success Story Details'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.celebration, size: 64, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              'Success Story ID: $storyId',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('This is a detailed view of success story $storyId'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
