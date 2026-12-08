import 'package:dio/dio.dart';
import 'package:mero_din_app/features/customer/data/models/kmc_gps/kmc_location_response_model.dart';
import '../../../../core/constants/api_constants.dart';

abstract class GpsLocationRemoteDataSource {
  Future<KmcLocationResponseModel> getGpsLocation();
}

class GpsLocationRemoteDataSourceImpl implements GpsLocationRemoteDataSource {
  final Dio dio;

  GpsLocationRemoteDataSourceImpl({required this.dio});

  @override
  Future<KmcLocationResponseModel> getGpsLocation() async {
    final response = await dio.get(ApiConstants.kirtipurGpsBaseUrl);

    if (response.statusCode == 200) {
      return KmcLocationResponseModel.fromJson(
        Map<String, dynamic>.from(response.data),
      );
    }

    throw Exception('Failed to fetch GPS location');
  }
}
