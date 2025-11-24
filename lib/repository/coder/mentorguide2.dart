import 'package:flutter/material.dart';
import 'package:mahendrapp/repository/mentorform.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class Mentorguide2 extends StatefulWidget {
  const Mentorguide2({super.key});

  @override
  _Mentorguide2State createState() => _Mentorguide2State();
}

class _Mentorguide2State extends State<Mentorguide2> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentPage = 0;
  bool _isVideoLoading = true;
  bool _showFloatingAction = true;

  final List<UserModelMentorGuide> reviews = [
    UserModelMentorGuide(
      name: "Dr. Sarah Johnson",
      review: "Shikshart transformed my teaching experience. The platform's intuitive design makes mentoring seamless and rewarding.",
      rating: 4.8,
      profileImage: "https://randomuser.me/api/portraits/women/1.jpg",
      profession: "Education Consultant",
    ),
    UserModelMentorGuide(
      name: "Michael Chen",
      review: "As a tech professional, I found Shikshart's tools incredibly effective for sharing knowledge with aspiring developers.",
      rating: 5.0,
      profileImage: "https://randomuser.me/api/portraits/men/2.jpg",
      profession: "Senior Developer",
    ),
    UserModelMentorGuide(
      name: "Priya Sharma",
      review: "The connection I've built with mentees through Shikshart has been truly meaningful. Highly recommended platform!",
      rating: 4.7,
      profileImage: "https://randomuser.me/api/portraits/women/3.jpg",
      profession: "Business Coach",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
    
    _pageController.addListener(() {
      int newPage = _pageController.page?.round() ?? 0;
      if (_currentPage != newPage) {
        setState(() {
          _currentPage = newPage;
        });
      }
    });

    // Hide floating action after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _showFloatingAction = false;
        });
      }
    });
  }

  void _initializeVideoPlayer() async {
    try {
      setState(() {
        _isVideoLoading = true;
      });

      _videoController = VideoPlayerController.network(
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      );

      await _videoController.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: false,
        looping: false,
        showControls: true,
        allowMuting: true,
        allowFullScreen: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Color(0xFF00C853),
          handleColor: Color(0xFF00C853),
          backgroundColor: Colors.grey.shade300,
          bufferedColor: Colors.grey.shade400,
        ),
        placeholder: Container(
          color: Colors.grey.shade100,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00C853)),
                ),
                SizedBox(height: 16),
                Text(
                  'Loading mentor guide...',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
        errorBuilder: (context, errorMessage) {
          return Container(
            color: Colors.grey.shade100,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: Colors.red, size: 50),
                  SizedBox(height: 16),
                  Text(
                    'Unable to load video',
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _initializeVideoPlayer,
                    icon: Icon(Icons.refresh),
                    label: Text('Try Again'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF00C853),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );

      setState(() {
        _isVideoLoading = false;
      });
    } catch (e) {
      print("Video initialization error: $e");
      _initializeWithLocalVideo();
    }
  }

  void _initializeWithLocalVideo() async {
    try {
      _videoController = VideoPlayerController.network(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      );
      await _videoController.initialize();
      setState(() {
        _isVideoLoading = false;
      });
    } catch (e) {
      print("Fallback video error: $e");
      setState(() {
        _isVideoLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        toolbarHeight: 60,
        title: const Text(
          "Become a Mentor",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MentorForm(),
                  ),
                );
              },
              icon: Icon(Icons.assignment_outlined, size: 18),
              label: const Text(
                'Apply Now',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF00C853),
                foregroundColor: Colors.white,
                minimumSize: const Size(100, 40),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                elevation: 2,
                shadowColor: Color(0xFF00C853).withOpacity(0.3),
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black12,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderSection(),
                const SizedBox(height: 24),
                _buildHowToMentorSection(),
                const SizedBox(height: 28),
                _buildVideoPlayerSection(),
                const SizedBox(height: 28),
                _buildMentorReviewsSection(),
                const SizedBox(height: 80),
              ],
            ),
          ),
          
          // Floating Quick Action Button
          if (_showFloatingAction)
            Positioned(
              bottom: 100,
              right: 20,
              child: _buildFloatingQuickAction(),
            ),
        ],
      ),
      
      // Bottom Apply Button
      bottomNavigationBar: _buildBottomApplyButton(),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF00C853).withOpacity(0.1),
            Color(0xFF009624).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFF00C853).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.people_alt_outlined,
                  color: Color(0xFF00C853),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Share Your Knowledge",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Guide the next generation of professionals",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              _buildFeatureChip("Flexible Hours", Icons.schedule),
              _buildFeatureChip("Global Reach", Icons.public),
              _buildFeatureChip("Monetize Skills", Icons.attach_money),
              _buildFeatureChip("Build Portfolio", Icons.work_outline),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureChip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Color(0xFF00C853)),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowToMentorSection() {
    final steps = [
      {
        "icon": Icons.assignment_outlined,
        "color": Color(0xFF2196F3),
        "title": "Complete Application",
        "subtitle": "Fill out our detailed mentor application form",
      },
      {
        "icon": Icons.verified_user_outlined,
        "color": Color(0xFF00C853),
        "title": "Get Verified",
        "subtitle": "Our team reviews and approves your profile",
      },
      {
        "icon": Icons.person_add_alt_1_outlined,
        "color": Color(0xFFE91E63),
        "title": "Build Your Profile",
        "subtitle": "Add expertise, availability, and social links",
      },
      {
        "icon": Icons.rocket_launch_outlined,
        "color": Color(0xFFFF9800),
        "title": "Start Mentoring",
        "subtitle": "Connect with mentees and begin sessions",
      },
    ];

    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome_motion, color: Color(0xFF00C853), size: 24),
                const SizedBox(width: 12),
                Text(
                  "How to Become a Mentor",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Column(
              children: List.generate(steps.length, (index) {
                final step = steps[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Step Number and Icon
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: step["color"] as Color,
                          shape: BoxShape.circle,
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              step["icon"] as IconData,
                              color: Colors.white,
                              size: 22,
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${index + 1}',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: step["color"] as Color,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step["title"] as String,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              step["subtitle"] as String,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayerSection() {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.play_circle_filled_outlined, color: Color(0xFF00C853), size: 24),
                const SizedBox(width: 12),
                Text(
                  "Mentor Guide Video",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: _isVideoLoading
                      ? _buildVideoPlaceholder()
                      : _chewieController != null
                          ? Chewie(controller: _chewieController!)
                          : _buildCustomVideoPlayer(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 8),
                Text(
                  "Double-tap to skip 10 seconds • Pinch to zoom",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomVideoPlayer() {
    return Stack(
      alignment: Alignment.center,
      children: [
        VideoPlayer(_videoController),
        
        // Play/Pause Overlay
        if (!_videoController.value.isPlaying)
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.play_arrow, size: 35, color: Colors.white),
              onPressed: () {
                setState(() {
                  _videoController.play();
                });
              },
            ),
          ),

        // Progress Bar
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: VideoProgressIndicator(
            _videoController,
            allowScrubbing: true,
            colors: const VideoProgressColors(
              playedColor: Color(0xFF00C853),
              bufferedColor: Colors.grey,
              backgroundColor: Colors.white24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVideoPlaceholder() {
    return Container(
      color: Colors.grey.shade100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00C853)),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading mentor guide...',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMentorReviewsSection() {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.star_rate_rounded, color: Colors.amber, size: 24),
                const SizedBox(width: 12),
                Text(
                  "What Our Mentors Say",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 240,
              child: PageView.builder(
                controller: _pageController,
                itemCount: reviews.length,
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  final isActive = index == _currentPage;

                  return AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: isActive ? 0 : 12,
                    ),
                    transform: Matrix4.identity()..scale(isActive ? 1.0 : 0.92),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF00C853).withOpacity(0.05),
                            Color(0xFF2196F3).withOpacity(0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey.shade200,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.format_quote_rounded,
                            color: Color(0xFF00C853).withOpacity(0.5),
                            size: 32,
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: Text(
                              review.review,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black87,
                                height: 1.5,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Profile Section
                          Row(
                            children: [
                              // Profile Image
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                                child: ClipOval(
                                  child: review.profileImage != null
                                      ? Image.network(
                                          review.profileImage!,
                                          fit: BoxFit.cover,
                                          loadingBuilder: (context, child, loadingProgress) {
                                            if (loadingProgress == null) return child;
                                            return Container(
                                              color: Colors.grey.shade200,
                                              child: Center(
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
                                                ),
                                              ),
                                            );
                                          },
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey.shade200,
                                              child: Center(
                                                child: Icon(
                                                  Icons.person,
                                                  color: Colors.grey,
                                                  size: 24,
                                                ),
                                              ),
                                            );
                                          },
                                        )
                                      : Container(
                                          color: Colors.grey.shade200,
                                          child: Center(
                                            child: Icon(
                                              Icons.person,
                                              color: Colors.grey,
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Name and Rating
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      review.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    if (review.profession != null) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        review.profession!,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        // Star Rating
                                        ...List.generate(5, (starIndex) {
                                          return Icon(
                                            starIndex < review.rating.floor()
                                                ? Icons.star_rounded
                                                : Icons.star_border_rounded,
                                            color: Colors.amber,
                                            size: 16,
                                          );
                                        }),
                                        const SizedBox(width: 6),
                                        Text(
                                          review.rating.toString(),
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey.shade700,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // Page Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(reviews.length, (index) {
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: _currentPage == index ? Color(0xFF00C853) : Colors.grey.shade300,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingQuickAction() {
    return AnimatedOpacity(
      opacity: _showFloatingAction ? 1.0 : 0.0,
      duration: Duration(milliseconds: 500),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bolt, color: Colors.amber, size: 18),
              const SizedBox(width: 8),
              Text(
                "Quick Apply",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomApplyButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MentorForm()),
          );
        },
        icon: Icon(Icons.rocket_launch_outlined, size: 20),
        label: Text(
          "Start Your Mentor Journey",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF00C853),
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
          shadowColor: Color(0xFF00C853).withOpacity(0.3),
        ),
      ),
    );
  }
}

// Updated model to include profession
class UserModelMentorGuide {
  final String name;
  final String review;
  final double rating;
  final String? profileImage;
  final String? profession;

  UserModelMentorGuide({
    required this.name,
    required this.review,
    required this.rating,
    this.profileImage,
    this.profession,
  });
}