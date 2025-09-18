import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/deriver_responses/trip_response.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/trip_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TripDetailsScreen extends StatefulWidget {
  const TripDetailsScreen({super.key});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen>
    with SingleTickerProviderStateMixin {
  final TripController tripController = Get.find<TripController>();
  TripData? trip;

  @override
  void initState() {
    super.initState();
    final String tripId = Get.arguments?['id'] ?? '';
    trip = tripController.trips.firstWhereOrNull(
      (t) => t.id.toString() == tripId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: trip == null ? _buildNotFoundView() : _buildTripDetailsView(),
    );
  }

  // अगर trip नहीं मिली
  Widget _buildNotFoundView() {
    return Scaffold(
      appBar: _buildModernAppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded,
                size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'Trip Not Found (यात्रा नहीं मिली)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'The requested trip could not be located. (यह यात्रा उपलब्ध नहीं है)',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTripDetailsView() {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildTripStatusHeader(),
              const SizedBox(height: 24),
              _buildOrderDetailsSection(),
              const SizedBox(height: 20),
              _buildRouteSection(),
              const SizedBox(height: 20),
              _buildDriverDetailsSection(),
            ]),
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget _buildModernAppBar() {
    return AppBar(
      title: const Text(
        "Trip Details (यात्रा विवरण)",
        style: TextStyle(
            fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.white),
      ),
      backgroundColor: AppColors.appbarcolor,
      centerTitle: true,
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      iconTheme: IconThemeData(color: AppColors.white),
      backgroundColor: AppColors.appbarcolor,
      flexibleSpace: const FlexibleSpaceBar(
        title: Text(
          'Trip Details (यात्रा विवरण)',
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.white),
        ),
      ),
    );
  }

  Widget _buildTripStatusHeader() {
    final status = trip?.order?.status ?? 'Unknown';
    final statusColor = _getStatusColor(status);
    final statusIcon = _getStatusIcon(status);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [statusColor.withOpacity(0.1), Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: statusColor.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              statusIcon,
              size: 40,
              color: statusColor,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            status.toUpperCase(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: statusColor,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetailsSection() {
    return _buildModernSection(
      title: 'Order Information (ऑर्डर जानकारी)',
      icon: Icons.receipt_long_outlined,
      children: [
        _buildDetailTile(
          icon: Icons.calendar_today_outlined,
          title: 'Order Date (ऑर्डर तिथि)',
          value: trip?.order?.date ?? 'Not specified (नहीं दिया गया)',
        ),
        _buildDetailTile(
          icon: Icons.straighten_outlined,
          title: 'Distance (दूरी)',
          value: '${trip?.order?.distance ?? 0} KM',
        ),
      ],
    );
  }

  Widget _buildRouteSection() {
    return _buildModernSection(
      title: 'Route Details (मार्ग विवरण)',
      icon: Icons.route_outlined,
      children: [
        Row(
          children: [
            Column(
              children: [
                const Icon(Icons.circle, size: 12, color: Colors.green),
                Container(width: 2, height: 40, color: Colors.grey.shade300),
                const Icon(Icons.circle, size: 12, color: Colors.red),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FROM (से): ${trip?.order?.source ?? 'Not specified (नहीं दिया गया)'}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'TO (तक): ${trip?.order?.destination ?? 'Not specified (नहीं दिया गया)'}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDriverDetailsSection() {
    return _buildModernSection(
      title: 'Driver Information (ड्राइवर जानकारी)',
      icon: Icons.person_outline,
      children: [
        _buildDetailTile(
          icon: Icons.person,
          title: 'Driver Name (ड्राइवर नाम)',
          value: trip?.driver?.name ?? 'Not assigned (नियुक्त नहीं)',
        ),
        _buildDetailTile(
          icon: Icons.phone,
          title: 'Phone Number (फ़ोन नंबर)',
          value: trip?.driver?.mobile ?? 'Not available (उपलब्ध नहीं)',
        ),
        _buildDetailTile(
          icon: Icons.email_outlined,
          title: 'Email Address (ईमेल पता)',
          value: trip?.driver?.email ?? 'Not available (उपलब्ध नहीं)',
        ),
      ],
    );
  }

  Widget _buildModernSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.appbarcolor.withOpacity(0.1),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Icon(icon, color: AppColors.appbarcolor),
                const SizedBox(width: 8),
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.appbarcolor)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.appbarcolor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper: status color
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'in_progress':
        return Colors.orange;
      case 'scheduled':
        return Colors.blue;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // Helper: status icon
  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Icons.check_circle;
      case 'in_progress':
        return Icons.local_shipping;
      case 'scheduled':
        return Icons.schedule;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }
}
