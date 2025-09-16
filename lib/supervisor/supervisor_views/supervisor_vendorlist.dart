import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/vendor_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VendorListPage extends StatefulWidget {
  const VendorListPage({super.key});

  @override
  State<VendorListPage> createState() => _VendorListPageState();
}

class _VendorListPageState extends State<VendorListPage> {
  final VendorListController _vendorListController =
      Get.put(VendorListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text(
            "Vendor List",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppColors.appbarcolor,
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await _vendorListController
                .fetchVendors(); // <-- Make sure this exists
          },
          child: Obx(() {
            if (_vendorListController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (_vendorListController.error.isNotEmpty) {
              return Center(
                child: Text(
                  _vendorListController.error.value,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            final vendors = _vendorListController.vendors;

            if (vendors.isEmpty) {
              return const Center(child: Text('No vendors available.'));
            }

            return ListView.builder(
              physics:
                  const AlwaysScrollableScrollPhysics(), // Required for pull-to-refresh
              padding: const EdgeInsets.all(8.0),
              itemCount: vendors.length,
              itemBuilder: (context, index) {
                final vendor = vendors[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: const Icon(Icons.store, color: AppColors.primary),
                    title: Text(
                      vendor.tradeName ?? 'Unnamed Vendor',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            );
          }),
        ));
  }
}
