// // import 'package:classic_logistics/constants/app_colors.dart';
// // import 'package:classic_logistics/models/response/supervisor_responses/order_detail_response.dart';
// // import 'package:classic_logistics/supervisor/supervisor_views/supervisor_create_order.dart';
// // import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/complete_order_controller.dart';
// // import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_detail_controller.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';

// // class SuperVisorOrderDetailsScreen extends StatefulWidget {
// //   @override
// //   State<SuperVisorOrderDetailsScreen> createState() =>
// //       _SuperVisorOrderDetailsScreenState();
// // }

// // class _SuperVisorOrderDetailsScreenState
// //     extends State<SuperVisorOrderDetailsScreen> {
// //   late final OrderDetailController controller;
// //   late final String orderID;
// //   late final CompleteOrderController statusController;

// //   @override
// //   void initState() {
// //     super.initState();
// //     orderID = Get.arguments['id'];
// //     controller = Get.put(OrderDetailController());
// //     statusController = Get.put(CompleteOrderController());
// //     controller.fetchOrderDetail(orderID);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF7F9FC),
// //       appBar: AppBar(
// //         title: Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             const Text(
// //               "Details of the assigned order",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
// //             ),
// //             ElevatedButton.icon(
// //               onPressed: () {
// //                 // Handle edit action
// //               },
// //               icon: const Icon(Icons.edit_outlined, size: 18),
// //               label: const Text("Edit"),
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: AppColors.appbarcolor,
// //                 foregroundColor: Colors.white,
// //                 padding:
// //                     const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(25),
// //                 ),
// //                 elevation: 2,
// //               ),
// //             )
// //           ],
// //         ),
// //         backgroundColor: AppColors.appbarcolor,
// //         iconTheme: const IconThemeData(color: Colors.white),
// //         centerTitle: true,
// //         elevation: 4,
// //       ),
// //       body: SafeArea(
// //         child: Obx(() {
// //           if (controller.isLoading.value) {
// //             return const Center(child: CircularProgressIndicator());
// //           }

// //           if (controller.errorMessage.isNotEmpty) {
// //             return Center(child: Text(controller.errorMessage.value));
// //           }

// //           final order = controller.orderDetail.value?.data;
// //           if (order == null) {
// //             return const Center(child: Text("Order not found."));
// //           }

// //           return SingleChildScrollView(
// //             padding: const EdgeInsets.all(16.0),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 _headerSection(order),
// //                 const SizedBox(height: 16),
// //                 _buildSection("📦 Order Info", [
// //                   // _infoTile(Icons.receipt_long, "Order ID", order.id),
// //                   _infoTile(Icons.confirmation_number_outlined, "Order No",
// //                       order.orderNo),
// //                   _infoTile(Icons.info_outline, "Status", order.status,
// //                       valueColor: _getStatusColor(order.status)),
// //                 ]),
// //                 _buildSection("🧑 Vendor Info", [
// //                   _infoTile(Icons.person_outline, "Vendor Name",
// //                       order.vendor.legalName),
// //                   _infoTile(Icons.phone_outlined, "Vendor Contact",
// //                       order.vendor.mobile),
// //                 ]),
// //                 _buildSection("📍 Route Info", [
// //                   _infoTile(Icons.location_on_outlined, "Source", order.source),
// //                   _infoTile(
// //                       Icons.flag_outlined, "Destination", order.destination),
// //                   _infoTile(
// //                       Icons.map_outlined, "Distance", "${order.distance} km"),
// //                   _infoTile(Icons.date_range, "Date", order.date),
// //                 ]),
// //                 _buildSection("💰 Payment Info", [
// //                   _infoTile(Icons.attach_money, "Cost", "₹${order.cost}"),
// //                   _infoTile(Icons.money_outlined, "Advance",
// //                       "₹${order.advanceAmount}"),
// //                 ]),
// //                 _buildSection("🧑 Assigned Driver Info", [
// //                   if (order.vehicleOnboarding.isNotEmpty) ...[
// //                     _infoTile(Icons.person, "Driver Name",
// //                         order.vehicleOnboarding.first.driverName ?? "N/A"),
// //                     _infoTile(Icons.phone, "Driver Mobile",
// //                         order.vehicleOnboarding.first.driverMobile ?? "N/A"),
// //                   ] else
// //                     const Text("No driver assigned."),
// //                 ]),
// //               ],
// //             ),
// //           );
// //         }),
// //       ),
// //       floatingActionButton: Obx(() {
// //         final order = controller.orderDetail.value?.data;
// //         if (order == null) return const SizedBox.shrink();

