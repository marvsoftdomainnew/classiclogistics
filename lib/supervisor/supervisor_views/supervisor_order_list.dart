import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/order_response.dart';
import 'package:classic_logistics/models/response/trip_response.dart';
import 'package:classic_logistics/repository/supervisor_order_list_repo.dart';
import 'package:classic_logistics/repository/trip_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupervisorOrderListScreen extends StatefulWidget {
  @override
  _SupervisorOrderListScreenState createState() => _SupervisorOrderListScreenState();
}

class _SupervisorOrderListScreenState extends State<SupervisorOrderListScreen> {
  final SupervisorOrderListRepo _repo = SupervisorOrderListRepo();
  List<OrderData> _orders = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchTrips();
  }

  Future<void> _fetchTrips() async {
    try {
      final response = await _repo.fetchorders();
      if (response.status) {
        setState(() {
          _orders = response.data;
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = response.message;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = "Error fetching trips.";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Order List\n(ऑर्डर सूची)',
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : _orders.isEmpty
                  ? Center(child: Text("No trips found."))
                  : ListView.builder(
                      itemCount: _orders.length,
                      itemBuilder: (context, index) {
                        final orders = _orders[index];
                        return Padding(
                          padding: const EdgeInsets.only(top:8.0),
                          child: _buildTripCard(orders),
                        );
                      },
                    ),
    );
  }

  Widget _buildTripCard(OrderData order) {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoutes.tripdetails, arguments: {
          'id': order.id,
          // 'status': trip.status,
          // 'date': trip.createdAt,
        });
      },
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 1,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFF2D3C63).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(10),
                child: Icon(Icons.local_gas_station,
                    color: Color(0xFF2D3C63), size: 28),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Trip ID: ${order.id}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3C63),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text("Date: ${order.createdAt}",
                        style:
                            TextStyle(fontSize: 14, color: Colors.grey[700])),
                    Text(
                      "Status: ${order.status}",
                      style: TextStyle(
                        fontSize: 14,
                        color: _getStatusColor(order.status),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 19.0),
                child: Icon(Icons.arrow_forward_ios,
                    color: AppColors.appbarcolor, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'ongoing':
        return Colors.orange;
      case 'scheduled':
        return Colors.blue;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
