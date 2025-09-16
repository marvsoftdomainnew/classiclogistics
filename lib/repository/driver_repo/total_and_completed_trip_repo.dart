import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/deriver_responses/total_and_completed_trip_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class TotalAndCompletedTripRepo {
  final Dio _dio = ApiService.dio;

  Future<DriverDashboardResponse> fetchcompleteandtotalTrips() async {
    final response = await _dio.get(ApiConstants.drivercompletedtrip);
    return DriverDashboardResponse.fromJson(response.data);
  }
}