// //         return FloatingActionButton.extended(
// //           backgroundColor: AppColors.appbarcolor,
// //           onPressed: () async {
// //             await statusController.updateStatus(order.id);
// //             await controller.fetchOrderDetail(order.id); // Refresh after update
// //           },
// //           label: statusController.isLoading.value
// //               ? const SizedBox(
// //                   height: 20,
// //                   width: 20,
// //                   child: CircularProgressIndicator(
// //                     color: Colors.white,
// //                     strokeWidth: 2,
// //                   ),
// //                 )
// //               : const Text("Update Status", style: TextStyle(fontSize: 14)),
// //           icon: const Icon(Icons.check_circle_outline),
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //         );
// //       }),
// //     );
// //   }

// //   Widget _headerSection(OrderData order) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Text(
// //               "Details of the assigned order",
// //               style: TextStyle(fontSize: 16, color: Colors.grey[700]),
// //             ),
// //             ElevatedButton.icon(
// //               onPressed: () {
// //                 Get.to(() => SupervisorCreateOrder(
// //                       isEditMode: true,
// //                     ));
// //               },
// //               icon: Icon(Icons.edit, size: 18),
// //               label: Text("Edit Order"),
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: AppColors.appbarcolor,
// //                 foregroundColor: Colors.white,
// //                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //                 textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(25),
// //                 ),
// //               ),
// //             )
// //           ],
// //         )
// //       ],
// //     );
// //   }

