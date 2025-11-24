// providers/practice_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mahendrapp/model/models.dart';

final practiceStatsProvider = StateProvider<PracticeStats>((ref) {
  return PracticeStats(
    recentScore: 77,
    lastProjectName: "last shipped project name",
    progressPercentage: 0.77, // 77%
    totalPracticeSessions: 45,
    shippedProjects: 12,
  );
});

final practiceSectionsProvider = Provider<List<PracticeSection>>((ref) {
  return [
    PracticeSection(
      title: "Practice",
      subtitle: "See All Practice Sets...",
      iconPath: "assets/images/practicecode.png",
      
    ),
    PracticeSection(
      title: "Ship Code",
      subtitle: "Ship Your Code here...",
      iconPath: "assets/images/shipcode.png",
  
    ),
    PracticeSection(
      title: "Continue Practice",
      subtitle: "",
      iconPath: "assets/continue_icon.png",
  
    ),
  ];
});

// Provider for handling section clicks
final sectionClickProvider = StateProvider<String?>((ref) => null);

// Update your practice_provider.dart
final reviewCardProvider = Provider<ReviewCard>((ref) {
  return ReviewCard(
    title: "Review your practice",
    subtitle: "find your mistakes and improve your learning...", 
    iconPath: 'assets/images/reviewlogo.png',
    color: Colors.green,
    stats: ReviewStats(
      totalReviews: 24,
      mistakesFound: 12,
      improvementRate: 35,
    ),
  );
});

class ReviewCard {
  final String title;
  final String subtitle;
  final String iconPath;
  final Color color;
  final ReviewStats stats;

  ReviewCard({
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.color,
    required this.stats,
  });
}

class ReviewStats {
  final int totalReviews;
  final int mistakesFound;
  final int improvementRate;

  ReviewStats({
    required this.totalReviews,
    required this.mistakesFound,
    required this.improvementRate,
  });
}



//---practice screen page--providers

// Practice items data
final practiceItemsProvider = Provider<List<PracticeItem>>((ref) {
  return [
    PracticeItem(
      title: "Introduction to Python",
      subtitle: "Practice",
      category: "Programming",
      questions: 12,
      iconPath: "assets/python_icon.png",
      actionType: ActionType.navigateToPage,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),]
      
    ),
    PracticeItem(
      title: "Understanding Artificial Intelligence",
      subtitle: "Practice", 
      category: "AI",
      questions: 8,
      iconPath: "assets/ai_icon.png",
      actionType: ActionType.openBottomSheet,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),PracticeButton(
        title: "Mid Level Questions",
        level: "Intermediate",
        questionCount: 20,
        route: "/python_mid",
      ),
      PracticeButton(
        title: "Advanced Questions",
        level: "Advanced",
        questionCount: 10,
        route: "/python_advanced",
      ),
      PracticeButton(
        title: "List & Array Questions",
        level: "Intermediate",
        questionCount: 15,
        route: "/python_list_array",
      ),PracticeButton(
        title: "Mid Level Questions",
        level: "Intermediate",
        questionCount: 20,
        route: "/python_mid",
      ),]
    ),
    PracticeItem(
      title: "All SQL Questions Sets",
      subtitle: "Practice",
      category: "Database",
      questions: 15,
      iconPath: "assets/sql_icon.png",
      actionType: ActionType.openBottomSheet,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),
      PracticeButton(
        title: "Mid Level Questions",
        level: "Intermediate",
        questionCount: 20,
        route: "/python_mid",
      ),
      PracticeButton(
        title: "Advanced Questions",
        level: "Advanced",
        questionCount: 10,
        route: "/python_advanced",
      ),
      PracticeButton(
        title: "List & Array Questions",
        level: "Intermediate",
        questionCount: 15,
        route: "/python_list_array",
      ),
    ],

    ),
    PracticeItem(
      title: "Introduction to SQL",
      subtitle: "Practice All Quizs",
      category: "Database", 
      questions: 10,
      iconPath: "assets/sql_intro_icon.png",
      actionType: ActionType.navigateToPage,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),]
    ),
    PracticeItem(
      title: "Introduction to Power BI",
      subtitle: "Practice",
      category: "Data Visualization",
      questions: 7,
      iconPath: "assets/powerbi_icon.png",
      actionType: ActionType.openBottomSheet,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),]
    ),
    PracticeItem(
      title: "Intermediate level Questions",
      subtitle: "Practice",
      category: "Advanced",
      questions: 20,
      iconPath: "assets/intermediate_icon.png",
      actionType: ActionType.openBottomSheet,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ), PracticeButton(
        title: "Mid Level Questions",
        level: "Intermediate",
        questionCount: 20,
        route: "/python_mid",
      ),
      PracticeButton(
        title: "Advanced Questions",
        level: "Advanced",
        questionCount: 10,
        route: "/python_advanced",
      ),
      PracticeButton(
        title: "List & Array Questions",
        level: "Intermediate",
        questionCount: 15,
        route: "/python_list_array",
      ),]
    ),
     PracticeItem(
      title: "Understanding Artificial Intelligence",
      subtitle: "Practice", 
      category: "AI",
      questions: 8,
      iconPath: "assets/ai_icon.png",
      actionType: ActionType.navigateToPage,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),]
    ),
    PracticeItem(
      title: "All SQL Questions Sets",
      subtitle: "Practice",
      category: "Database",
      questions: 15,
      iconPath: "assets/sql_icon.png",
      actionType: ActionType.openBottomSheet,
       practiceButtons: [
      PracticeButton(
        title: "Basic Questions",
        level: "Beginner",
        questionCount: 15,
        route: "/python_basic",
      ),
      ]
    ),
  ];
});

