import 'package:flutter_riverpod/legacy.dart';
import 'package:mahendrapp/view_model/studentprofile_view_model.dart';




final studentViewModelProvider = ChangeNotifierProvider<StudentProfileViewModel>((ref) {
  return StudentProfileViewModel(ref); // Pass ref to constructor
});


