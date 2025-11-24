// import 'package:flutter/material.dart';

// class SuccessStoryScreen extends StatefulWidget {
//   @override
//   _SuccessStoryScreenState createState() => _SuccessStoryScreenState();
// }

// class _SuccessStoryScreenState extends State<SuccessStoryScreen> {
//   final PageController _successStoryPageController = PageController(
//     viewportFraction: 0.7,
//     initialPage: 1,
//   );

//   int _currentSucessPage = 1;

//   // Sample data - you can replace this with your API data
//   final List<SuccessStory> successStories = [
//     SuccessStory(
//       id: '1',
//       name: 'John Doe',
//       details: 'Placed at Google as Senior Product Manager with 3.5x salary hike',
//       imageUrl: 'assets/images/john.png',
//       company: 'Google',
//       position: 'Senior Product Manager',
//     ),
//     SuccessStory(
//       id: '2',
//       name: 'Sarah Smith',
//       details: 'Cracked FAANG interview with 5 offers in hand, chose Meta',
//       imageUrl: 'assets/images/sarah.png',
//       company: 'Meta',
//       position: 'Product Designer',
//     ),
//     SuccessStory(
//       id: '3',
//       name: 'Mike Johnson',
//       details: 'From startup to Microsoft with 4x package improvement',
//       imageUrl: 'assets/images/mike.png',
//       company: 'Microsoft',
//       position: 'Lead Engineer',
//     ),
//     SuccessStory(
//       id: '4',
//       name: 'Emily Brown',
//       details: 'Transitioned from non-tech to Amazon Product Manager role',
//       imageUrl: 'assets/images/emily.png',
//       company: 'Amazon',
//       position: 'Product Manager',
//     ),
//     SuccessStory(
//       id: '5',
//       name: 'David Wilson',
//       details: 'Got promoted to Director level at Uber within 2 years',
//       imageUrl: 'assets/images/david.png',
//       company: 'Uber',
//       position: 'Director of Product',
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _successStoryPageController.addListener(() {
//       setState(() {
//         _currentSucessPage = _successStoryPageController.page!.round();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _successStoryPageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(height: 50),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Text(
//               'Success Stories',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//           SizedBox(height: 8),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Text(
//               'Real people, real results - get inspired by their journeys',
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ),
//           SizedBox(height: 30),
//           _buildSuccessStory(),
          
           
//         ],
//       ),
//     );
//   }

//   Widget _buildSuccessStory() {
//     return Container(
//       height: 352,
//       child: Expanded(
//         child: Column(
//           children: [
//             Expanded(
//               child: PageView.builder(
//                 controller: _successStoryPageController,
//                 itemCount: successStories.length,
//                 itemBuilder: (context, index) {
//                   return _buildStoryCard(successStories[index], index);
//                 },
//               ),
//             ),
//             SizedBox(height: 20),
//             _buildPageIndicator(),
//             SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStoryCard(SuccessStory story, int index) {
//     final bool isCenterCard = index == _currentSucessPage;
    
//     return AnimatedContainer(
//       duration: Duration(milliseconds: 300),
//       margin: EdgeInsets.symmetric(
//         vertical: isCenterCard ? 10 : 30,
//         horizontal: 10,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: isCenterCard ? 15 : 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Material(
//           color: Colors.transparent,
//           child: InkWell(
//             onTap: () {
//               _navigateToStoryDetail(story.id);
//             },
//             child: Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(isCenterCard ? 25 : 20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Profile Image (replaces circle)
//                   Container(
//                     width: isCenterCard ? 100 : 80,
//                     height: isCenterCard ? 100 : 80,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: Colors.blue,
//                         width: isCenterCard ? 3 : 2,
//                       ),
//                       image: story.imageUrl.isNotEmpty
//                           ? DecorationImage(
//                               image: AssetImage(story.imageUrl),
//                               fit: BoxFit.cover,
//                             )
//                           : null,
//                     ),
//                     child: story.imageUrl.isEmpty
//                         ? Icon(
//                             Icons.person,
//                             color: Colors.grey[400],
//                             size: isCenterCard ? 40 : 30,
//                           )
//                         : null,
//                   ),
//                   SizedBox(height: isCenterCard ? 20 : 15),
                  
//                   // Name
//                   Text(
//                     story.name,
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 20 : 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 8),
                  
