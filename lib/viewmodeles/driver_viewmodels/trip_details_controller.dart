// import 'package:get/get.dart';
// import 'package:classic_logistics/models/response/trip_response.dart';
// import 'package:classic_logistics/repository/trip_repo.dart';

// class TripDetailsController extends GetxController {
//   final TripRepo _repo = TripRepo();

//   var trip = Rxn<TripData>();
//   var isLoading = false.obs;
//   var error = ''.obs;

//   Future<void> fetchTripDetails(int id) async {
//     try {
//       isLoading.value = true;
//       error.value = '';
//       final result = await _repo.fetchTripDetails(id);
//       trip.value = result;
//     } catch (e) {
//       error.value = 'Failed to load trip details.';
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
