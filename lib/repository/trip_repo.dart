import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/trip_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class TripRepo {
  final Dio _dio = ApiService.dio;

  Future<TripsResponse> fetchTrips() async {
    final response = await _dio.get(ApiConstants.drivertripsUrl);
    return TripsResponse.fromJson(response.data);
  }

  Future<TripData> fetchTripDetails(int id) async {
    final response = await _dio.get(ApiConstants.drivertripdetailsurl);

    return TripData.fromJson(response.data['data']);
  }
}
