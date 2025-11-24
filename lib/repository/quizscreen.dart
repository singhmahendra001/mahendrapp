// screens/quiz_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahendrapp/model/models.dart';
import 'package:mahendrapp/providers/buildpageprovider.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final PracticeButton practiceButton;
  final List<Question> questions;

  const QuizScreen({
    super.key,
    required this.practiceButton,
    required this.questions,
  });

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize quiz when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(quizProvider.notifier).initializeQuiz(widget.questions);
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizState = ref.watch(quizProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // title: Text(widget.practiceButton.title ,style: GoogleFonts.aBeeZee(fontSize: 22),),
        // // backgroundColor: Colors.blue,
        // backgroundColor: Colors.amber,
        // foregroundColor: Colors.white,
        // elevation: 0,
        toolbarHeight: 0,
      ),
      body: quizState.isQuizCompleted
          ? _buildResultsScreen(quizState)
          : _buildQuizScreen(quizState),
    );
  }

//   Widget _buildQuizScreen(QuizState quizState) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final currentQuestion = quizState.currentQuestion;

//     return Padding(
//       padding: EdgeInsets.all(screenWidth * 0.04),
//       child: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Progress Bar
//             _buildProgressBar(quizState, screenWidth),

//             SizedBox(height: screenWidth * 0.05),

//             // Question Number
//             Text(
//               "Question ${quizState.currentQuestionIndex + 1}/${quizState.totalQuestions}",
//               style: GoogleFonts.aBeeZee(
//                 fontSize: screenWidth * 0.04,
//                 color: Colors.grey[700],
//                 fontWeight: FontWeight.w600,
//               ),
//             ),

//             SizedBox(height: screenWidth * 0.02),

//             // Question Text
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       currentQuestion.questionText,
//                       style: GoogleFonts.aBeeZee(
//                         fontSize: screenWidth * 0.05,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     _buildFeedbackMessage(quizState, screenWidth),

//                     SizedBox(height: screenWidth * 0.06),

//                     // Options
//                     // _buildOptions(currentQuestion, quizState),
//                    // ...existing code...
//             // Options
//             // _buildOptions(currentQuestion, quizState),
//             Stack(
//               children: [
//                 Positioned(
//                   top: 0,
//                   left: 0,
//                   right: 0,
                  
//                   child: _buildFeedbackMessage(quizState, screenWidth),
//                 ),
//                 Column(
//                   children: [
//                     // question UI
//                     _buildOptions(currentQuestion, quizState),
//                   ],
//                 ),
//               ],
//             ),
// // ...existing code...
//                   ],
//                 ),
//               ),
//             ),

//             // Navigation Buttons
//             _buildNavigationButtons(quizState),
//           ],
//         ),
//       ),
//     );
//   }

