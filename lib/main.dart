import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mahendrapp/repository/curvedbottom.dart';


// Add this to your main.dart to test responsiveness
// void main() {
//   runApp(
//     DevicePreview(
//       enabled: kDebugMode,
//       builder: (context) => const MyApp(),
//     ),
//   );
// }
// void main() {
//   runApp(const MyApp());
// }

//---xxxxx-----For Riverpod State Management-----xxxxx---//
void main() {
  runApp(const ProviderScope(child: MyApp())); // Wrap with ProviderScope
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  // get community => null;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
        // final repository = CourseRepository(); // <-- Add this line

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

     home:Curvedbottom()
    // home :MentorsScreen()
    // home: SuccessStoryScreen(),
  
    // home: ProfileScreen(),
    // home: Mentorprofile(userId: '1'),
    // home: MentorProfile2(userId: '1'),
    // home: Learncode(),
  
    
    );
  }
}