// //   Widget _buildSection(String title, List<Widget> tiles) {
// //     return Padding(
// //       padding: const EdgeInsets.only(bottom: 20),
// //       child: Card(
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
// //         elevation: 2,
// //         child: Padding(
// //           padding: const EdgeInsets.all(16),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(title,
// //                   style: const TextStyle(
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.bold,
// //                     color: Color(0xFF2D3C63),
// //                   )),
// //               const SizedBox(height: 12),
// //               ...tiles,
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _infoTile(IconData icon, String title, String value,
// //       {Color? valueColor}) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Icon(icon, color: AppColors.appbarcolor, size: 20),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(title,
// //                     style: TextStyle(
// //                       fontWeight: FontWeight.w500,
// //                       fontSize: 13,
// //                       color: Colors.grey[600],
// //                     )),
// //                 const SizedBox(height: 4),
// //                 Text(
// //                   value,
// //                   style: TextStyle(
// //                     fontSize: 15,
// //                     color: valueColor ?? Colors.black87,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Color _getStatusColor(String status) {
// //     switch (status.toLowerCase()) {
// //       case 'completed':
// //         return Colors.green;
// //       case 'pending':
// //         return Colors.orange;
// //       case 'cancelled':
// //         return Colors.red;
// //       default:
// //         return Colors.grey;
// //     }
// //   }
// // }

// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:classic_logistics/models/response/supervisor_responses/order_response.dart';
// import 'package:classic_logistics/supervisor/supervisor_views/supervisor_create_order.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/complete_order_controller.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_detail_controller.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_list_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SuperVisorOrderDetailsScreen extends StatefulWidget {
//   @override
//   State<SuperVisorOrderDetailsScreen> createState() =>
//       _SuperVisorOrderDetailsScreenState();
// }

// class _SuperVisorOrderDetailsScreenState
//     extends State<SuperVisorOrderDetailsScreen> {
//   final OrderController orderController = Get.find<OrderController>();
//   late final OrderDetailController controller;

//   @override
//   Widget build(BuildContext context) {
//     final String orderID = Get.arguments['id'];
//     final OrderData? order = orderController.orders.firstWhereOrNull(
//       (o) => o.id.toString() == orderID,
//     );

//     return Scaffold(
//       appBar: AppBar(
//         headerSection(order!),
//         backgroundColor: AppColors.appbarcolor,
//         iconTheme: IconThemeData(color: Colors.white),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: Obx(() {
//           if (controller.isLoading.value) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (controller.errorMessage.isNotEmpty) {
//             return Center(child: Text(controller.errorMessage.value));
//           }

//           final order = controller.orderDetail.value?.data;
//           if (order == null) {
//             return const Center(child: Text("Order not found."));
//           }

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 16),
//                 _buildSection("📦 Order Info", [
//                   // _infoTile(Icons.receipt_long, "Order ID", order.id),
//                   _infoTile(Icons.confirmation_number_outlined, "Order No",
//                       order.orderNo),
//                   _infoTile(Icons.info_outline, "Status", order.status,
//                       valueColor: _getStatusColor(order.status)),
//                 ]),
//                 _buildSection("🧑 Vendor Info", [
//                   _infoTile(Icons.person_outline, "Vendor Name",
//                       order.vendor.legalName),
//                   _infoTile(Icons.phone_outlined, "Vendor Contact",
//                       order.vendor.mobile),
//                 ]),
//                 _buildSection("📍 Route Info", [
//                   _infoTile(Icons.location_on_outlined, "Source", order.source),
//                   _infoTile(
//                       Icons.flag_outlined, "Destination", order.destination),
//                   _infoTile(
//                       Icons.map_outlined, "Distance", "${order.distance} km"),
//                   _infoTile(Icons.date_range, "Date", order.date),
//                 ]),
//                 _buildSection("💰 Payment Info", [
//                   _infoTile(Icons.attach_money, "Cost", "₹${order.cost}"),
//                   _infoTile(Icons.money_outlined, "Advance",
//                       "₹${order.advanceAmount}"),
//                 ]),
//                 _buildSection("🧑 Assigned Driver Info", [
//                   if (order.vehicleOnboarding.isNotEmpty) ...[
//                     _infoTile(Icons.person, "Driver Name",
//                         order.vehicleOnboarding.first.driverName ?? "N/A"),
//                     _infoTile(Icons.phone, "Driver Mobile",
//                         order.vehicleOnboarding.first.driverMobile ?? "N/A"),
//                   ] else
//                     const Text("No driver assigned."),
//                 ]),
//               ],
//             ),
//           );
//         }),
//       ),
//       floatingActionButton: order == null
//           ? null
//           : SizedBox(
//               height: 38,
//               child: FloatingActionButton.extended(
//                 backgroundColor: AppColors.appbarcolor,
//                 onPressed: () async {
//                   final CompleteOrderController statusController =
//                       Get.put(CompleteOrderController());
//                   await statusController.updateStatus(order.id.toString());
//                 },
//                 label: Text(
//                   "Update Status",
//                   style: TextStyle(fontSize: 12),
//                 ),
//                 extendedPadding:
//                     EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget headerSection(OrderData order) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               "Details of the assigned order",
//               style: TextStyle(fontSize: 16, color: Colors.grey[700]),
//             ),
//             ElevatedButton.icon(
//               onPressed: () {
//                 Get.to(() => SupervisorCreateOrder(
//                       isEditMode: true,
//                       existingOrder: order,
//                     ));
//               },
//               icon: Icon(Icons.edit, size: 18),
//               label: Text("Edit Order"),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.appbarcolor,
//                 foregroundColor: Colors.white,
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                 textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(25),
//                 ),
//               ),
//             )
//           ],
//         )
//       ],
//     );
//   }

//   Widget _buildSection(String title, List<Widget> tiles) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//         elevation: 2,
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(title,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF2D3C63),
//                   )),
//               const SizedBox(height: 12),
//               ...tiles,
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _infoTile(IconData icon, String title, String value,
//       {Color? valueColor}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, color: AppColors.appbarcolor, size: 20),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w500,
//                       fontSize: 13,
//                       color: Colors.grey[600],
//                     )),
//                 const SizedBox(height: 4),
//                 Text(
//                   value,
//                   style: TextStyle(
//                     fontSize: 15,
//                     color: valueColor ?? Colors.black87,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
// }
