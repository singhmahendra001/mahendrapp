import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/providers/library_providers.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenSize = MediaQuery.of(context).size;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(toolbarHeight: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: screenSize.width * 0.02,
            vertical: screenSize.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              const HeaderSection(),
              SizedBox(height: screenSize.height * 0.03),
              
              // Trending Tutorials Section
              const TrendingTutorialsSection(),
              SizedBox(height: screenSize.height * 0.04),
              
              // Learning Paths Section
               LearningPathsSection(),
              SizedBox(height: screenSize.height * 0.04),
              
              // Popular Books Section
               PopularBooksSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Text(
      'Library',
      style: GoogleFonts.aBeeZee(
        fontSize: screenWidth * 0.08, // 8% of screen width
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }
}


class TrendingTutorialsSection extends ConsumerWidget {
  const TrendingTutorialsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tutorials = ref.watch(trendingTutorialsProvider);
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        _buildSectionHeader(context),
        SizedBox(height: screenSize.height * 0.02),
        
        // Grid View
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isTablet ? 3 : 2,
            crossAxisSpacing: screenSize.width * 0.03,
            mainAxisSpacing: screenSize.height * 0.02,
            childAspectRatio: isTablet ? 2.5 : 3.0,
          ),
          itemCount: tutorials.length,
          itemBuilder: (context, index) {
            final tutorial = tutorials[index];
            return _buildTutorialCard(context, tutorial, index);
          },
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Trending Tutorials',
          style: GoogleFonts.aBeeZee(
            fontSize: screenWidth * 0.05, // 5% of screen width
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        GestureDetector(
          onTap: () {
            // Navigate to see all page
          },
          child: Text(
            'See All',
            style: GoogleFonts.aBeeZee(
              fontSize: screenWidth * 0.035, // 3.5% of screen width
              color: Colors.blue,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTutorialCard(BuildContext context, Tutorial tutorial, int index) {
    final screenSize = MediaQuery.of(context).size;
    
    final isTablet = screenSize.width > 600;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DummyPage(title: '${tutorial.title} Tutorial'),
          ),
        );
      },
      child: Container(
      
        padding: EdgeInsets.symmetric(
          horizontal: screenSize.width * 0.04,
          vertical: screenSize.height * 0.015,
        ),
        decoration: BoxDecoration(
          color: _getCardColor(index),
          borderRadius: BorderRadius.circular(screenSize.width * 0.03),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Left Icon
            FaIcon(
              tutorialIcons[tutorial.title] ?? FontAwesomeIcons.book,
              color: Colors.white,
              size: screenSize.width * 0.06, // 6% of screen width
            ),
            
            SizedBox(width: screenSize.width * 0.03),
            
            // Right Text
            Expanded(
              child: Text(
                tutorial.title,
                style: GoogleFonts.aBeeZee(
                  fontSize: screenSize.width * 0.04, // 4% of screen width
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCardColor(int index) {
    final colors = [
      Colors.purple.shade600,
      Colors.black,
      Colors.green.shade600,
      Colors.amber.shade600,
    ];
    return colors[index % colors.length];
  }
}

final Map<String, IconData> tutorialIcons = {
  "Python": FontAwesomeIcons.python,
  "Ruby": FontAwesomeIcons.gem,
  "Java": FontAwesomeIcons.java,
  "Flutter": FontAwesomeIcons.mobileScreen,
  "JavaScript": FontAwesomeIcons.js,
  "Node.js": FontAwesomeIcons.nodeJs,
  "C++": FontAwesomeIcons.code,
  "HTML": FontAwesomeIcons.html5,
  "CSS": FontAwesomeIcons.css3Alt,
};

class LearningPathsSection extends ConsumerWidget {
  const LearningPathsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final learningPaths = ref.watch(learningPathsProvider);
    final screenSize = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Learning paths',
          style: GoogleFonts.aBeeZee(
            fontSize: screenSize.width * 0.05,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: screenSize.height * 0.02),

        // FIXED HEIGHT
        SizedBox(
          height: screenSize.height * 0.055,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: learningPaths.length,
            separatorBuilder: (context, index) =>
                SizedBox(width: screenSize.width * 0.04),
            itemBuilder: (context, index) {
              final path = learningPaths[index];
              return _buildLearningPathItem(context, path);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLearningPathItem(BuildContext context, LearningPath path) {
    final screenSize = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DummyPage(title: '${path.title} Learning Path'),
          ),
        );
      },
      child: Container(
      
        padding: EdgeInsets.symmetric(
          horizontal: screenSize.width * 0.05,
          vertical: screenSize.height * 0.005,
        ),
        decoration: BoxDecoration(
          // color: Colors.grey.shade100,
          color: const Color(0xFFffe6ff),
          borderRadius: BorderRadius.circular(screenSize.width * 0.06),
          border: Border.all(color: Color(0xFFffe6ff)),
        ),
        child: Row(
          children: [
            FaIcon(
              learningPathIcons[path.title] ?? FontAwesomeIcons.book,
              color: Colors.black87,
              size: screenSize.width * 0.05,
            ),

            SizedBox(width: screenSize.width * 0.03),

            Text(
              path.title,
              style: GoogleFonts.aBeeZee(
                fontSize: screenSize.width * 0.040,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
final Map<String, IconData>  learningPathIcons= {
  "Podcast": FontAwesomeIcons.podcast,
  "Blogs": FontAwesomeIcons.blog,
  "Tutorials": FontAwesomeIcons.video,
  "Cheat Sheets": FontAwesomeIcons.noteSticky,

};

class PopularBooksSection extends ConsumerWidget {
  const PopularBooksSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final books = ref.watch(popularBooksProvider);
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Text(
          'Popular Books',
          style: GoogleFonts.aBeeZee(
            fontSize: screenSize.width * 0.05,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: screenSize.height * 0.02),
        
        // Grid View
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isLandscape 
                ? 4 
                : isTablet 
                    ? 3 
                    : 2,
            crossAxisSpacing: screenSize.width * 0.03,
            mainAxisSpacing: screenSize.height * 0.02,
            childAspectRatio: isTablet ? .75 : .70,
          ),
          itemCount: books.length,
          itemBuilder: (context, index) {
            final book = books[index];
            return _buildBookCard(context, book);
          },
        ),
      ],
    );
  }

Widget _buildBookCard(BuildContext context, Book book) {
  final screenSize = MediaQuery.of(context).size;

  return GestureDetector(
    onTap: () {
      _showBookBottomSheet(context, book);
    },
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenSize.width * 0.03),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          // Image covering 70% of card height
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(screenSize.width * 0.03),
                topRight: Radius.circular(screenSize.width * 0.03),
              ),
              child: Image.network(
                book.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // Book details in remaining 30% space
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.all(screenSize.width * 0.02),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    book.booktitle,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenSize.width * 0.035,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // Author removed as requested
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

  void _showBookBottomSheet(BuildContext context, Book book) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookBottomSheet(book: book),
    );
  }
}
class BookBottomSheet extends ConsumerWidget {
  final Book book;

  const BookBottomSheet({super.key, required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenSize = MediaQuery.of(context).size;

    // 🔥 Riverpod: Learn the list from provider
    final items = ref.watch(bottomSheetItemsProvider);

    return Container(
      height: screenSize.height * 0.7,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(screenSize.width * 0.05),
          topRight: Radius.circular(screenSize.width * 0.05),
        ),
      ),
      child: Column(
        children: [
          // Drag handle
          Container(
            margin: EdgeInsets.only(
              top: screenSize.height * 0.015,
              bottom: screenSize.height * 0.01,
            ),
            width: screenSize.width * 0.1,
            height: screenSize.height * 0.005,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(screenSize.width * 0.01),
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(screenSize.width * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.booktitle,
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenSize.width * 0.06,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: screenSize.height * 0.02),

                  Text(
                    // 'Google ADK Visual Agent Builder',
                    book.bookdescription,
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenSize.width * 0.04,
                      fontWeight: FontWeight.normal,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: screenSize.height * 0.015),

                  // 🔥 List Using Provider
                  Column(
                    children: items
                        .map((item) => _buildListItem(context, item, ref))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- List Item ---
  Widget _buildListItem(
      BuildContext context, BottomSheetItem item, WidgetRef ref) {
    final screenSize = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        // ref.read(bottomSheetItemsProvider.notifier).selectItem(item);
        Navigator.push(context, MaterialPageRoute(builder: (context)=>DummyPage(title: '${item.title} Tutorial')));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: screenSize.height * 0.015),
        padding: EdgeInsets.symmetric(
          horizontal: screenSize.width * 0.04,
          vertical: screenSize.height * 0.015,
        ),
        decoration: BoxDecoration(
          color: item.isSelected ? Colors.blue.shade50 : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(screenSize.width * 0.03),
          border: Border.all(
            color: item.isSelected ? Colors.blue : Colors.grey.shade300,
            width: 1.3,
          ),
        ),
        child: Row(
          children: [
            FaIcon(
              learningPathIcons[item.title] ?? FontAwesomeIcons.book,
              color: Colors.black87,
              size: screenSize.width * 0.05,
            ),
            SizedBox(width: screenSize.width * 0.04),
            Expanded(
              child: Text(
                item.title,
                style: GoogleFonts.aBeeZee(
                  fontSize: screenSize.width * 0.04,
                  fontWeight:
                      item.isSelected ? FontWeight.bold : FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            if (item.isSelected)
              FaIcon(
                FontAwesomeIcons.check,
                color: Colors.blue,
                size: screenSize.width * 0.045,
              ),
          ],
        ),
      ),
    );
  }
}


class DummyPage extends StatelessWidget {
  final String title;

  const DummyPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.aBeeZee(
            fontSize: screenSize.width * 0.045,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: screenSize.width * 0.15,
              color: Colors.green,
            ),
            SizedBox(height: screenSize.height * 0.02),
            Text(
              'Welcome to $title',
              style: GoogleFonts.aBeeZee(
                fontSize: screenSize.width * 0.05,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: screenSize.height * 0.01),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.1),
              child: Text(
                'This is a dummy page for $title',
                style: GoogleFonts.aBeeZee(
                  fontSize: screenSize.width * 0.04,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}