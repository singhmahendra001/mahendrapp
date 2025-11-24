import 'package:flutter/material.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/repository/mentorform.dart';

import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class MentorPageGuidePage extends StatefulWidget {
  const MentorPageGuidePage({super.key});

  @override
  _MentorPageGuidePageState createState() => _MentorPageGuidePageState();
}

class _MentorPageGuidePageState extends State<MentorPageGuidePage> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  final PageController _pageController = PageController(viewportFraction: 0.7);
  int _currentPage = 0;

  final List<UserModelMentorGuide> reviews = [
    UserModelMentorGuide(
      name: "John Doe",
      review:
          "Shikshart's seamless platform empowers me to share my knowledge and connect with aspiring professionals.",
      rating: 4.5,
      profileImage: "https://randomuser.me/api/portraits/men/1.jpg", // Add profile image URL
    ),
    UserModelMentorGuide(
      name: "Jane Smith",
      review:
          "Shikshart's commitment to facilitating meaningful connections is evident in every interaction.",
      rating: 5.0,
      profileImage: "https://randomuser.me/api/portraits/women/2.jpg",
    ),
    UserModelMentorGuide(
      name: "Mike Johnson",
      review:
          "Excellent platform for mentorship. Highly recommended for both mentors and mentees.",
      rating: 4.8,
      profileImage: "https://randomuser.me/api/portraits/men/3.jpg",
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
  }

  void _initializeVideoPlayer() async {
    try {
      _videoController = VideoPlayerController.network(
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      );

      await _videoController.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: false,
        looping: false,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.green,
          handleColor: Colors.green,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.grey.shade400,
        ),
        placeholder: Container(
          color: Colors.grey.shade300,
          child: const Center(
            child: CircularProgressIndicator(color: Colors.green),
          ),
        ),
        errorBuilder: (context, errorMessage) {
          return Container(
            color: Colors.grey.shade300,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 50),
                  const SizedBox(height: 10),
                  Text(
                    'Video load nahi ho paaya',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _initializeVideoPlayer,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        },
      );

      setState(() {});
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
      setState(() {});
    } catch (e) {
      print("Fallback video error: $e");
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 45,
        title: const Text(
          "Become a Mentor",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  MentorForm(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(70, 30),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Form',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHowToMentorSection(),
            const SizedBox(height: 24),
            _buildVideoPlayerSection(),
            const SizedBox(height: 24),
            _buildMentorReviewsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHowToMentorSection() {
    final steps = [
      {
        "icon": Icons.assignment_outlined,
        "color": Colors.blue.shade100,
        "title": "Fill the form",
      },
      {
        "icon": Icons.person_add_alt_1_outlined,
        "color": Colors.pink.shade100,
        "title": "Add your details & social media handles",
      },
      {
        "icon": Icons.link_outlined,
        "color": Colors.orange.shade100,
        "title": "Share your Mentor profile link on social media",
      },
      {
        "icon": Icons.wallet_giftcard_outlined,
        "color": Colors.green.shade100,
        "title": "Start with your first mentorship session",
      },
    ];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: Colors.white,
      shadowColor: Colors.grey.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "How can you be a Mentor?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            Column(
              children: List.generate(steps.length, (index) {
                final step = steps[index];
                return Stack(
                  children: [
                    if (index < steps.length - 1)
                      Positioned(
                        left: 20,
                        top: 35,
                        bottom: 0,
                        child: Container(width: 2, color: Colors.green),
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: step["color"] as Color,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              step["icon"] as IconData,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Text(
                                step["title"] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayerSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Mentor Guide Video",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: _videoController.value.isInitialized
                  ? _chewieController != null
                      ? Chewie(controller: _chewieController!)
                      : _buildCustomVideoPlayer()
                  : _buildVideoPlaceholder(),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            "Double-tap left or right to skip 10s",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomVideoPlayer() {
    return Stack(
      alignment: Alignment.center,
      children: [
        VideoPlayer(_videoController),
        
        if (!_videoController.value.isPlaying)
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.play_arrow, size: 30, color: Colors.white),
              onPressed: () {
                setState(() {
                  _videoController.play();
                });
              },
            ),
          ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: VideoProgressIndicator(
            _videoController,
            allowScrubbing: true,
            colors: const VideoProgressColors(
              playedColor: Colors.green,
              bufferedColor: Colors.grey,
              backgroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVideoPlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: Colors.green),
          const SizedBox(height: 10),
          Text(
            'Video loading...',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _initializeVideoPlayer,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: const Text('Retry Loading Video'),
          ),
        ],
      ),
    );
  }

  // ---------------- UPDATED MENTOR REVIEWS SECTION WITH PROFILE IMAGES -----------------
  Widget _buildMentorReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Mentor Reviews",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 220, // Increased height to accommodate profile images
          child: PageView.builder(
            controller: _pageController,
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              final review = reviews[index];
              final isActive = index == _currentPage;
              final scale = isActive ? 1.0 : 0.88;

              return TweenAnimationBuilder(
                tween: Tween<double>(begin: scale, end: scale),
                duration: const Duration(milliseconds: 300),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFf9e6ff),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.format_quote,
                            color: Colors.black,
                            size: 22,
                          ),
                          const SizedBox(height: 8),
                          Expanded(
                            child: Text(
                              review.review,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                height: 1.4,
                              ),
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Updated Row with Profile Image
                          Row(
                            children: [
                              // Profile Image
                              Container(
                                width: 40,
                                height: 40,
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
                                              child: const Center(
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
                                              child: const Center(
                                                child: Icon(
                                                  Icons.person,
                                                  color: Colors.grey,
                                                  size: 20,
                                                ),
                                              ),
                                            );
                                          },
                                        )
                                      : Container(
                                          color: Colors.grey.shade200,
                                          child: const Center(
                                            child: Icon(
                                              Icons.person,
                                              color: Colors.grey,
                                              size: 20,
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
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        // Star Rating
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber.shade700,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          review.rating.toString(),
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade700,
                                            fontWeight: FontWeight.w500,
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
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        // Page Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(reviews.length, (index) {
            return Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentPage == index ? Colors.green : Colors.grey.shade300,
              ),
            );
          }),
        ),
      ],
    );
  }
}