// ...existing code...
  Widget _buildQuizScreen(QuizState quizState) {
    final screenWidth = MediaQuery.of(context).size.width;
    final currentQuestion = quizState.currentQuestion;

    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.04),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Bar
            _buildProgressBar(quizState, screenWidth),

            SizedBox(height: screenWidth * 0.05),

            // Question Number
            Text(
              "Question ${quizState.currentQuestionIndex + 1}/${quizState.totalQuestions}",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.04,
                color: Colors.grey[700],
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: screenWidth * 0.02),

            // Question Text
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentQuestion.questionText,
                      style: GoogleFonts.aBeeZee(
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: screenWidth * 0.06),

                    // Options (now shows inline feedback above the selected option)
                    _buildOptions(currentQuestion, quizState),

                  ],
                ),
              ),
            ),

            // Navigation Buttons
            _buildNavigationButtons(quizState),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar(QuizState quizState, double screenWidth) {
    final progress =
        (quizState.currentQuestionIndex + 1) / quizState.totalQuestions;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
        ),
        SizedBox(height: screenWidth * 0.02),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "${(progress * 100).toInt()}% Completed",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.035,
                color: Colors.grey[600],
              ),
            ),
            Text(
              "${quizState.currentQuestionIndex + 1}/${quizState.totalQuestions}",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.035,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Widget _buildOptions(Question question, QuizState quizState) {
  //   final screenWidth = MediaQuery.of(context).size.width;
  //   final quizNotifier = ref.read(quizProvider.notifier);
  //   final selectedAnswer =
  //       quizState.userAnswers[quizState.currentQuestionIndex];

  //   return Column(
  //     children: question.options.asMap().entries.map((entry) {
  //       final index = entry.key;
  //       final option = entry.value;
  //       final isSelected = selectedAnswer == option;
  //       final isCorrect = option == question.correctAnswer;

  //       return GestureDetector(
  //         // onTap: () {
  //         //   if (!isSelected) {
  //         //     quizNotifier.selectAnswer(option);
  //         //   }
  //         // },
  //         onTap: () {
  //           if (!isSelected) {
  //             quizNotifier.selectAnswer(option);

  //             if (isCorrect) {
  //               quizNotifier.showFeedbackMessage("Good job!");
  //             } else {
  //               quizNotifier.showFeedbackMessage("That's not correct!");
  //             }
  //           }
  //         },

  //         child: Container(
  //           width: double.infinity,
  //           margin: EdgeInsets.only(bottom: screenWidth * 0.03),
  //           padding: EdgeInsets.all(screenWidth * 0.04),
  //           decoration: BoxDecoration(
  //             color: isSelected
  //                 ? (isCorrect ? Colors.green.shade100 : Colors.red.shade100)
  //                 : Colors.grey[50],
  //             borderRadius: BorderRadius.circular(screenWidth * 0.03),
  //             border: Border.all(
  //               color: isSelected
  //                   ? (isCorrect ? Colors.green : Colors.red)
  //                   : Colors.grey[200]!,
  //               width: 2,
  //             ),
  //           ),
  //           child: Row(
  //             children: [
  //               Container(
  //                 width: screenWidth * 0.06,
  //                 height: screenWidth * 0.06,
  //                 decoration: BoxDecoration(
  //                   color: isSelected
  //                       ? (isCorrect ? Colors.green : Colors.red)
  //                       : Colors.grey[300],
  //                   shape: BoxShape.circle,
  //                 ),
  //                 child: Center(
  //                   child: Text(
  //                     String.fromCharCode(65 + index), // A, B, C, D
  //                     style: GoogleFonts.aBeeZee(
  //                       color: isSelected ? Colors.white : Colors.black87,
  //                       fontSize: screenWidth * 0.03,
  //                       fontWeight: FontWeight.bold,
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //               SizedBox(width: screenWidth * 0.04),
  //               Expanded(
  //                 child: Text(
  //                   option,
  //                   style: GoogleFonts.aBeeZee(
  //                     fontSize: screenWidth * 0.038,
  //                     color: Colors.black87,
  //                     fontWeight: isSelected
  //                         ? FontWeight.w600
  //                         : FontWeight.normal,
  //                   ),
  //                 ),
  //               ),
  //               if (isSelected)
  //                 Icon(
  //                   isCorrect ? Icons.check_circle : Icons.cancel,
  //                   color: isCorrect ? Colors.green : Colors.red,
  //                   size: screenWidth * 0.05,
  //                 ),
  //             ],
  //           ),
  //         ),
  //       );
  //     }).toList(),
  //   );
  // }

  
  Widget _buildOptions(Question question, QuizState quizState) {
    final screenWidth = MediaQuery.of(context).size.width;
    final quizNotifier = ref.read(quizProvider.notifier);
    final selectedAnswer =
        quizState.userAnswers[quizState.currentQuestionIndex];

    // Build a list where, when an option is selected and showFeedback==true,
    // the inline feedback widget is inserted immediately before that option.
    final List<Widget> children = [];

    for (var entry in question.options.asMap().entries) {
      final index = entry.key;
      final option = entry.value;
      final isSelected = selectedAnswer == option;
      final isCorrect = option == question.correctAnswer;

      // insert inline feedback before the selected option (only when feedback is enabled)
      if (isSelected && quizState.showFeedback) {
        children.add(_buildInlineFeedback(
          quizState.feedbackMessage,
          screenWidth,
          true,
          isCorrect,
        ));
      }

      // option tile
      children.add(
        GestureDetector(
          onTap: () {
            if (!isSelected) {
              quizNotifier.selectAnswer(option);

              if (isCorrect) {
                quizNotifier.showFeedbackMessage("Good job!");
              } else {
                quizNotifier.showFeedbackMessage("That's not correct!");
              }
            }
          },
          child: Container(
            width: double.infinity,
            margin: EdgeInsets.only(bottom: screenWidth * 0.03),
            padding: EdgeInsets.all(screenWidth * 0.04),
            decoration: BoxDecoration(
              color: isSelected
                  ? (isCorrect ? Colors.green.shade100 : Colors.red.shade100)
                  : Colors.grey[50],
              borderRadius: BorderRadius.circular(screenWidth * 0.03),
              border: Border.all(
                color: isSelected
                    ? (isCorrect ? Colors.green : Colors.red)
                    : Colors.grey[200]!,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: screenWidth * 0.06,
                  height: screenWidth * 0.06,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (isCorrect ? Colors.green : Colors.red)
                        : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(65 + index), // A, B, C, D
                      style: GoogleFonts.aBeeZee(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontSize: screenWidth * 0.03,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: screenWidth * 0.04),
                Expanded(
                  child: Text(
                    option,
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenWidth * 0.038,
                      color: Colors.black87,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.cancel,
                    color: isCorrect ? Colors.green : Colors.red,
                    size: screenWidth * 0.05,
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(children: children);
  }

  // Widget _buildFeedbackMessage(QuizState state, double screenWidth) {
  //   return AnimatedPositioned(
  //     duration: Duration(milliseconds: 2000),
  //     curve: Curves.easeOut,
  //     left: state.showFeedback ? 20 : -screenWidth, // slide in/out
  //     top: 10,

  //     child: Material(
  //       elevation: 6,
  //       borderRadius: BorderRadius.circular(12),
  //       child: Container(
  //         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
  //         decoration: BoxDecoration(
  //           color: Colors.green,
  //           borderRadius: BorderRadius.circular(12),
  //         ),
  //         child: Text(
  //           state.feedbackMessage,
  //           style: TextStyle(
  //             fontSize: 16,
  //             fontWeight: FontWeight.bold,
  //             color: Colors.black87,
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
Widget _buildInlineFeedback(
  String message,
  double screenWidth,
  bool visible,
  bool isGood,
) {
  return LayoutBuilder(
    builder: (context, constraints) {
      return AnimatedSlide(
        // Moves completely off-screen based on actual screen width
        offset: visible ? Offset.zero : Offset(-constraints.maxWidth / screenWidth * 1.5, 0),
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: visible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 900),
          child: Container(
            width: double.infinity,
            margin: EdgeInsets.only(bottom: screenWidth * 0.025),
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(12),
              color: isGood ? Colors.green.shade600 : Colors.red.shade600,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04,
                  vertical: screenWidth * 0.025,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isGood ? Icons.check_circle : Icons.cancel,
                          color: Colors.white,
                          size: screenWidth * 0.05,
                        ),
                        SizedBox(width: screenWidth * 0.03),
                        Text(
                          message,
                          style: GoogleFonts.aBeeZee(
                            color: Colors.white,
                            fontSize: screenWidth * 0.035,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Icon(Icons.arrow_forward_ios,
                        color: Colors.white, size: 14),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}



  Widget _buildNavigationButtons(QuizState quizState) {
    final screenWidth = MediaQuery.of(context).size.width;
    final quizNotifier = ref.read(quizProvider.notifier);

    return Row(
      children: [
        // Previous Button
        if (quizState.currentQuestionIndex > 0)
          Expanded(
            child: ElevatedButton(
              onPressed: () => quizNotifier.previousQuestion(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black87,
                padding: EdgeInsets.symmetric(vertical: screenWidth * 0.035),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(screenWidth * 0.02),
                ),
              ),
              child: Text(
                "Previous",
                style: GoogleFonts.aBeeZee(fontSize: screenWidth * 0.04),
              ),
            ),
          ),

        if (quizState.currentQuestionIndex > 0)
          SizedBox(width: screenWidth * 0.03),

        // Next/Submit Button
        Expanded(
          child: ElevatedButton(
            onPressed: quizState.isAnswerSelected
                ? () => quizNotifier.nextQuestion()
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.greenAccent.shade700,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: screenWidth * 0.035),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(screenWidth * 0.02),
              ),
            ),
            child: Text(
              quizState.isLastQuestion ? "Submit" : "Next",
              style: GoogleFonts.aBeeZee(fontSize: screenWidth * 0.04),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultsScreen(QuizState quizState) {
    final screenWidth = MediaQuery.of(context).size.width;
    final quizNotifier = ref.read(quizProvider.notifier);
    final percentage = (quizState.score / quizState.totalQuestions) * 100;

    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Center(
        child: Column(
          
          children: [
            // Result Icon
            // Container(
            //   width: screenWidth * 0.25,
            //   height: screenWidth * 0.25,
            //   decoration: BoxDecoration(
            //     color: percentage >= 60
            //         ? Colors.green.shade100
            //         : Colors.orange.shade100,
            //     shape: BoxShape.circle,
            //   ),
            //   child: Icon(
            //     // percentage >= 60 ? Icons.emoji_events : Icons.auto_mode,
            //     percentage >= 60 ? Icons.emoji_events : Icons.auto_mode,
            //     color: percentage >= 60 ? Colors.green : Colors.orange,
            //     size: screenWidth * 0.12,
            //   ),
            // ),
        
            SizedBox(height: screenWidth * 0.06),
        
            // Score Text
            Text(
              "Quiz Completed!",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
        
            SizedBox(height: screenWidth * 0.03),
        
            Text(
              "You scored:",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.045,
                color: Colors.grey[600],
              ),
            ),
        
            SizedBox(height: screenWidth * 0.02),
        
            Text(
              "${quizState.score}/${quizState.totalQuestions}",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.08,
                fontWeight: FontWeight.bold,
                color: percentage >= 60 ? Colors.green : Colors.orange,
              ),
            ),
        
            SizedBox(height: screenWidth * 0.01),
        
            Text(
              "(${percentage.toStringAsFixed(1)}%)",
              style: GoogleFonts.aBeeZee(
                fontSize: screenWidth * 0.04,
                color: Colors.greenAccent.shade700,
              ),
            ),
        
            SizedBox(height: screenWidth * 0.06),
        
            // Performance Message
            Container(
              padding: EdgeInsets.all(screenWidth * 0.04),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(screenWidth * 0.03),
              ),
              child: Text(
                percentage >= 80
                    ? "Excellent! 🎉"
                    : percentage >= 60
                    ? "Good job! 👍"
                    : percentage >= 40
                    ? "Not bad! 💪"
                    : "Keep practicing! 📚",
                style: GoogleFonts.aBeeZee(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ),
        
            SizedBox(height: screenWidth * 0.08),
        
            // Action Buttons
            Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    quizNotifier.restartQuiz();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent.shade700,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.06,
                      vertical: screenWidth * 0.03,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.02),
                    ),
                  ),
                  child: Text(
                    "Restart Quiz",
                    style: GoogleFonts.aBeeZee(fontSize: screenWidth * 0.04),
                  ),
                ),
        
                SizedBox(height: screenWidth * 0.03),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                IconButton(onPressed: (){
                    Navigator.pop(context);
                }, icon: Icon(FontAwesomeIcons.reply,color: Colors.blue,)),
                SizedBox(height: screenWidth * 0.03),
                  TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Back to Practice",
                    style: GoogleFonts.aBeeZee(
                      fontSize: screenWidth * 0.04,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
