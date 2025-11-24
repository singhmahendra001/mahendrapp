import 'package:flutter/material.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/repository/CommunityProfileScreen.dart';


class Community extends StatefulWidget {
  const Community({super.key});

  @override
  State<Community> createState() => _CommunityState();
}

class _CommunityState extends State<Community> {
  final TextEditingController _searchController = TextEditingController();
  final List<CommunityModel> _allCommunities =
      CommunityData.getAllCommunities();
  List<CommunityModel> _filteredCommunities = [];

  @override
  void initState() {
    super.initState();
    _filteredCommunities = _allCommunities;
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredCommunities = _allCommunities;
      } else {
        _filteredCommunities = _allCommunities.where((community) {
          return community.name.toLowerCase().contains(query) ||
              community.location.toLowerCase().contains(query) ||
              community.domain.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 30,
        centerTitle: true,
        title: const Text(
          ' Communities',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Almendra',
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Fixed Search Bar - Won't scroll with content
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Container(
              height: isMobile ? 45 : 50,
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey[300]!, width: 1),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(
                      Icons.search,
                      color: Colors.grey[600],
                      size: isMobile ? 20 : 22,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search communities by city / domain...',
                        hintStyle: TextStyle(
                          color: Colors.grey[700],
                          fontSize: isMobile ? 18 : 22,
                          fontFamily: 'Almendra',
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: 2),
                      ),
                      style: TextStyle(fontSize: isMobile ? 14 : 16),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    IconButton(
                      icon: Icon(
                        Icons.clear,
                        color: Colors.grey[600],
                        size: isMobile ? 18 : 20,
                      ),
                      onPressed: () {
                        _searchController.clear();
                      },
                    ),
                ],
              ),
            ),
          ),

          // Communities List
          Expanded(
            child: _filteredCommunities.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 60,
                          color: Colors.grey[400],
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No communities found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Try different search terms',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(isMobile ? 16 : 20),
                    itemCount: _filteredCommunities.length,
                    itemBuilder: (context, index) {
                      final community = _filteredCommunities[index];
                      return Card(
                        color: const Color(0xFFffe6ff),
                        margin: EdgeInsets.only(bottom: isMobile ? 12 : 16),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 16 : 20,
                            vertical: 8,
                          ),
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(
                              community.communityLogo,
                            ),
                            radius: isMobile ? 22 : 25,
                          ),
                          title: Text(
                            community.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: isMobile ? 15 : 16,
                            ),
                          ),

                          subtitle: Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: isMobile ? 13 : 14,
                                color: Colors.green,
                              ),
                             
                              Expanded(
                                child: Text(
                                  '${community.location} 🙋‍♂️ ${community.membersCount} members',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                  overflow: TextOverflow.ellipsis, // ✅ Safety
                                ),
                              ),
                            ],
                          ),

                          trailing: Icon(
                            Icons.arrow_forward_ios,
                            size: isMobile ? 14 : 16,
                            color: Colors.grey[500],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CommunityProfileScreen(
                                  communityId: community.id,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
