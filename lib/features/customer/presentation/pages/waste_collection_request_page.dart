import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/waste_collection/waste_collection_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/waste_collection/waste_collection_event.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/waste_collection/waste_collection_state.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/customer_dashboard_drawer.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/waste_collection/waste_collection_form.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/waste_collection/waste_collection_submit_dialog.dart';
import 'package:mero_din_app/injection_container.dart';
import '../../domain/entities/waste_collection_entity.dart';

@RoutePage()
class WasteCollectionRequestPage extends StatelessWidget {
  final String cardNo;
  final String companyName;
  final String companyAddress;
  final String companyPhone;
  final String customerName;
  final int selectedIndex;

  const WasteCollectionRequestPage({
    super.key,
    this.cardNo = '',
    this.companyName = '',
    this.companyAddress = '',
    this.companyPhone = '',
    this.customerName = '',
    this.selectedIndex = 3,
  });

  Future<List<double>?> _getCurrentLocation(BuildContext context) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw Exception('Please enable location services');
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Location permission permanently denied. '
          'Please enable it from settings.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      return [position.latitude, position.longitude];
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
        );
      }
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WasteCollectionBloc>(),
      child: _WasteCollectionRequestView(
        cardNo: cardNo,
        companyName: companyName,
        companyAddress: companyAddress,
        companyPhone: companyPhone,
        customerName: customerName,
        selectedIndex: selectedIndex,
        getCurrentLocation: _getCurrentLocation,
      ),
    );
  }
}

class _WasteCollectionRequestView extends StatefulWidget {
  final String cardNo;
  final String companyName;
  final String companyAddress;
  final String companyPhone;
  final String customerName;
  final int selectedIndex;

  final Future<List<double>?> Function(BuildContext context) getCurrentLocation;

  const _WasteCollectionRequestView({
    required this.cardNo,
    required this.companyName,
    required this.companyAddress,
    required this.companyPhone,
    required this.customerName,
    required this.selectedIndex,
    required this.getCurrentLocation,
  });

  @override
  State<_WasteCollectionRequestView> createState() =>
      _WasteCollectionRequestViewState();
}

class _WasteCollectionRequestViewState
    extends State<_WasteCollectionRequestView> {
  final GlobalKey<WasteCollectionFormState> formKey =
      GlobalKey<WasteCollectionFormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomerDashboardDrawer(
        companyName: widget.companyName,
        companyAddress: widget.companyAddress,
        companyPhone: widget.companyPhone,
        customerName: widget.customerName,
        cardNo: widget.cardNo,
        selectedIndex: widget.selectedIndex,
      ),
      appBar: AppBar(
        title: const Text(
          'फोहोर सङ्कलन अनुरोध',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<WasteCollectionBloc, WasteCollectionState>(
          listenWhen: (previous, current) =>
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage ||
              previous.saveResult != current.saveResult,
          listener: (context, state) async {
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: Colors.red,
                ),
              );
            }

            if (state.saveResult != null && state.saveResult!.success) {
              formKey.currentState?.clearFields();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.successMessage ?? 'Request submitted successfully',
                  ),
                  backgroundColor: Colors.green,
                ),
              );

              await WasteCollectionSubmitDialog.show(
                context,
                state.saveResult!.submitNo ?? '',
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: WasteCollectionForm(
                key: formKey,
                isLoading: state.isLoading,
                onLocate: () => widget.getCurrentLocation(context),
                onSubmit:
                    ({
                      required name,
                      required email,
                      required phone,
                      required date,
                      required statement,
                      required ward,
                      required cluster,
                      required latitude,
                      required longitude,
                    }) {
                      final request = WasteCollectionEntity(
                        cardNo: widget.cardNo,
                        fullName: name,
                        contactNo: phone,
                        email: email,
                        collectionDate: date,
                        statement: statement,
                        latitude: latitude,
                        longitude: longitude,
                        cluster: cluster,
                        ward: ward,
                      );

                      context.read<WasteCollectionBloc>().add(
                        SaveWasteCollectionEvent(request),
                      );
                    },
              ),
            );
          },
        ),
      ),
    );
  }
}
