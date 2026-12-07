import 'package:flutter/material.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/feedback_textfield.dart';

class FeedbackForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController statementController;

  final String? selectedWard;
  final int feedbackType;

  final ValueChanged<String?> onWardChanged;
  final ValueChanged<int> onFeedbackTypeChanged;

  const FeedbackForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.emailController,
    required this.statementController,
    required this.selectedWard,
    required this.feedbackType,
    required this.onWardChanged,
    required this.onFeedbackTypeChanged,
  });

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final regex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!regex.hasMatch(value.trim())) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'फोन नम्बर आवश्यक छ';
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
      return 'फोन नम्बर १० अङ्कको हुनुपर्छ';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "प्रतिक्रिया / गुनाशो विवरण",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "आफ्नो सुझाव वा गुनासो यहाँ लेख्नुहोस्",
            style: TextStyle(
              color: Colors.black.withOpacity(0.6),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          // Ward
          DropdownButtonFormField<String>(
            value: selectedWard,
            decoration: const InputDecoration(
              labelText: "वर्ड नम्बर",
              border: OutlineInputBorder(),
            ),
            items: List.generate(
              32,
              (index) => DropdownMenuItem(
                value: '${index + 1}',
                child: Text('${index + 1}'),
              ),
            ),
            onChanged: onWardChanged,
            validator: (value) {
              if (value == null) {
                return 'वर्ड नम्बर आवश्यक छ';
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          // Name
          FeedbackTextField(
            label: "पुरा नाम",
            controller: nameController,
            keyboardType: TextInputType.name,
            suffixIcon: const Icon(Icons.person_add_outlined),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'नाम आवश्यक छ';
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          // Phone
          FeedbackTextField(
            label: "सम्पर्क नम्बर",
            controller: phoneController,
            keyboardType: TextInputType.phone,
            suffixIcon: const Icon(Icons.phone_android_outlined),
            validator: phoneValidator,
          ),

          const SizedBox(height: 20),

          // Email
          FeedbackTextField(
            label: "इमेल ठेगाना",
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            suffixIcon: const Icon(Icons.email_outlined),
            validator: emailValidator,
          ),

          const SizedBox(height: 20),

          // Feedback type
          DropdownButtonFormField<int>(
            value: feedbackType,
            decoration: const InputDecoration(
              labelText: "प्रतिक्रियाको प्रकार",
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 1,
                child: Text("सुझाव"),
              ),
              DropdownMenuItem(
                value: 2,
                child: Text("गुनासो"),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                onFeedbackTypeChanged(value);
              }
            },
          ),

          const SizedBox(height: 20),

          // Statement
          FeedbackTextField(
            label: "सन्देश",
            controller: statementController,
            maxLines: 5,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'विवरण आवश्यक छ';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
