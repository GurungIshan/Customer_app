import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/theme/colors.dart';
import 'package:mero_din_app/features/feedback/domain/entities/waste_collection_request_entity.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/waste_collection_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/events/waste_collection_event.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/state/waste_collection_state.dart';
import 'package:mero_din_app/features/feedback/presentation/widget/show_custom_snack.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

@RoutePage()
class WasteRequestScreenPublic extends StatefulWidget {
  const WasteRequestScreenPublic({super.key, this.onNavigate});

  final void Function(int index)? onNavigate;

  @override
  State<WasteRequestScreenPublic> createState() => _WasteRequestScreenState();
}

class _WasteRequestScreenState extends State<WasteRequestScreenPublic> {
  // ---- UI constants (plain colors) ----
  static const Color _pageBg = Color(0xFFF5F6F8);
  static const Color _cardBorder = Color(0xFFE3E6EA);
  static const Color _fieldBorder = Color(0xFFCBD0D6);
  static const Color _textDark = Color(0xFF1F2937);
  static const Color _textMuted = Color(0xFF6B7280);

  final cardNoController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final statementController = TextEditingController();
  final dateController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  double? latitude = 0;
  double? longitude = 0;

  String selectedDate = "";

  String? selectedWard;
  String? selectedCluster;

  int feedbackType = 1;

  // Incremented on reset so the dropdowns are rebuilt with a clean state.
  int _resetCount = 0;

