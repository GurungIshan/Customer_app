import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/feedback/feedback_event.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/feedback/feedback_state.dart';
import 'package:mero_din_app/features/customer/presentation/pages/feedback_form.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/customer_dashboard_drawer.dart';

import '../../domain/entities/feedback_entity.dart';

@RoutePage()
class FeedbackPage extends StatefulWidget {
  final String? clientCode;
  final String companyName;
  final String companyAddress;
  final String companyPhone;
  final String customerName;
  final String cardNo;

  const FeedbackPage({
    super.key,
    this.clientCode,
    this.companyName = '',
    this.companyAddress = '',
    this.companyPhone = '',
    this.customerName = '',
    this.cardNo = '',
  });

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final statementController = TextEditingController();
  final cardNoController = TextEditingController();

  int feedbackType = 1;

  String? selectedWard;
  String? selectedCluster;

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

  String? getClusterFromWard(int wardNumber) {
    for (final entry in clusterWardMap.entries) {
      if (entry.value.contains(wardNumber)) {
        return entry.key;
      }
    }
    return null;
  }

  void clearFields() {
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

  void submitFeedback() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final feedback = FeedbackEntity(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      feedbackType: feedbackType,
      statement: statementController.text.trim(),
      cardNo: cardNoController.text.trim(),
      cluster: selectedCluster ?? '',
      ward: int.tryParse(selectedWard ?? '0') ?? 0,
    );

    context.read<FeedbackBloc>().add(SaveFeedbackEvent(feedback));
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

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      drawer: CustomerDashboardDrawer(
        companyName: widget.companyName,
        companyAddress: widget.companyAddress,
        companyPhone: widget.companyPhone,
        customerName: widget.customerName,
        cardNo: widget.cardNo,
        clientCode: widget.clientCode,
        selectedIndex: 4,
      ),
      appBar: AppBar(
        title: const Text("प्रतिक्रिया / गुनाशो"),
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      body: BlocConsumer<FeedbackBloc, FeedbackState>(
        listener: (context, state) {
          if (state.status == FeedbackStatus.success && state.result != null) {
            final result = state.result!;

            clearFields();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(result.message),
                backgroundColor: Colors.green,
              ),
            );

            showDialog(
              context: context,
              builder: (dialogContext) {
                return AlertDialog(
                  title: const Text("Success"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("Your Submit Id is:"),
                      Text(
                        result.submitId,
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
                      child: const Text("OK"),
                    ),
                  ],
                );
              },
            );
          }

          if (state.status == FeedbackStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Colors.red,
              ),
            );
          }
        },

        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  FeedbackForm(
                    formKey: formKey,
                    nameController: nameController,
                    phoneController: phoneController,
                    emailController: emailController,
                    statementController: statementController,
                    selectedWard: selectedWard,
                    feedbackType: feedbackType,

                    onWardChanged: (value) {
                      setState(() {
                        selectedWard = value;

                        final ward = int.tryParse(value ?? '');
                        selectedCluster = ward == null
                            ? null
                            : getClusterFromWard(ward);
                      });
                    },

                    onFeedbackTypeChanged: (value) {
                      setState(() {
                        feedbackType = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),

                      onPressed: state.isLoading ? null : submitFeedback,

                      child: state.isLoading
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
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
