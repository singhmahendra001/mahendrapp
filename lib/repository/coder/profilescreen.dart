import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Dummy User Data (userModel)
  final UserModel user = UserModel(
    name: "Mahendra Singh",
    post: "Flutter Developer",
    company: "Digital Solutions Pvt. Ltd.",
    profileImage:
        "https://cdn-icons-png.flaticon.com/512/149/149071.png", // replace with your own
    backgroundImage:
        "https://images.unsplash.com/photo-1522202176988-66273c2fd55f",
  );

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ✅ Build Widgets accessed from Column
  Widget buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          user.name,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          user.post,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
        const SizedBox(height: 4),
        Text(
          user.company,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }

  Widget buildTabs() {
    return TabBar(
      controller: _tabController,
      labelColor: Colors.blueAccent,
      unselectedLabelColor: Colors.black54,
      indicatorColor: Colors.blueAccent,
      tabs: const [
        Tab(text: "About"),
        Tab(text: "Services"),
        Tab(text: "Reviews"),
      ],
    );
  }

  Widget buildTabContent() {
    return Expanded(
      child: TabBarView(
        controller: _tabController,
        children: const [
          AboutTab(),
          ServicesTab(),
          ReviewsTab(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final profileSize = size.width * 0.3;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Top Section with background and profile image ---
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Background Image
                Container(
                  height: size.height * 0.21,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(user.backgroundImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Profile Image positioned overlapping (70% bg + 30% content)
                Positioned(
                  left: 20,
                  bottom: -profileSize * 0.3, // 30% overlap
                  child: CircleAvatar(
                    radius: profileSize / 2,
                    backgroundColor: Colors.green,
                    child: CircleAvatar(
                      radius: profileSize / 2 - 4,
                      backgroundImage: NetworkImage(user.profileImage),
                    ),
                  ),
                ),
              ],
            ),

            // --- Description Section ---
            SizedBox(height: profileSize * 0.4 ),
            Padding(
              padding: const EdgeInsets.only(left: 0, right: 20, top: 8),
              child: buildDescription(),
            ),

            const SizedBox(height: 16),
            // --- Tabs ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: buildTabs(),
            ),

            // --- Tab Content ---
            SizedBox(
              height: size.height * 0.5,
              child: buildTabContent(),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Dummy Tab Pages ---
class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "This is About section",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}

class ServicesTab extends StatelessWidget {
  const ServicesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "This is Services section",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}

class ReviewsTab extends StatelessWidget {
  const ReviewsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "This is Reviews section",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}

// --- Dummy UserModel ---
class UserModel {
  final String name;
  final String post;
  final String company;
  final String profileImage;
  final String backgroundImage;

  UserModel({
    required this.name,
    required this.post,
    required this.company,
    required this.profileImage,
    required this.backgroundImage,
  });
}
