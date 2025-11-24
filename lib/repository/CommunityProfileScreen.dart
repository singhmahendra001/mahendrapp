import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mahendrapp/model/models.dart';

class CommunityProfileScreen extends StatefulWidget {
  final String communityId;

  const CommunityProfileScreen({super.key, required this.communityId});

  @override
  State<CommunityProfileScreen> createState() => _CommunityProfileScreenState();
}

class _CommunityProfileScreenState extends State<CommunityProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late CommunityModel community;
  int _currentTabIndex = 0;

  @override
  void initState() {
    super.initState();
    community = _getCommunityById(widget.communityId)!;
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      setState(() {
        _currentTabIndex = _tabController.index;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //--responsive ness for community logo image start code---
          final  screenWidth = MediaQuery.of(context).size.width;
          double logoSize =
    screenWidth < 600     // Mobile
        ? screenWidth * 0.27
        : screenWidth < 1024  // Tablets
            ? screenWidth * 0.20
            : screenWidth * 0.15; // Large screens / we
            //--responsive ness for community logo image end code---

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Stack(
  clipBehavior: Clip.none,
  children: [
    // Background Image
    Container(
      height: 170,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(community.backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
    ),

    // Back button
    Positioned(
      top: 0,
      left: 16,
      child: IconButton(
        icon: const Icon(
          Icons.arrow_back,
          color: Colors.black,
          size: 30,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
    ),

 
// ------- Image / logo for community half overlap on background image------
 Positioned(
  bottom: logoSize * -0.45, // ✅ Auto-overlap based on size
  left: 16,
  child: Container(
    width: logoSize,
    height: logoSize,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white, width: 3),
      image: DecorationImage(
        image: NetworkImage(community.communityLogo),
        fit: BoxFit.cover,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    ),
  ),
),

  ],
),


            // Community Info Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Community Logo/image
                  // Container(
                  //   margin: EdgeInsets.only(left:16),
                  //       width: 100,
                  //       height: 100,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(12),
                  //         image: DecorationImage(
                  //           image: NetworkImage(community.communityLogo),
                  //           fit: BoxFit.cover,
                  //         ),
                  //       ),
                  //     ),
                  SizedBox(height: 40),
                  Row(
                    children: [
                      
                      const SizedBox(width: 0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              community.name,
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                           Row(children: [
                            Icon( 
                              Icons.location_on,
                              size: 14,
                              color: Colors.green,),
                             Text(
                              '${community.location} • ${community.domain}',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                           ],),
                            Text(
                              ' 🙋‍♂️  ${community.membersCount} members',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Social Media and Action Buttons
                  Row(
                    children: [
                      // Social Media Icons
                      ...community.socialMedia.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(_getSocialMediaIcon(entry.key)),
                            color: Colors.blue,
                          ),
                        );
                      }),
                      const Spacer(),
                    ],
                  ),
                  // Join Button
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text('Join'),
                      ),
                      const SizedBox(width: 8),
                      // Share Button
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text('Share'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Single Line Navigation Tabs
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey[300]!,
                          width: 1,
                        ),
                      ),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.grey[600],
                      indicatorColor: Colors.blue,
                      indicatorWeight: 3,
                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 14,
                      ),
                      tabs: const [
                        Tab(text: 'About'),
                        Tab(text: 'Events'),
                        Tab(text: 'Hackathon'),
                        Tab(text: 'Ideathon'),
                        Tab(text: 'Speakers'),
                        Tab(text: 'Channels'),
                      ],
                    ),
                  ),
                  

                  const SizedBox(height: 24),

                  // Tab Content
                  _buildTabContent(),

                  const SizedBox(height: 24),

                  // Top Leaders Section (Show only in About tab)
                  if (_currentTabIndex == 0) ...[
                    const Text(
                      'Top leaders of community:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: community.leaders
                          .map((leader) => _buildLeaderCard(leader))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_currentTabIndex) {
      case 0: // About Tab
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Details about community:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              community.about,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        );

      case 1: // Events Tab
        return _buildEventsContent();

      case 2: // Hackathon Tab
        return _buildHackathonContent();

      case 3: // Ideathon Tab
        return _buildIdeathonContent();

      case 4: // Speakers Tab
        return _buildSpeakersContent();

      case 5: // Channels Tab
        return _buildChannelsContent();

      default:
        return Container();
    }
  }

  Widget _buildEventsContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Upcoming Events',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ..._getDummyEvents().map((event) => _buildEventCard(event)),
      ],
    );
  }

  Widget _buildHackathonContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hackathon Events',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ..._getDummyHackathons()
            .map((hackathon) => _buildHackathonCard(hackathon))
            ,
      ],
    );
  }

  Widget _buildIdeathonContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ideathon Events',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ..._getDummyIdeathons()
            .map((ideathon) => _buildIdeathonCard(ideathon))
            ,
      ],
    );
  }

  Widget _buildSpeakersContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Featured Speakers',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ..._getDummySpeakers()
            .map((speaker) => _buildSpeakerCard(speaker))
            ,
      ],
    );
  }

  Widget _buildChannelsContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Community Channels',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ..._getDummyChannels()
            .map((channel) => _buildChannelCard(channel))
            ,
      ],
    );
  }

  // Dummy Data Methods
  List<Event> _getDummyEvents() {
    return [
      Event(
        id: 'e1',
        name: "Tech Conference 2024",
        type: "conference",
        date: "2024-03-20",
      ),
      Event(
        id: 'e2',
        name: "Developer Meetup",
        type: "meetup",
        date: "2024-04-15",
      ),
      Event(
        id: 'e3',
        name: "AI Workshop",
        type: "workshop",
        date: "2024-05-10",
      ),
    ];
  }

  List<Hackathon> _getDummyHackathons() {
    return [
      Hackathon(
        id: 'h1',
        name: "Blockchain Hackathon",
        date: "2024-06-01",
        prize: "\$10,000",
        participants: 150,
      ),
      Hackathon(
        id: 'h2',
        name: "AI Innovation Challenge",
        date: "2024-07-15",
        prize: "\$15,000",
        participants: 200,
      ),
    ];
  }

  List<Ideathon> _getDummyIdeathons() {
    return [
      Ideathon(
        id: 'i1',
        name: "Sustainable Tech Ideas",
        date: "2024-08-20",
        theme: "Sustainability",
        participants: 80,
      ),
      Ideathon(
        id: 'i2',
        name: "Future of Education",
        date: "2024-09-10",
        theme: "EdTech",
        participants: 60,
      ),
    ];
  }

  List<Speaker> _getDummySpeakers() {
    return [
      Speaker(
        id: 's1',
        name: "Dr. Sarah Chen",
        expertise: "AI & Machine Learning",
        company: "Tech Innovations Inc.",
        image:
            "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400",
      ),
      Speaker(
        id: 's2',
        name: "Mike Rodriguez",
        expertise: "Blockchain & Web3",
        company: "Crypto Labs",
        image:
            "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400",
      ),
      Speaker(
        id: 's3',
        name: "Emily Watson",
        expertise: "UX Design & Research",
        company: "Design Studio",
        image:
            "https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400",
      ),
    ];
  }

  List<Channel> _getDummyChannels() {
    return [
      Channel(
        id: 'c1',
        name: "General Discussion",
        members: 1250,
        description: "General community discussions and announcements",
      ),
      Channel(
        id: 'c2',
        name: "Tech Help",
        members: 890,
        description: "Get help with technical issues and coding problems",
      ),
      Channel(
        id: 'c3',
        name: "Job Opportunities",
        members: 670,
        description: "Share and find job opportunities in tech",
      ),
      Channel(
        id: 'c4',
        name: "Project Collaboration",
        members: 430,
        description: "Find collaborators for your projects",
      ),
    ];
  }

  // Card Builders for Dummy Data
  Widget _buildEventCard(Event event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.event, color: Colors.blue),
        title: Text(
          event.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${event.type} • ${event.date}'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  Widget _buildHackathonCard(Hackathon hackathon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.code, color: Colors.green),
        title: Text(
          hackathon.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Date: ${hackathon.date}'),
            Text('Prize: ${hackathon.prize}'),
            Text('Participants: ${hackathon.participants}'),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  Widget _buildIdeathonCard(Ideathon ideathon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.lightbulb, color: Colors.orange),
        title: Text(
          ideathon.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Theme: ${ideathon.theme}'),
            Text('Date: ${ideathon.date}'),
            Text('Participants: ${ideathon.participants}'),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  Widget _buildSpeakerCard(Speaker speaker) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundImage: NetworkImage(speaker.image)),
        title: Text(
          speaker.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(speaker.expertise), Text(speaker.company)],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  Widget _buildChannelCard(Channel channel) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.tag, color: Colors.purple),
        title: Text(
          channel.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(channel.description),
            Text('${channel.members} members'),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  CommunityModel? _getCommunityById(String id) {
    // In real app, this would be from database/API
    // For demo, using our static data
    return CommunityData.getCommunityById(id);
  }

  Widget _buildLeaderCard(Leader leader) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          // Checkbox(value: false, onChanged: (value) {}),
          CircleAvatar(
            backgroundImage: NetworkImage(leader.leaderImage),
            radius: 30,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  leader.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  leader.jobRole,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                Text(
                  leader.qualification,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: leader.isFollowed ? Colors.grey : Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(leader.isFollowed ? 'Following' : 'Follow'),
                const SizedBox(width: 4),
                const Icon(Icons.add, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getSocialMediaIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'facebook':
        return FontAwesomeIcons.facebook;
     
      case 'twitter':
        return FontAwesomeIcons.twitter;
      case 'instagram':
        return FontAwesomeIcons.instagram;
      case 'linkedin':
        return FontAwesomeIcons.linkedin;
      default:
        return Icons.link;
    }
  }
}

// Additional Models for Dummy Data
class Hackathon {
  final String id;
  final String name;
  final String date;
  final String prize;
  final int participants;

  Hackathon({
    required this.id,
    required this.name,
    required this.date,
    required this.prize,
    required this.participants,
  });
}

class Ideathon {
  final String id;
  final String name;
  final String date;
  final String theme;
  final int participants;

  Ideathon({
    required this.id,
    required this.name,
    required this.date,
    required this.theme,
    required this.participants,
  });
}

class Speaker {
  final String id;
  final String name;
  final String expertise;
  final String company;
  final String image;

  Speaker({
    required this.id,
    required this.name,
    required this.expertise,
    required this.company,
    required this.image,
  });
}

class Channel {
  final String id;
  final String name;
  final int members;
  final String description;

  Channel({
    required this.id,
    required this.name,
    required this.members,
    required this.description,
  });
}