// Filter state
final practiceFilterProvider = StateProvider<PracticeFilter>((ref) {
  return PracticeFilter(
    searchQuery: "",
    selectedCategory: "All",
  );
});

// Filtered practices
final filteredPracticesProvider = Provider<List<PracticeItem>>((ref) {
  final practices = ref.watch(practiceItemsProvider);
  final filter = ref.watch(practiceFilterProvider);
  
  var filtered = practices;
  
  // Apply search filter
  if (filter.searchQuery.isNotEmpty) {
    filtered = filtered.where((practice) =>
      practice.title.toLowerCase().contains(filter.searchQuery.toLowerCase()) ||
      practice.subtitle.toLowerCase().contains(filter.searchQuery.toLowerCase())
    ).toList();
  }
  
  // Apply category filter
  if (filter.selectedCategory != "All") {
    filtered = filtered.where((practice) => 
      practice.category == filter.selectedCategory
    ).toList();
  }
  
  return filtered;
});

// Total questions count
final totalquestionsProvider = Provider<int>((ref) {
  final practices = ref.watch(practiceItemsProvider);

  return practices.fold(0, (sum, practice) => sum + practice.questions);
});



// ---xxxxxx---------------Quiz Provider-------xxxxxx


final quizProvider = StateNotifierProvider<QuizNotifier, QuizState>((ref) {
  return QuizNotifier();
});

class QuizNotifier extends StateNotifier<QuizState> {
  QuizNotifier() : super(QuizState(questions: []));
  
  

  // Initialize quiz with questions
  void initializeQuiz(List<Question> questions) {
    state = QuizState(questions: questions);
  }

  // Select answer
  void selectAnswer(String answer) {
    final updatedAnswers = Map<int, String?>.from(state.userAnswers);
    updatedAnswers[state.currentQuestionIndex] = answer;
    
    state = state.copyWith(userAnswers: updatedAnswers);
  }

  
  void showFeedbackMessage(String message) {
  state = state.copyWith(
    feedbackMessage: message,
    showFeedback: true,
  );

  Future.delayed(Duration(seconds: 2), () {  // message visible for 2 seconds
    state = state.copyWith(showFeedback: false);
  });
}


  // Next question
  void nextQuestion() {
    if (state.currentQuestionIndex < state.questions.length - 1) {
      state = state.copyWith(currentQuestionIndex: state.currentQuestionIndex + 1);
    } else {
      _calculateScore();
    }
  }

  // Previous question
  void previousQuestion() {
    if (state.currentQuestionIndex > 0) {
      state = state.copyWith(currentQuestionIndex: state.currentQuestionIndex - 1);
    }
  }

  // Calculate final score
  void _calculateScore() {
    int calculatedScore = 0;
    
    for (int i = 0; i < state.questions.length; i++) {
      final userAnswer = state.userAnswers[i];
      final correctAnswer = state.questions[i].correctAnswer;
      
      if (userAnswer == correctAnswer) {
        calculatedScore++;
      }
    }

    state = state.copyWith(
      isQuizCompleted: true,
      score: calculatedScore,
    );
  }

  // Restart quiz
  void restartQuiz() {
    state = QuizState(questions: state.questions);
  }

  // Check if answer is correct for current question
  bool isAnswerCorrect(String answer) {
    return answer == state.currentQuestion.correctAnswer;
  }

  // Get user's selected answer for current question
  String? get selectedAnswer => state.userAnswers[state.currentQuestionIndex];



  
}