  late Map<String, List<int>> clusterWardMap;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColor.backgroundColor,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    clusterWardMap = {
      "C1": [2, 3, 4, 5, 7],
      "C2": [1, 11, 28, 29, 30],
      "C3": [6, 8, 9],
      "C4": [16, 17, 26],
      "C5": [13, 14, 15],
      "C6": [10, 31, 32],
      "C7": [12, 18, 19, 21, 22, 23, 24, 25, 27],
      "waste_test": [123],
    };
  }

  @override
  void dispose() {
    cardNoController.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    statementController.dispose();
    dateController.dispose();

    super.dispose();
  }

  // Clear form fields
  void _clearFields() {
    cardNoController.clear();
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    statementController.clear();
    dateController.clear();
  }

  // Get cluster based on ward
  String? getClusterFromWard(int wardNumber) {
    for (var entry in clusterWardMap.entries) {
      if (entry.value.contains(wardNumber)) {
        return entry.key;
      }
    }

    return null;
  }

  // Email validation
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

  // Phone validation
  String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'फोन नम्बर आवश्यक छ';
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
      return 'फोन नम्बर १० अङ्कको हुनुपर्छ';
    }

    return null;
  }

  // Submit waste collection request
  void _save(BuildContext context) {
    if (selectedDate.isEmpty) {
      showCustomSnackBar(context, "मिति छान्नुहोस्", title: "Error");
      return;
    }

    final request = WasteCollectionRequestEntity(
      cardNo: cardNoController.text.trim(),
      fullname: nameController.text.trim(),
      contactNo: phoneController.text.trim(),
      email: emailController.text.trim(),
      collectionDate: selectedDate,
      statement: statementController.text.trim(),
      latitude: latitude ?? 0,
      longitude: longitude ?? 0,
      cluster: selectedCluster ?? "",
      ward: int.tryParse(selectedWard ?? "0") ?? 0,
    );

    context.read<WasteCollectionPublicBloc>().add(
      SaveWasteCollectionEvent(request: request, isCustomer: false),
    );
  }

  // Select Nepali date
  Future<void> _selectDate() async {
    final NepaliDateTime? picked = await showNepaliDatePicker(
      context: context,
      initialDate: NepaliDateTime.now(),
      firstDate: NepaliDateTime.now(),
      lastDate: NepaliDateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = NepaliDateFormat('yyyy/MM/dd').format(picked);
        dateController.text = selectedDate!;
      });
    }
  }

  void _resetForm() {
    debugPrint('Resetting Waste Request Form');

    // Step 1: Reset FormField states and validation
    formKey.currentState?.reset();

    // Step 2: Clear controllers AFTER resetting the form
    cardNoController.clear();
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    statementController.clear();
    dateController.clear();

    // Step 3: Reset dropdowns and other local values
    setState(() {
      selectedDate = '';
      selectedWard = null;
      selectedCluster = null;

      feedbackType = 1;

      latitude = 0;
      longitude = 0;

      _resetCount++;
    });

    debugPrint('After reset:');
    debugPrint('Name: ${nameController.text}');
    debugPrint('Phone: ${phoneController.text}');
    debugPrint('Email: ${emailController.text}');
    debugPrint('Date: ${dateController.text}');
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
    String? hintText,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      hintStyle: const TextStyle(fontSize: 14, color: _textMuted),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: _pageBg,

      // AppBar
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "फोहोर सङ्कलन अनुरोध",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColor.primaryDarkColor,
      ),

      body: SafeArea(
        child: BlocConsumer<WasteCollectionPublicBloc, WasteCollectionState>(
          listenWhen: (previous, current) {
            return previous.isSaving && !current.isSaving;
          },
          listener: (context, state) {
            if (state.isSuccess) {
              showCustomSnackBar(
                context,
                state.message,
                title: "Success",
                isError: false,
              );

              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (dialogContext) {
                  return AlertDialog(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    title: const Text("Success"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Your Submit Id is:"),
                        const SizedBox(height: 6),
                        Text(
                          state.submitId ?? "",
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

                          _resetForm();

                          context.read<WasteCollectionPublicBloc>().add(
                            ResetWasteCollectionEvent(),
                          );
                        },
                        child: const Text("OK"),
                      ),
                    ],
                  );
                },
              );
            } else {
              showCustomSnackBar(
                context,
                state.message.isNotEmpty ? state.message : "Data Not Saved",
                title: "Error",
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                        // Page Navigation
                        _buildPageNavigationDropdown(),

                        const SizedBox(height: 20),

                        // Header
                        const Text(
                          "फोहोर सङ्कलन विवरण",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          "फोहोर सङ्कलन अनुरोध गर्न विवरण भर्नुहोस्",
                          style: TextStyle(color: _textMuted, fontSize: 14),
                        ),

                        const SizedBox(height: 20),

                        // ---- Location ----
                        _group([
                          // Ward Dropdown
                          DropdownButtonFormField<String>(
                            key: ValueKey('ward_$_resetCount'),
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
                              "वर्ड नम्बर",
                              prefixIcon: Icons.map_outlined,
                            ),
                            items: List.generate(
                              32,
                              (index) => DropdownMenuItem(
                                value: (index + 1).toString(),
                                child: Text("${index + 1}"),
                              ),
                            ),
                            onChanged: (value) {
                              setState(() {
                                selectedWard = value;

                                if (value != null) {
                                  final wardNumber = int.parse(value);

                                  selectedCluster = getClusterFromWard(
                                    wardNumber,
                                  );
                                }
                              });
                            },
                            validator: (value) {
                              return value == null
                                  ? 'वर्ड नम्बर आवश्यक छ'
                                  : null;
                            },
                          ),
                        ]),

                        const SizedBox(height: 16),

                        // ---- Personal details ----
                        _group([
                          // Name
                          _buildTextField(
                            "नाम",
                            nameController,
                            TextInputType.name,
                            validator: (value) {
                              return value == null || value.trim().isEmpty
                                  ? 'नाम आवश्यक छ'
                                  : null;
                            },
                            suffixIcon: const Icon(Icons.person_add_outlined),
                          ),

                          const SizedBox(height: 16),

                          // Phone
                          _buildTextField(
                            "फोन नम्बर",
                            phoneController,
                            TextInputType.number,
                            validator: phoneValidator,
                            suffixIcon: const Icon(
                              Icons.phone_android_outlined,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Email
                          _buildTextField(
                            "इमेल",
                            emailController,
                            TextInputType.emailAddress,
                            validator: emailValidator,
                            suffixIcon: const Icon(Icons.email_outlined),
                          ),
                        ]),

                        const SizedBox(height: 16),

                        // ---- Request details ----
                        _group([
                          // Waste Type Dropdown
                          DropdownButtonFormField<String>(
                            key: ValueKey('type_$_resetCount'),
                            value: feedbackType == 1
                                ? "सामान्य फोहोर"
                                : "पुन: प्रयोग फोहोर",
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
                              "फोहोरको प्रकार",
                              prefixIcon: Icons.category_outlined,
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: "सामान्य फोहोर",
                                child: Text("सामान्य फोहोर"),
                              ),
                              DropdownMenuItem(
                                value: "पुन: प्रयोग फोहोर",
                                child: Text("पुन: प्रयोग फोहोर"),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                feedbackType = value == "सामान्य फोहोर" ? 1 : 2;
                              });
                            },
                          ),

                          const SizedBox(height: 16),

                          // Nepali Date Picker
                          GestureDetector(
                            onTap: _selectDate,
                            child: AbsorbPointer(
                              child: TextFormField(
                                controller: dateController,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: _textDark,
                                ),
                                decoration: _decoration(
                                  "मिति",
                                  hintText: "मिति छान्नुहोस्",
                                  prefixIcon: Icons.calendar_today_outlined,
                                  suffixIcon: const Icon(
                                    Icons.keyboard_arrow_down,
                                    color: _textMuted,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Description
                          _buildTextField(
                            "विवरण",
                            statementController,
                            TextInputType.text,
                            lines: 5,
                            validator: (value) {
                              return value == null || value.trim().isEmpty
                                  ? 'विवरण आवश्यक छ'
                                  : null;
                            },
                          ),
                        ]),

                        const SizedBox(height: 24),

                        // Submit Button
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
                            onPressed: state.isSaving
                                ? null
                                : () {
                                    if (formKey.currentState!.validate()) {
                                      _save(context);
                                    }
                                  },
                            child: state.isSaving
                                ? const SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    "सुरक्षित गर्नुहोस्",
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

  // Reusable TextField
  Widget _buildTextField(
    String label,
    TextEditingController controller,
    TextInputType type, {
    int lines = 1,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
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

  // Page Navigation Dropdown
  Widget _buildPageNavigationDropdown() {
    return DropdownButtonFormField<String>(
      value: 'waste_request',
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
        if (value == 'feedback') {
          _resetForm();
          widget.onNavigate?.call(3);
        }
      },
    );
  }
}
