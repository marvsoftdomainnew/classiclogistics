import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/deriver_responses/trip_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class TripRepo {
  final Dio _dio = ApiService.dio;

  Future<TripResponse> fetchTrips() async {
    final response = await _dio.get(ApiConstants.drivertripsUrl);
    return TripResponse.fromJson(response.data);
  }
}
