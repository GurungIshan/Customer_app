import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:mero_din_app/core/theme/colors.dart';
import 'package:mero_din_app/features/feedback/domain/entities/save_feedback_entity.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/feedback_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/events/feedback_event.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/state/feedback_state.dart';

class FeedbackPagePublic extends StatefulWidget {
  const FeedbackPagePublic({super.key, this.clientCode, this.onNavigate});

  final String? clientCode;
  final void Function(int index)? onNavigate;

  @override
  State<FeedbackPagePublic> createState() => _FeedbackPagePublicState();
}

class _FeedbackPagePublicState extends State<FeedbackPagePublic> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final statementController = TextEditingController();
  final cardNoController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  int feedbackType = 1;

  String? selectedWard;
  String? selectedCluster;

  bool isSubmitting = false;

  final Map<String, List<int>> clusterWardMap = {
    "C1": [2, 3, 4, 5, 7],
    "C2": [1, 11, 28, 29, 30],
    "C3": [6, 8, 9],
    "C4": [16, 17, 26],
    "C5": [13, 14, 15],
    "C6": [10, 31, 32],
    "C7": [12, 18, 19, 21, 22, 23, 24, 25, 27],
    "waste_test": [123],
  };

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      // Set status bar appearance if required.
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    statementController.dispose();
    cardNoController.dispose();
    super.dispose();
  }

  String? getClusterFromWard(int wardNumber) {
    for (final entry in clusterWardMap.entries) {
      if (entry.value.contains(wardNumber)) {
        return entry.key;
      }
    }
    return null;
  }

  void _clearFields() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    statementController.clear();
    cardNoController.clear();

    setState(() {
      selectedWard = null;
      selectedCluster = null;
      feedbackType = 1;
    });
  }

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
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

  void _submitFeedback() {
    if (!formKey.currentState!.validate()) return;

    if (selectedCluster == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('कृपया वर्ड नम्बर छान्नुहोस्')),
      );
      return;
    }

    final feedback = SaveFeedbackEntity(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      feedbackType: feedbackType,
      statement: statementController.text.trim(),
      cardNo: cardNoController.text.trim(),
      cluster: selectedCluster!,
      ward: int.parse(selectedWard!),
    );

    context.read<FeedbackBloc>().add(SavePublicFeedbackEvent(feedback));
  }

  void _showSuccessDialog(String submitId) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Success'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Your Submit Id is:'),
              Text(
                submitId,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    int lines, {
    required TextInputType textInputType,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: textInputType,
      maxLines: lines,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.normal,
        ),
        suffixIcon: suffixIcon,
        border: const OutlineInputBorder(),
      ),
      validator: validator,
    );
  }

  Widget _buildPageNavigationDropdown() {
    return DropdownButtonFormField<String>(
      value: 'feedback',
      decoration: const InputDecoration(
        labelText: 'पृष्ठ छान्नुहोस्',
        prefixIcon: Icon(Icons.swap_horiz),
        border: OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(
          value: 'feedback',
          child: Text('प्रतिक्रिया / गुनासो'),
        ),
        DropdownMenuItem(
          value: 'waste_request',
          child: Text('फोहोर सङ्कलन अनुरोध'),
        ),
      ],
      onChanged: (value) {
        if (value == 'waste_request') {
          widget.onNavigate?.call(4);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'प्रतिक्रिया / गुनाशो',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: AppColor.primaryColor,
      ),
      body: SafeArea(
        child: BlocConsumer<FeedbackBloc, FeedbackState>(
          listener: (context, state) {
            if (state is FeedbackLoading) {
              setState(() => isSubmitting = true);
            }

            if (state is FeedbackSuccess) {
              setState(() => isSubmitting = false);

              _clearFields();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );

              _showSuccessDialog(state.submitId);
            }

            if (state is FeedbackFailure) {
              setState(() => isSubmitting = false);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPageNavigationDropdown(),

                      const SizedBox(height: 25),

                      const Text(
                        'प्रतिक्रिया / गुनाशो विवरण',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'आफ्नो सुझाव वा गुनासो यहाँ लेख्नुहोस्',
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.6),
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 30),

                      DropdownButtonFormField<String>(
                        value: selectedWard,
                        decoration: const InputDecoration(
                          labelText: 'वर्ड नम्बर',
                          border: OutlineInputBorder(),
                        ),
                        items: List.generate(
                          32,
                          (index) => DropdownMenuItem(
                            value: '${index + 1}',
                            child: Text('${index + 1}'),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            selectedWard = value;
                            selectedCluster = value == null
                                ? null
                                : getClusterFromWard(int.parse(value));
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'वर्ड नम्बर आवश्यक छ';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 30),

                      _buildTextField(
                        'पुरा नाम',
                        nameController,
                        1,
                        textInputType: TextInputType.name,
                        suffixIcon: const Icon(
                          Icons.person_add_outlined,
                          size: 18,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'नाम आवश्यक छ';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildTextField(
                        'सम्पर्क नम्बर',
                        phoneController,
                        1,
                        textInputType: TextInputType.number,
                        suffixIcon: const Icon(
                          Icons.phone_android_outlined,
                          size: 18,
                        ),
                        validator: phoneValidator,
                      ),

                      const SizedBox(height: 20),

                      _buildTextField(
                        'इमेल ठेगाना',
                        emailController,
                        1,
                        textInputType: TextInputType.emailAddress,
                        suffixIcon: const Icon(Icons.email_outlined, size: 18),
                        validator: emailValidator,
                      ),

                      const SizedBox(height: 20),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black54),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: DropdownButton<String>(
                          value: feedbackType == 1 ? 'सुझाव' : 'गुनासो',
                          isExpanded: true,
                          underline: const SizedBox(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                feedbackType = value == 'सुझाव' ? 1 : 2;
                              });
                            }
                          },
                          items: const [
                            DropdownMenuItem(
                              value: 'सुझाव',
                              child: Text('सुझाव'),
                            ),
                            DropdownMenuItem(
                              value: 'गुनासो',
                              child: Text('गुनासो'),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      _buildTextField(
                        'सन्देश',
                        statementController,
                        5,
                        textInputType: TextInputType.multiline,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'विवरण आवश्यक छ';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                          ),
                          onPressed: isSubmitting ? null : _submitFeedback,
                          child: isSubmitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: const CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'सुरक्षित गर्नुहोस्',
                                  style: TextStyle(color: Colors.white),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
