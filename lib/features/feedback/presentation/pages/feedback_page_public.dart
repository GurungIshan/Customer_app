import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/theme/colors.dart';
import 'package:mero_din_app/features/feedback/domain/entities/save_feedback_entity.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/feedback_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/events/feedback_event.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/state/feedback_state.dart';

@RoutePage()
class FeedbackPagePublic extends StatefulWidget {
  const FeedbackPagePublic({super.key, this.clientCode, this.onNavigate});

  final String? clientCode;
  final void Function(int index)? onNavigate;

  @override
  State<FeedbackPagePublic> createState() => _FeedbackPagePublicState();
}

class _FeedbackPagePublicState extends State<FeedbackPagePublic> {
  // ---- UI constants (plain colors) ----
  static const Color _pageBg = Color(0xFFF5F6F8);
  static const Color _cardBorder = Color(0xFFE3E6EA);
  static const Color _fieldBorder = Color(0xFFCBD0D6);
  static const Color _textDark = Color(0xFF1F2937);
  static const Color _textMuted = Color(0xFF6B7280);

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

    context.read<FeedbackPublicBloc>().add(SavePublicFeedbackEvent(feedback));
  }

  void _showSuccessDialog(String submitId) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text('Success'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Your Submit Id is:'),
              const SizedBox(height: 6),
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

  // ---------------------------------------------------------------------------
  // UI helpers
  // ---------------------------------------------------------------------------

  OutlineInputBorder _outline(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  InputDecoration _decoration(
    String label, {
    IconData? prefixIcon,
    Widget? suffixIcon,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      labelText: label,
      alignLabelWithHint: alignLabelWithHint,
      labelStyle: const TextStyle(fontSize: 15, color: _textMuted),
      floatingLabelStyle: TextStyle(
        fontSize: 15,
        color: AppColor.primaryColor,
        fontWeight: FontWeight.w500,
      ),
      prefixIcon: prefixIcon == null
          ? null
          : Icon(prefixIcon, size: 20, color: _textMuted),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: _outline(_fieldBorder),
      enabledBorder: _outline(_fieldBorder),
      focusedBorder: _outline(AppColor.primaryColor, width: 1.6),
      errorBorder: _outline(Colors.red.shade400),
      focusedErrorBorder: _outline(Colors.red.shade400, width: 1.6),
    );
  }

  Widget _group(List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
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
      style: const TextStyle(fontSize: 16, color: _textDark),
      decoration: _decoration(
        label,
        suffixIcon: suffixIcon == null
            ? null
            : IconTheme(
                data: const IconThemeData(color: _textMuted, size: 20),
                child: suffixIcon,
              ),
        alignLabelWithHint: lines > 1,
      ),
      validator: validator,
    );
  }

  Widget _buildPageNavigationDropdown() {
    return DropdownButtonFormField<String>(
      value: 'feedback',
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _textMuted),
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(8),
      style: const TextStyle(fontSize: 16, color: _textDark),
      decoration: _decoration('पृष्ठ छान्नुहोस्', prefixIcon: Icons.swap_horiz),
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
      backgroundColor: _pageBg,
      appBar: AppBar(
        title: const Text(
          'प्रतिक्रिया / गुनाशो',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColor.primaryColor,
      ),
      body: SafeArea(
        child: BlocConsumer<FeedbackPublicBloc, FeedbackState>(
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
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPageNavigationDropdown(),

                        const SizedBox(height: 20),

                        const Text(
                          'प्रतिक्रिया / गुनाशो विवरण',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          'आफ्नो सुझाव वा गुनासो यहाँ लेख्नुहोस्',
                          style: TextStyle(color: _textMuted, fontSize: 14),
                        ),

                        const SizedBox(height: 20),

                        // ---- Location ----
                        _group([
                          DropdownButtonFormField<String>(
                            value: selectedWard,
                            isExpanded: true,
                            menuMaxHeight: 300,
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: _textMuted,
                            ),
                            dropdownColor: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            style: const TextStyle(
                              fontSize: 16,
                              color: _textDark,
                            ),
                            decoration: _decoration(
                              'वर्ड नम्बर',
                              prefixIcon: Icons.map_outlined,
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
                        ]),

                        const SizedBox(height: 16),

                        // ---- Personal details ----
                        _group([
                          _buildTextField(
                            'पुरा नाम',
                            nameController,
                            1,
                            textInputType: TextInputType.name,
                            suffixIcon: const Icon(Icons.person_add_outlined),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'नाम आवश्यक छ';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          _buildTextField(
                            'सम्पर्क नम्बर',
                            phoneController,
                            1,
                            textInputType: TextInputType.number,
                            suffixIcon: const Icon(
                              Icons.phone_android_outlined,
                            ),
                            validator: phoneValidator,
                          ),

                          const SizedBox(height: 16),

                          _buildTextField(
                            'इमेल ठेगाना',
                            emailController,
                            1,
                            textInputType: TextInputType.emailAddress,
                            suffixIcon: const Icon(Icons.email_outlined),
                            validator: emailValidator,
                          ),
                        ]),

                        const SizedBox(height: 16),

                        // ---- Feedback ----
                        _group([
                          DropdownButtonFormField<String>(
                            value: feedbackType == 1 ? 'सुझाव' : 'गुनासो',
                            isExpanded: true,
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: _textMuted,
                            ),
                            dropdownColor: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            style: const TextStyle(
                              fontSize: 16,
                              color: _textDark,
                            ),
                            decoration: _decoration(
                              'प्रकार',
                              prefixIcon: Icons.category_outlined,
                            ),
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

                          const SizedBox(height: 16),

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
                        ]),

                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.primaryColor,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: isSubmitting ? null : _submitFeedback,
                            child: isSubmitting
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    'सुरक्षित गर्नुहोस्',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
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
