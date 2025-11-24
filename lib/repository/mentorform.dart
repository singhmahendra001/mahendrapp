import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

class MentorForm extends StatefulWidget {
  const MentorForm({super.key});

  @override
  State<MentorForm> createState() => _MentorFormState();
}

class _MentorFormState extends State<MentorForm> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = Uuid();
  final ImagePicker _imagePicker = ImagePicker();

  // Text Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final roleController = TextEditingController();
  final companyController = TextEditingController();
  final educationController = TextEditingController();
  final skillsController = TextEditingController();
  final aboutController = TextEditingController();

  String gender = '';
  File? profileImage;
  File? backgroundImage;
  bool _isSubmitting = false;

  Future<void> _pickImage(bool isProfile) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1500,
      );
      
      if (pickedFile != null) {
        setState(() {
          if (isProfile) {
            profileImage = File(pickedFile.path);
          } else {
            backgroundImage = File(pickedFile.path);
          }
        });
      }
    } catch (e) {
      _showSnackBar('Failed to pick image: ${e.toString()}');
    }
  }

  void _removeImage(bool isProfile) {
    setState(() {
      if (isProfile) {
        profileImage = null;
      } else {
        backgroundImage = null;
      }
    });
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      _showSnackBar('Please fill all required fields correctly');
      return;
    }

    if (gender.isEmpty) {
      _showSnackBar('Please select your gender');
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    try {
      // TODO: Add your actual form submission logic here
      // await _saveMentorData();
      
      _showSuccessDialog();
      _resetForm();
    } catch (e) {
      _showSnackBar('Submission failed: ${e.toString()}');
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 28),
            SizedBox(width: 12),
            Text('Success!', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text(
          'Your mentor application has been submitted successfully. Our team will review your profile and get back to you soon.',
          style: TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop(); // Go back to previous screen
            },
            child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      profileImage = null;
      backgroundImage = null;
      gender = '';
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        toolbarHeight: 45,
        title: const Text(
          'Fill Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: Colors.black87,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, size: 24),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          // TextButton.icon(
          //   onPressed: _resetForm,
          //   icon: const Icon(Icons.refresh_rounded, size: 18),
          //   label: const Text('Reset'),
          //   style: TextButton.styleFrom(foregroundColor: Colors.black),
          // ),
           Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ElevatedButton(
              onPressed: _resetForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(70, 30),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Reset',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(8),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Profile Card
                _buildProfileCard(),
                const SizedBox(height: 24),
                
                // Personal Information Card
                _buildPersonalInfoCard(),
                const SizedBox(height: 20),
                
                // Professional Information Card
                _buildProfessionalInfoCard(),
                const SizedBox(height: 20),
                
                // About Section Card
                _buildAboutCard(),
                const SizedBox(height: 30),
                
                // Submit Button
                _buildSubmitButton(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            // Background Image Section
            Stack(
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    // color:const Color(0xFFe6e6ff),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    image: backgroundImage != null
                        ? DecorationImage(
                            image: FileImage(backgroundImage!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: backgroundImage == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.photo_library_rounded, 
                                size: 40, color: Colors.blue.shade300),
                            const SizedBox(height: 8),
                            Text(
                              'Add Cover Photo',
                              style: TextStyle(
                                color: Colors.blue.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      : null,
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: _buildImageActionButton(
                    onTap: () => backgroundImage != null 
                        ? _removeImage(false) 
                        : _pickImage(false),
                    icon: backgroundImage != null ? Icons.delete : Icons.camera_alt,
                    color: backgroundImage != null ? Colors.red : Colors.green,
                  ),
                ),
              ],
            ),
            
            // Profile Image Section
            Stack(
              clipBehavior: Clip.none,
              children: [
                const SizedBox(height: 40),
                Positioned(
                  top: -70,
                  left: -165,
                  child: Stack(
                    children: [
                      Container(
                        width: 115,
                        height: 115,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: profileImage != null 
                              ? FileImage(profileImage!) 
                              : null,
                          child: profileImage == null
                              ? Icon(Icons.person_rounded, 
                                  size: 40, color: Colors.grey.shade400)
                              : null,
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 4,
                        child: _buildImageActionButton(
                          onTap: () => profileImage != null 
                              ? _removeImage(true) 
                              : _pickImage(true),
                          icon: profileImage != null ? Icons.delete : Icons.camera_alt,
                          color: profileImage != null ? Colors.red : Colors.green,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 40),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 20),
            //   child: Text(
            //     'Add a professional profile and cover photo to stand out',
            //     textAlign: TextAlign.center,
            //     style: TextStyle(
            //       color: Colors.grey.shade600,
            //       fontSize: 13,
            //     ),
            //   ),
            // ),
            // const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildImageActionButton({
    required VoidCallback onTap,
    required IconData icon,
    required Color color,
    double size = 22,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: size, color: color),
      ),
    );
  }

  Widget _buildPersonalInfoCard() {
    return _buildSectionCard(
      icon: Icons.person_outline_rounded,
      title: 'Personal Information',
      children: [
        _buildCustomTextField(
          controller: nameController,
          label: 'Full Name',
          icon: Icons.person_rounded,
          isRequired: true,
        ),
        const SizedBox(height: 16),
        _buildCustomTextField(
          controller: emailController,
          label: 'Email Address',
          icon: Icons.email_rounded,
          keyboardType: TextInputType.emailAddress,
          isRequired: true,
        ),
        const SizedBox(height: 20),
        
        // Gender Selection
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.female_rounded, size: 18, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                Text(
                  'Gender',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
                Text(' *', style: TextStyle(color: Colors.red.shade400)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildGenderOption('male', 'Male', Icons.male_rounded),
                const SizedBox(width: 12),
                _buildGenderOption('female', 'Female', Icons.female_rounded),
                const SizedBox(width: 12),
                _buildGenderOption('others', 'Others', Icons.transgender_rounded),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfessionalInfoCard() {
    return _buildSectionCard(
      icon: Icons.work_outline_rounded,
      title: 'Professional Information',
      children: [
        _buildCustomTextField(
          controller: roleController,
          label: 'Current Role/Position',
          icon: Icons.work_rounded,
          isRequired: true,
        ),
        const SizedBox(height: 16),
        _buildCustomTextField(
          controller: companyController,
          label: 'Company/Organization',
          icon: Icons.business_rounded,
        ),
        const SizedBox(height: 16),
        _buildCustomTextField(
          controller: educationController,
          label: 'Education & Qualifications',
          icon: Icons.school_rounded,
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        _buildCustomTextField(
          controller: skillsController,
          label: 'Skills & Expertise',
          icon: Icons.code_rounded,
          hintText: 'e.g., Flutter, UI/UX Design, Business Strategy...',
        ),
      ],
    );
  }

  Widget _buildAboutCard() {
    return _buildSectionCard(
      icon: Icons.description_outlined,
      title: 'About You',
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.edit_rounded, size: 18, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                Text(
                  'Bio/Introduction',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: TextFormField(
                controller: aboutController,
                minLines: 4,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: 'Tell us about your experience, teaching style, and what makes you a great mentor...',
                  hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'This will be visible to potential mentees',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20, color: Colors.blue.shade700),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Section Content
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isRequired = false,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey.shade600),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            if (isRequired) 
              Text(' *', style: TextStyle(color: Colors.red.shade400)),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey.shade500),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            style: const TextStyle(fontSize: 14),
            validator: isRequired
                ? (value) => value!.isEmpty ? 'Please enter $label' : null
                : null,
          ),
        ),
      ],
    );
  }

  Widget _buildGenderOption(String value, String label, IconData icon) {
    final isSelected = gender == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => gender = value),
        child: Container(
          height: 38,
          decoration: BoxDecoration(
            color: isSelected ? Colors.green.shade50 : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Colors.green : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.green.shade700 : Colors.grey.shade600,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.green.shade700 : Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: 120,
      child: ElevatedButton(
        onPressed: _isSubmitting ? null : _submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00C853),
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: const Color(0xFF00C853).withOpacity(0.3),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
        child: _isSubmitting
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // const Icon(Icons.rocket_launch_rounded, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Submit',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    roleController.dispose();
    companyController.dispose();
    educationController.dispose();
    skillsController.dispose();
    aboutController.dispose();
    super.dispose();
  }
}