//                   // Company and Position
//                   Text(
//                     '${story.position} at ${story.company}',
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 14 : 12,
//                       color: Colors.blue[700],
//                       fontWeight: FontWeight.w600,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 12),
                  
//                   // Details about the success story
//                   Text(
//                     story.details,
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 14 : 12,
//                       color: Colors.grey[700],
//                       height: 1.4,
//                     ),
//                     textAlign: TextAlign.center,
//                     maxLines: isCenterCard ? 4 : 3,
//                     overflow: TextOverflow.ellipsis,
//                   ),
                  
//                   if (isCenterCard) ...[
//                     SizedBox(height: 20),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                       decoration: BoxDecoration(
//                         color: Colors.blue[50],
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(
//                         'Featured Story',
//                         style: TextStyle(
//                           color: Colors.blue[800],
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPageIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(successStories.length, (index) {
//         return Container(
//           width: 8,
//           height: 8,
//           margin: EdgeInsets.symmetric(horizontal: 4),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: _currentSucessPage == index ? Colors.blue : Colors.grey[300],
//           ),
//         );
//       }),
//     );
//   }

//   void _navigateToStoryDetail(String storyId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => StoryDetailPage(storyId: storyId),
//       ),
//     );
//   }
// }

// class StoryDetailPage extends StatelessWidget {
//   final String storyId;

//   const StoryDetailPage({Key? key, required this.storyId}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Success Story Details'),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.celebration, size: 64, color: Colors.blue),
//             SizedBox(height: 16),
//             Text(
//               'Success Story ID: $storyId',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text('This is a detailed view of success story $storyId'),
//             SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: Text('Go Back'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // User Model at the bottom as requested
// class SuccessStory {
//   final String id;
//   final String name;
//   final String details;
//   final String imageUrl;
//   final String company;
//   final String position;

//   SuccessStory({
//     required this.id,
//     required this.name,
//     required this.details,
//     required this.imageUrl,
//     required this.company,
//     required this.position,
//   });
// }


//---- widthout indicator ---
// import 'package:flutter/material.dart';

// class SuccessStoryScreen extends StatefulWidget {
//   @override
//   _SuccessStoryScreenState createState() => _SuccessStoryScreenState();
// }

// class _SuccessStoryScreenState extends State<SuccessStoryScreen> {
//   final PageController _successStoryPageController = PageController(
//     viewportFraction: 0.7,
//     initialPage: 1,
//   );

//   int _currentSucessPage = 1;

//   final List<SuccessStory> successStories = [
//     SuccessStory(
//       id: '1',
//       name: 'John Doe',
//       details: 'Placed at Google as Senior Product Manager Cracked FAANG interview with 5 offers in hand, chose Meta with 3.5x salary hike,Placed at Google as Senior Product Manager with 3.5x salary hike',
//       imageUrl: 'assets/images/john.png',
//       company: 'Google',
//       position: 'Senior Product Manager',
//     ),
//     SuccessStory(
//       id: '2',
//       name: 'Sarah Smith',
//       details: 'Cracked FAANG interview with 5 offers in hand, chose Meta',
//       imageUrl: 'assets/images/sarah.png',
//       company: 'Meta',
//       position: 'Product Designer',
//     ),
//     SuccessStory(
//       id: '3',
//       name: 'Mike Johnson',
//       details: 'From startup to Microsoft with 4x package improvement',
//       imageUrl: 'assets/images/mike.png',
//       company: 'Microsoft',
//       position: 'Lead Engineer',
//     ),
//     SuccessStory(
//       id: '4',
//       name: 'Emily Brown',
//       details: 'Transitioned from non-tech to Amazon Product Manager role',
//       imageUrl: 'assets/images/emily.png',
//       company: 'Amazon',
//       position: 'Product Manager',
//     ),
//     SuccessStory(
//       id: '5',
//       name: 'David Wilson',
//       details: 'Got promoted to Director level at Uber within 2 years',
//       imageUrl: 'assets/images/david.png',
//       company: 'Uber',
//       position: 'Director of Product',
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _successStoryPageController.addListener(() {
//       setState(() {
//         _currentSucessPage = _successStoryPageController.page!.round();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _successStoryPageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         // ✅ scrollable layout to prevent overflow
//         child: SingleChildScrollView(
//           physics: BouncingScrollPhysics(),
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 20),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 20),
//                   child: Text(
//                     'Success Stories',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: Text(
//                     'Real people, real results - get inspired by their journeys',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 _buildSuccessStory(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSuccessStory() {
//     return SizedBox(
//       height: 320, // ✅ fixed height preserved
//       child: PageView.builder(
//         controller: _successStoryPageController,
//         itemCount: successStories.length,
//         itemBuilder: (context, index) {
//           return _buildStoryCard(successStories[index], index);
//         },
//       ),
//     );
//   }

//   Widget _buildStoryCard(SuccessStory story, int index) {
//     final bool isCenterCard = index == _currentSucessPage;

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       margin: EdgeInsets.symmetric(
//         vertical: isCenterCard ? 10 : 30,
//         horizontal: 10,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: isCenterCard ? 15 : 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Material(
//           color: Colors.transparent,
//           child: InkWell(
//             onTap: () => _navigateToStoryDetail(story.id),
//             child: Container(
//               padding: EdgeInsets.all(isCenterCard ? 20 : 16),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   // 🔹 Profile Image
//                   Container(
//                     width: isCenterCard ? 80 : 60,
//                     height: isCenterCard ? 80 : 60,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: Colors.blue,
//                         width: isCenterCard ? 3 : 2,
//                       ),
//                       image: story.imageUrl.isNotEmpty
//                           ? DecorationImage(
//                               image: AssetImage(story.imageUrl),
//                               fit: BoxFit.cover,
//                             )
//                           : null,
//                     ),
//                     child: story.imageUrl.isEmpty
//                         ? Icon(
//                             Icons.person,
//                             color: Colors.grey[400],
//                             size: isCenterCard ? 35 : 25,
//                           )
//                         : null,
//                   ),
//                   const SizedBox(height: 10),

//                   // 🔹 Name
//                   Text(
//                     story.name,
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 16 : 14,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                     textAlign: TextAlign.center,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 4),

//                   // 🔹 Company & Position
//                   Text(
//                     '${story.position} at ${story.company}',
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 12 : 10,
//                       color: Colors.blue[700],
//                       fontWeight: FontWeight.w600,
//                     ),
//                     textAlign: TextAlign.center,
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 2,
//                   ),
//                   const SizedBox(height: 8),

//                   // 🔹 Details (Scrollable inside fixed height)
//                   SizedBox(
//                     height: isCenterCard ? 40 : 20,
//                     child: SingleChildScrollView(
//                       physics: const BouncingScrollPhysics(),
//                       child: Text(
//                         // story.details,
//                         ' "${story.details}"',
//                         style: TextStyle(
//                           fontSize: isCenterCard ? 12 : 10,
//                           color: Colors.grey[700],
//                           height: 1.3,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),

//                   const Spacer(),

//                   if (isCenterCard)
//                     Container(
//                       padding:
//                           const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: Colors.blue[50],
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(
//                         'Featured Story',
//                         style: TextStyle(
//                           color: Colors.blue[800],
//                           fontSize: 11,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _navigateToStoryDetail(String storyId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => StoryDetailPage(storyId: storyId),
//       ),
//     );
//   }
// }

// class StoryDetailPage extends StatelessWidget {
//   final String storyId;
//   const StoryDetailPage({Key? key, required this.storyId}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Success Story Details'),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.celebration, size: 64, color: Colors.blue),
//             const SizedBox(height: 16),
//             Text(
//               'Success Story ID: $storyId',
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text('This is a detailed view of success story $storyId'),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Go Back'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // 🔹 Model Class
// class SuccessStory {
//   final String id;
//   final String name;
//   final String details;
//   final String imageUrl;
//   final String company;
//   final String position;

//   SuccessStory({
//     required this.id,
//     required this.name,
//     required this.details,
//     required this.imageUrl,
//     required this.company,
//     required this.position,
//   });
// }


//--------- removed features section------------

// import 'package:flutter/material.dart';

// class SuccessStoryScreen extends StatefulWidget {
//   @override
//   _SuccessStoryScreenState createState() => _SuccessStoryScreenState();
// }

// class _SuccessStoryScreenState extends State<SuccessStoryScreen> {
//   final PageController _successStoryPageController = PageController(
//     viewportFraction: 0.7,
//     initialPage: 1,
//   );

//   int _currentSucessPage = 1;

//   final List<SuccessStory> successStories = [
//     SuccessStory(
//       id: '1',
//       name: 'John Doe',
//       details:
//           'Placed at Google as Senior Product Manager Cracked FAANG interview with 5 offers in hand, chose Meta with 3.5x salary hike,Placed at Google as Senior Product Manager with 3.5x salary hike',
//       imageUrl: 'assets/images/john.png',
//       company: 'Google',
//       position: 'Senior Product Manager',
//     ),
//     SuccessStory(
//       id: '2',
//       name: 'Sarah Smith',
//       details: 'Cracked FAANG interview with 5 offers in hand, chose Meta',
//       imageUrl: 'assets/images/sarah.png',
//       company: 'Meta',
//       position: 'Product Designer',
//     ),
//     SuccessStory(
//       id: '3',
//       name: 'Mike Johnson',
//       details: 'From startup to Microsoft with 4x package improvement',
//       imageUrl: 'assets/images/mike.png',
//       company: 'Microsoft',
//       position: 'Lead Engineer',
//     ),
//     SuccessStory(
//       id: '4',
//       name: 'Emily Brown',
//       details: 'Transitioned from non-tech to Amazon Product Manager role',
//       imageUrl: 'assets/images/emily.png',
//       company: 'Amazon',
//       position: 'Product Manager',
//     ),
//     SuccessStory(
//       id: '5',
//       name: 'David Wilson',
//       details: 'Got promoted to Director level at Uber within 2 years',
//       imageUrl: 'assets/images/david.png',
//       company: 'Uber',
//       position: 'Director of Product',
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _successStoryPageController.addListener(() {
//       setState(() {
//         _currentSucessPage = _successStoryPageController.page!.round();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _successStoryPageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 20),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 20),
//                   child: Text(
//                     'Success Stories',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: Text(
//                     'Real people, real results - get inspired by their journeys',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 _buildSuccessStory(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSuccessStory() {
//     return SizedBox(
//       height: 320,
//       child: PageView.builder(
//         controller: _successStoryPageController,
//         itemCount: successStories.length,
//         itemBuilder: (context, index) {
//           return _buildStoryCard(successStories[index], index);
//         },
//       ),
//     );
//   }

//   Widget _buildStoryCard(SuccessStory story, int index) {
//     final bool isCenterCard = index == _currentSucessPage;

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       margin: EdgeInsets.symmetric(
//         vertical: isCenterCard ? 10 : 30,
//         horizontal: 10,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: isCenterCard ? 15 : 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Material(
//           color: Colors.transparent,
//           child: InkWell(
//             onTap: () => _navigateToStoryDetail(story.id),
//             child: Container(
//               padding: EdgeInsets.all(isCenterCard ? 20 : 16),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   // 🔹 Profile Image
//                   Container(
//                     width: isCenterCard ? 80 : 60,
//                     height: isCenterCard ? 80 : 60,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: Colors.blue,
//                         width: isCenterCard ? 3 : 2,
//                       ),
//                       image: story.imageUrl.isNotEmpty
//                           ? DecorationImage(
//                               image: AssetImage(story.imageUrl),
//                               fit: BoxFit.cover,
//                             )
//                           : null,
//                     ),
//                     child: story.imageUrl.isEmpty
//                         ? Icon(
//                             Icons.person,
//                             color: Colors.grey[400],
//                             size: isCenterCard ? 35 : 25,
//                           )
//                         : null,
//                   ),
//                   const SizedBox(height: 10),

//                   // 🔹 Name
//                   Text(
//                     story.name,
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 16 : 14,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                     textAlign: TextAlign.center,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 4),

//                   // 🔹 Company & Position
//                   Text(
//                     '${story.position} at ${story.company}',
//                     style: TextStyle(
//                       fontSize: isCenterCard ? 12 : 10,
//                       color: Colors.blue[700],
//                       fontWeight: FontWeight.w600,
//                     ),
//                     textAlign: TextAlign.center,
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 2,
//                   ),
//                   const SizedBox(height: 8),

//                   // 🔹 Details (Scrollable inside fixed height)
//                   SizedBox(
//                     height: isCenterCard ? 40 : 20,
//                     child: SingleChildScrollView(
//                       physics: const BouncingScrollPhysics(),
//                       child: Text(
//                         '"${story.details}"',
//                         style: TextStyle(
//                           fontSize: isCenterCard ? 12 : 10,
//                           color: Colors.grey[700],
//                           height: 1.3,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),

//                   const Spacer(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _navigateToStoryDetail(String storyId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => StoryDetailPage(storyId: storyId),
//       ),
//     );
//   }
// }

// class StoryDetailPage extends StatelessWidget {
//   final String storyId;
//   const StoryDetailPage({Key? key, required this.storyId}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Success Story Details'),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.celebration, size: 64, color: Colors.blue),
//             const SizedBox(height: 16),
//             Text(
//               'Success Story ID: $storyId',
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text('This is a detailed view of success story $storyId'),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Go Back'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // 🔹 Model Class
// class SuccessStory {
//   final String id;
//   final String name;
//   final String details;
//   final String imageUrl;
//   final String company;
//   final String position;

//   SuccessStory({
//     required this.id,
//     required this.name,
//     required this.details,
//     required this.imageUrl,
//     required this.company,
//     required this.position,
//   });
// }


// --- removed spacer and text containt fix height-
import 'package:flutter/material.dart';

class SuccessStoryScreen extends StatefulWidget {
  const SuccessStoryScreen({super.key});

  @override
  _SuccessStoryScreenState createState() => _SuccessStoryScreenState();
}

class _SuccessStoryScreenState extends State<SuccessStoryScreen> {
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

  @override
  void initState() {
    super.initState();
    _successStoryPageController.addListener(() {
      setState(() {
        _currentSucessPage = _successStoryPageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _successStoryPageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Success Stories',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Real people, real results - get inspired by their journeys',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                _buildSuccessStory(),
              ],
            ),
          ),
        ),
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
        color: Colors.green.shade300,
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
                       fontFamily:'Almendra'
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
                          fontFamily:'Almendra'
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
}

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

// 🔹 Model Class
class SuccessStory {
  final String id;
  final String name;
  final String details;
  final String imageUrl;
  final String company;
  final String position;

  SuccessStory({
    required this.id,
    required this.name,
    required this.details,
    required this.imageUrl,
    required this.company,
    required this.position,
  });
}
