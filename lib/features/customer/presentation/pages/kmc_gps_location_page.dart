import 'dart:async';
import 'dart:ui';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart' hide Marker;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/kmc_gps/gps_location_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/kmc_gps/gps_location_event.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/kmc_gps/gps_location_state.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/kmc_gps/vehicle_history_sheet.dart';
import 'package:mero_din_app/features/customer/presentation/widgets/kmc_gps/vehicle_marker_helper.dart';
import '../../../../injection_container.dart';
import '../../../../core/services/location_permission_service.dart';
import '../bloc/vehicle_history/vehicle_history_bloc.dart';
import '../bloc/vehicle_history/vehicle_history_event.dart';

@RoutePage()
class KmcGpsLocationPage extends StatefulWidget {
  const KmcGpsLocationPage({super.key});

  @override
  State<KmcGpsLocationPage> createState() =>
      _KmcGpsLocationPageState();
}

class _KmcGpsLocationPageState extends State<KmcGpsLocationPage>
    with TickerProviderStateMixin {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();

  final LocationPermissionService _locationService = sl();

  late final GpsLocationBloc _gpsBloc;
  late final VehicleHistoryBloc _historyBloc;

  late AnimationController _animationController;

  final Map<String, LatLngTween> _tweens = {};

  Set<Marker> _markers = {};

  MapType _mapType = MapType.normal;

  Timer? _timer;

  int _secondsRemaining = 5;

  bool _locationPermissionGranted = false;

  @override
  void initState() {
    super.initState();

    _gpsBloc = sl<GpsLocationBloc>();
    _historyBloc = sl<VehicleHistoryBloc>();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animationController.addListener(_animateMarkers);

    _initializePage();
  }

  Future<void> _initializePage() async {
    _gpsBloc.add(FetchGpsLocationEvent());

    _historyBloc.add(FetchVehicleHistoryEvent());

    _locationPermissionGranted =
        await _locationService.requestPermission();

    if (!mounted) return;

    setState(() {});

    _startRefreshTimer();
  }

  void _startRefreshTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) return;

        if (_secondsRemaining > 1) {
          setState(() {
            _secondsRemaining--;
          });
        } else {
          setState(() {
            _secondsRemaining = 5;
          });

          _fetchGpsLocation();
        }
      },
    );
  }

  void _fetchGpsLocation() {
    _gpsBloc.add(FetchGpsLocationEvent());
  }

  Future<void> _handleGpsLoaded(
    List<LocationDeviceEntity> devices,
  ) async {
    final newMarkers =
        await VehicleMarkerHelper.createMarkers(devices);

    if (!mounted) return;

    _updateMarkers(newMarkers);
  }

  void _updateMarkers(Set<Marker> newMarkers) {
    _tweens.clear();

    final previousMarkers = {
      for (final marker in _markers)
        marker.markerId.value: marker,
    };

    for (final marker in newMarkers) {
      final previous = previousMarkers[marker.markerId.value];

      if (previous != null &&
          previous.position != marker.position) {
        _tweens[marker.markerId.value] = LatLngTween(
          begin: previous.position,
          end: marker.position,
        );
      }
    }

    setState(() {
      _markers = newMarkers;
    });

    if (_tweens.isNotEmpty) {
      _animationController
        ..reset()
        ..forward();
    }
  }

  void _animateMarkers() {
    if (!mounted || _tweens.isEmpty) return;

    final value = _animationController.value;

    setState(() {
      _markers = _markers.map((marker) {
        final tween = _tweens[marker.markerId.value];

        if (tween == null) return marker;

        return marker.copyWith(
          positionParam: tween.lerp(value),
        );
      }).toSet();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();

    _animationController
      ..removeListener(_animateMarkers)
      ..dispose();

    _gpsBloc.close();
    _historyBloc.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _gpsBloc),
        BlocProvider.value(value: _historyBloc),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<GpsLocationBloc, GpsLocationState>(
            listener: (context, state) {
              if (state is GpsLocationLoaded) {
                _handleGpsLoaded(state.devices);
              }
            },
          ),
        ],
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            title: const Text(
              'Locations',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                onPressed: _fetchGpsLocation,
                icon: const Icon(Icons.refresh),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _mapType = _mapType == MapType.normal
                        ? MapType.hybrid
                        : MapType.normal;
                  });
                },
                icon: const Icon(Icons.map),
              ),
            ],
          ),

          body: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).size.height * 0.27,
                ),
                child: GoogleMap(
                  onMapCreated: (controller) {
                    if (!_mapController.isCompleted) {
                      _mapController.complete(controller);
                    }
                  },
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(27.6630, 85.2774),
                    zoom: 13.1,
                  ),
                  mapType: _mapType,
                  compassEnabled: true,
                  mapToolbarEnabled: true,
                  myLocationEnabled: _locationPermissionGranted,
                  myLocationButtonEnabled: true,
                  markers: _markers,
                ),
              ),

              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Refresh in $_secondsRemaining seconds',
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const VehicleHistorySheet(),
            ],
          ),
        ),
      ),
    );
  }
}

class LatLngTween extends Tween<LatLng> {
  LatLngTween({
    required LatLng begin,
    required LatLng end,
  }) : super(begin: begin, end: end);

  @override
  LatLng lerp(double t) {
    return LatLng(
      lerpDouble(
        begin!.latitude,
        end!.latitude,
        t,
      )!,
      lerpDouble(
        begin!.longitude,
        end!.longitude,
        t,
      )!,
    );
  }
}