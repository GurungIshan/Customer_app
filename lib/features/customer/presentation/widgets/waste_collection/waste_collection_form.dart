import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

class WasteCollectionForm extends StatefulWidget {
  final bool isLoading;
  final Future<List<double>?> Function() onLocate;

  final Function({
    required String name,
    required String email,
    required String phone,
    required String date,
    required String statement,
    required int ward,
    required String cluster,
    required double latitude,
    required double longitude,
  })
  onSubmit;

  const WasteCollectionForm({
    super.key,
    required this.isLoading,
    required this.onSubmit,
    required this.onLocate,
  });

  @override
  State<WasteCollectionForm> createState() => WasteCollectionFormState();
}

class WasteCollectionFormState extends State<WasteCollectionForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dateController = TextEditingController();
  final statementController = TextEditingController();
  final latitudeController = TextEditingController(text: '0');
  final longitudeController = TextEditingController(text: '0');

  String? selectedWard;
  String? selectedCluster;

  late NepaliDateTime selectedDateTime;

  final Map<String, List<int>> clusterWardMap = {
    'C1': [2, 3, 4, 5, 7],
    'C2': [1, 11, 28, 29, 30],
    'C3': [6, 8, 9],
    'C4': [16, 17, 26],
    'C5': [13, 14, 15],
    'C6': [10, 31, 32],
    'C7': [12, 18, 19, 21, 22, 23, 24, 25, 27],
    'waste_test': [123],
  };

  @override
  void initState() {
    super.initState();

    selectedDateTime = NepaliDateTime.now();
    dateController.text = selectedDateTime.format('yyyy/MM/dd');

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  String? getClusterFromWard(int ward) {
    for (final entry in clusterWardMap.entries) {
      if (entry.value.contains(ward)) {
        return entry.key;
      }
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final regex = RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!regex.hasMatch(value.trim())) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'फोन नम्बर आवश्यक छ';
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
      return 'फोन नम्बर १० अङ्कको हुनुपर्छ';
    }

    return null;
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    statementController.clear();

    latitudeController.text = '0';
    longitudeController.text = '0';

    selectedWard = null;
    selectedCluster = null;

    selectedDateTime = NepaliDateTime.now();
    dateController.text = selectedDateTime.format('yyyy/MM/dd');

    // Reset validation state so no red errors show after clearing.
    _formKey.currentState?.reset();

    if (mounted) setState(() {});
  }

  Future<void> selectDate() async {
    final selected = await showNepaliDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: NepaliDateTime(2000),
      lastDate: NepaliDateTime(2090),
    );

    if (selected != null && mounted) {
      setState(() {
        selectedDateTime = selected;
        dateController.text = selected.format('yyyy/MM/dd');
      });
    }
  }

  void submit() {
    if (!_formKey.currentState!.validate()) return;

    widget.onSubmit(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      date: selectedDateTime.format('yyyy/MM/dd'),
      statement: statementController.text.trim(),
      ward: int.parse(selectedWard!),
      cluster: selectedCluster!,
      latitude: double.tryParse(latitudeController.text) ?? 0,
      longitude: double.tryParse(longitudeController.text) ?? 0,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dateController.dispose();
    statementController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();

    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // UI
  // ---------------------------------------------------------------------------

  static const double _fieldGap = 16;

  /// One shared look for every field.
  InputDecoration _decoration({
    required String label,
    Widget? suffixIcon,
    bool alignLabelWithHint = false,
  }) {
    final primary = Theme.of(context).colorScheme.primary;
    final error = Theme.of(context).colorScheme.error;

    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      labelText: label,
      alignLabelWithHint: alignLabelWithHint,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: border(Colors.grey.shade300),
      enabledBorder: border(Colors.grey.shade300),
      disabledBorder: border(Colors.grey.shade200),
      focusedBorder: border(primary, 1.8),
      errorBorder: border(error),
      focusedErrorBorder: border(error, 1.8),
      errorMaxLines: 2,
      errorStyle: const TextStyle(fontSize: 12, height: 1.2),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            Row(
              children: [
                Container(
                  width: 4,
                  height: 26,
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'अनुरोध विवरण',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'फोहोर सङ्कलनका लागि आवश्यक जानकारी भर्नुहोस्',
              style: TextStyle(
                color: Colors.black.withOpacity(0.6),
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // Ward
            DropdownButtonFormField<String>(
              value: selectedWard,
              isExpanded: true,
              borderRadius: BorderRadius.circular(12),
              dropdownColor: Colors.white,
              menuMaxHeight: 320,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              decoration: _decoration(label: 'वर्ड नम्बर'),
              items: List.generate(
                32,
                (index) => DropdownMenuItem(
                  value: '${index + 1}',
                  child: Text('${index + 1}'),
                ),
              ),
              onChanged: widget.isLoading
                  ? null
                  : (value) {
                      setState(() {
                        selectedWard = value;
                        selectedCluster = value == null
                            ? null
                            : getClusterFromWard(int.parse(value));
                      });
                    },
              validator: (value) =>
                  value == null ? 'वर्ड नम्बर आवश्यक छ' : null,
            ),

            const SizedBox(height: _fieldGap),

            _buildTextField(
              label: 'नाम',
              controller: nameController,
              icon: Icons.person_add_outlined,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'नाम आवश्यक छ' : null,
            ),

            const SizedBox(height: _fieldGap),

            _buildTextField(
              label: 'इमेल',
              controller: emailController,
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: validateEmail,
            ),

            const SizedBox(height: _fieldGap),

            _buildTextField(
              label: 'फोन नम्बर',
              controller: phoneController,
              icon: Icons.phone_android,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              maxLength: 10,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: validatePhone,
            ),

            const SizedBox(height: _fieldGap),

            TextFormField(
              controller: dateController,
              readOnly: true,
              onTap: widget.isLoading ? null : selectDate,
              decoration: _decoration(
                label: 'मिति',
                suffixIcon: const Icon(Icons.date_range_outlined, size: 20),
              ),
            ),

            const SizedBox(height: _fieldGap),

            _buildTextField(
              label: 'विवरण',
              controller: statementController,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              alignLabelWithHint: true,
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'विवरण आवश्यक छ'
                  : null,
            ),

            const SizedBox(height: 28),

            // Location and submit
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: widget.isLoading
                    ? null
                    : () {
                        // GPS implementation is handled by the page.
                      },
                icon: const Icon(Icons.location_on, size: 20),
                label: const Text('स्थान पत्ता लगाउनुहोस्'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: primary,
                  side: BorderSide(color: primary.withOpacity(0.6)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: widget.isLoading ? null : submit,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: widget.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'सुरक्षित गर्नुहोस्',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction? textInputAction,
    TextCapitalization textCapitalization = TextCapitalization.none,
    int maxLines = 1,
    int? maxLength,
    List<TextInputFormatter>? inputFormatters,
    bool alignLabelWithHint = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      maxLines: maxLines,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      validator: validator,
      decoration: _decoration(
        label: label,
        alignLabelWithHint: alignLabelWithHint,
        suffixIcon: icon == null ? null : Icon(icon, size: 20),
      ).copyWith(counterText: ''),
    );
  }
}
