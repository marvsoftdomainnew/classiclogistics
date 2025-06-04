// controllers/trip_list_controller.dart

import 'package:classic_logistics/models/response/trip_model.dart';
import 'package:get/get.dart';

class TripListController extends GetxController {
  var tripList = <TripModel>[].obs;

  @override
  void onInit() {
    loadDummyTrips();
    super.onInit();
  }

  void loadDummyTrips() {
    tripList.value = [
      TripModel(
          id: '1',
          destination: 'Mumbai',
          date: '2025-06-01',
          status: 'Completed'),
      TripModel(
          id: '2', 
          destination: 'Delhi', 
          date: '2025-06-02', 
          status: 'Ongoing'),
      TripModel(
          id: '3',
          destination: 'Chennai',
          date: '2025-06-03',
          status: 'Scheduled'),
      TripModel(
          id: '4',
          destination: 'Bangalore',
          date: '2025-06-04',
          status: 'Cancelled'),
    ];
  }
}
