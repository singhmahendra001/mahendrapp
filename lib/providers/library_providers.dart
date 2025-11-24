import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mahendrapp/model/models.dart';


final trendingTutorialsProvider = Provider<List<Tutorial>>((ref) {
  return [
    Tutorial(id: '1', title: 'Ruby', category: 'Programming'),
    Tutorial(id: '2', title: 'Java', category: 'Technology'),
    Tutorial(id: '3', title: 'Python', category: 'Programming'),
    Tutorial(id: '4', title: 'SQL', category: 'Database'),
  ];
});

final learningPathsProvider = Provider<List<LearningPath>>((ref) {
  return [
    LearningPath(id: '1', title: 'Tutorials', type: 'resource'),
    LearningPath(id: '2', title: 'Cheat Sheet', type: 'resource'),
    LearningPath(id: '3', title: 'Podcast', type: 'resource'),
    LearningPath(id: '4', title: 'Blogs', type: 'resource'),
  ];
});

final popularBooksProvider = Provider<List<Book>>((ref) {
  return [
    Book(
      id: '1', 
      booktitle: 'Python Complete Reference', 
      bookdescription: 'Once you have their attention, then describe the current pain they are in. If you can describe the pain of the reader you can engage them in entertaining the idea of buying the book.',
      author: 'John Doe',
      imageUrl: 'https://m.media-amazon.com/images/I/71V4WAEIqyL.jpg', // Add image URL
    ),
    Book(
      id: '2', 
      booktitle: 'Data Science with Python', 
            bookdescription: 'Once you have their attention, then describe the current pain they are in. If you can describe the pain of the reader you can engage them in entertaining the idea of buying the book.',

      author: 'Jane Smith',
      imageUrl: 'https://m.media-amazon.com/images/I/81BHaSR+DcL._AC_UF1000,1000_QL80_.jpg',
    ),
      Book(
      id: '3', 
      booktitle: 'Android App Development', 
            bookdescription: 'Once you have their attention, then describe the current pain they are in. If you can describe the pain of the reader you can engage them in entertaining the idea of buying the book.',

      author: 'Sarah Wilson',
      imageUrl: 'https://cdn-media-1.freecodecamp.org/images/vR7aWSla12f76YFhyeZ6oracp62orQxC5oVD',
    ),
    Book(
      id: '4', 
      booktitle: 'Machine  Learning  System Design', 
            bookdescription: 'Once you have their attention, then describe the current pain they are in the book.',

      author: 'Mike Johnson',
      imageUrl: 'https://www.mygreatlearning.com/blog/wp-content/uploads/2023/11/machine-learning-yearning-book-232x300.webp',
    ),
  
  ];
});

final bottomSheetItemsProvider =
    StateNotifierProvider<BottomSheetItemsNotifier, List<BottomSheetItem>>(
  (ref) => BottomSheetItemsNotifier(),
);

class BottomSheetItemsNotifier extends StateNotifier<List<BottomSheetItem>> {
  BottomSheetItemsNotifier()
      : super([
          BottomSheetItem(title: 'Podcasts',bookdescription: '', isSelected: false),
          BottomSheetItem(title: 'Tutorials',bookdescription: '', isSelected: true),
          BottomSheetItem(title: 'Blogs', bookdescription: '',isSelected: false),
          BottomSheetItem(title: 'Cheat Sheets',bookdescription: '', isSelected: false),
        ]);

  void selectItem(BottomSheetItem item) {
    state = [
      for (final i in state)
        BottomSheetItem(
          title: i.title,
          bookdescription: i.bookdescription,
          isSelected: i.title == item.title,
        )
    ];
  }
}
