// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:classic_logistics/models/request/supervisor_requests/supervisor_create_order_request.dart';
// import 'package:classic_logistics/models/response/supervisor_responses/order_response.dart';
// import 'package:classic_logistics/roots/app_routes.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/create_order_controller.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/driver_list_controller.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/vehicle_list_controller.dart';
// import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/vendor_list_controller.dart';
// import 'package:classic_logistics/widget/custom_dropdown.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class SupervisorCreateOrder extends StatefulWidget {
//   final bool isEditMode;
//   final OrderData? existingOrder;
//
//   const SupervisorCreateOrder({
//     Key? key,
//     this.isEditMode = false,
//     this.existingOrder,
//   }) : super(key: key);
//
//   @override
//   State<SupervisorCreateOrder> createState() => _CreateOrderScreenState();
// }
//
// class _CreateOrderScreenState extends State<SupervisorCreateOrder> {
//   final _formKey = GlobalKey<FormState>();
//   final createOrderController = Get.put(CreateOrderController());
//   final vendorController = Get.put(VendorListController());
//   final driverListController = Get.put(DriverListController());
//   final vehicleListController = Get.put(VehicleListController());
//
//   DateTime? selectedDate;
//   bool isLocalDriver = false;
//   String? selectedVendor;
//   String? selectedVehicle;
//   // String? selectedDriver;
//
//   String? selectedDriverId;
//   String? selectedDriverName;
//
//   final sourceController = TextEditingController();
//   final destinationController = TextEditingController();
//   final totalCostController = TextEditingController();
//   final advanceCostController = TextEditingController();
//   final distanceController = TextEditingController();
//
//   final localDriverNameController = TextEditingController();
//   final localDriverMobileController = TextEditingController();
//   final localVehicleNumberController = TextEditingController();
//
//   InputDecoration _inputDecoration(String label, [IconData? icon]) {
//     return InputDecoration(
//       labelText: label,
//       prefixIcon: icon != null ? Icon(icon) : null,
//       border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//     if (widget.isEditMode && widget.existingOrder != null) {
//       final data = widget.existingOrder!;
//       selectedDate = DateTime.tryParse(data.date);
//       selectedVendor = data.vendorId;
//       sourceController.text = data.source;
//       destinationController.text = data.destination;
//       distanceController.text = data.distance;
//       totalCostController.text = data.cost;
//       advanceCostController.text = data.advanceAmount;
//
//       isLocalDriver = data.islocalDriver ?? false;
//
//       if (isLocalDriver) {
//         localDriverNameController.text = data.driverName ?? '';
//         localDriverMobileController.text = data.driverMobile ?? '';
//         localVehicleNumberController.text = data.vehicleNo ?? '';
//       } else {
//         selectedDriver = data.name ?? '';
//         selectedVehicle = data.vehicleName ?? '';
//       }
//
//       // isLocalDriver = data.islocalDriver!;
//
//       // if (isLocalDriver) {
//       //   localDriverNameController.text = data.driverName!;
//       //   localDriverMobileController.text = data.driverMobile!;
//       //   localVehicleNumberController.text = data.vehicleNo!;
//       // } else {
//       //   selectedDriver = data.name;
//       //   selectedVehicle = data.vehicleName;
//       // }
//     }
//   }
//
//   Future<void> _pickDate() async {
//     DateTime? date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2100),
//     );
//     if (date != null) {
//       setState(() => selectedDate = date);
//     }
//   }
//
//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       if (selectedVendor == null) {
//         ScaffoldMessenger.of(context)
//             .showSnackBar(SnackBar(content: Text('Select a vendor')));
//         return;
//       }
//
//       final request = CreateOrderRequest(
//         date: selectedDate != null
//             ? "${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}"
//             : '',
//         employeeId: "", // Replace with actual
//         vendorId: selectedVendor!,
//         source: sourceController.text,
//         destination: destinationController.text,
//         distance: distanceController.text,
//         cost: totalCostController.text,
//         advanceCost: advanceCostController.text,
//         islocalDriver: isLocalDriver,
//         vehicleId: isLocalDriver ? '' : selectedVehicle ?? '',
//         driverId: isLocalDriver ? '' : selectedDriverId ?? '',   // ✅ Corrected
//         driverName: isLocalDriver
//             ? localDriverNameController.text
//             : selectedDriverName ?? '',
//         // driverId: isLocalDriver ? '' : selectedDriver ?? '',
//         // driverName: isLocalDriver ? localDriverNameController.text : '',
//         driverMobile: isLocalDriver ? localDriverMobileController.text : '',
//         vehicleNo: isLocalDriver ? localVehicleNumberController.text : '',
//       );
//
//       // Future<void> action = widget.isEditMode
//       //     ? createOrderController.updateOrder(widget.existingOrder!.id, request)
//       //     : createOrderController.createOrder(request);
//
//       // action.then((_) {
//
//       createOrderController.createOrder(request).then((_) {
//         if (createOrderController.errorMessage.isEmpty) {
//           ScaffoldMessenger.of(context)
//               .showSnackBar(SnackBar(content: Text("Order Created")));
//           Get.offAllNamed(AppRoutes.supervisorDashboard);
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//               content: Text(createOrderController.errorMessage.value)));
//         }
//       });
//     }
//   }
//
//   @override
//   void dispose() {
//     sourceController.dispose();
//     destinationController.dispose();
//     totalCostController.dispose();
//     advanceCostController.dispose();
//     distanceController.dispose();
//     localDriverNameController.dispose();
//     localDriverMobileController.dispose();
//     localVehicleNumberController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: AppBar(
//         title: Text(widget.isEditMode ? 'Edit Order' : 'Create Order',
//             style: TextStyle(color: Colors.white)),
//         backgroundColor: AppColors.appbarcolor,
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(children: [
//               TextFormField(
//                 readOnly: true,
//                 onTap: _pickDate,
//                 controller: TextEditingController(
//                   text: selectedDate == null
//                       ? ''
//                       : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
//                 ),
//                 decoration: _inputDecoration('Date *', Icons.calendar_today),
//                 validator: (_) =>
//                     selectedDate == null ? 'Date is required' : null,
//               ),
//               SizedBox(height: 12),
//               Obx(() {
//                 if (vendorController.isLoading.value) {
//                   return CircularProgressIndicator();
//                 }
//
//                 final items = vendorController.vendors
//                     .map((e) => DropdownItem(
//                           key: e.id.toString(),
//                           value: e.tradeName ?? 'Unknown',
//                         ))
//                     .toList();
//
//                 return CustomDropdown(
//                   label: 'Vendor *',
//                   items: items,
//                   value: selectedVendor,
//                   onChanged: (val) => setState(() => selectedVendor = val),
//                   prefixIcon: Icon(Icons.store),
//                   validator: (val) =>
//                       val == null || val.isEmpty ? 'Required' : null,
//                 );
//               }),
//               SizedBox(height: 12),
//               TextFormField(
//                 controller: sourceController,
//                 decoration: _inputDecoration("Source *", Icons.location_on),
//                 validator: (val) =>
//                     val == null || val.isEmpty ? 'Required' : null,
//               ),
//               SizedBox(height: 12),
//               TextFormField(
//                 controller: destinationController,
//                 decoration: _inputDecoration("Destination *", Icons.flag),
//                 validator: (val) =>
//                     val == null || val.isEmpty ? 'Required' : null,
//               ),
//               SizedBox(height: 12),
//               TextFormField(
//                 controller: distanceController,
//                 decoration: _inputDecoration("Distance", Icons.route),
//                 keyboardType: TextInputType.number,
//               ),
//               SizedBox(height: 12),
//               TextFormField(
//                 controller: totalCostController,
//                 decoration: _inputDecoration("Total Cost *", Icons.money),
//                 keyboardType: TextInputType.number,
//                 validator: (val) =>
//                     val == null || val.isEmpty ? 'Required' : null,
//               ),
//               SizedBox(height: 12),
//               TextFormField(
//                 controller: advanceCostController,
//                 decoration: _inputDecoration("Advance Cost", Icons.payments),
//                 keyboardType: TextInputType.number,
//               ),
//               SizedBox(height: 12),
//               CheckboxListTile(
//                 value: isLocalDriver,
//                 onChanged: (val) =>
//                     setState(() => isLocalDriver = val ?? false),
//                 title: Text("Use Local Driver"),
//               ),
//               if (isLocalDriver) ...[
//                 TextFormField(
//                   controller: localDriverNameController,
//                   decoration: _inputDecoration("Driver Name", Icons.person),
//                   validator: (val) =>
//                       val == null || val.isEmpty ? 'Required' : null,
//                 ),
//                 SizedBox(height: 12),
//                 TextFormField(
//                   controller: localDriverMobileController,
//                   decoration: _inputDecoration("Mobile", Icons.phone),
//                   validator: (val) =>
//                       val == null || val.isEmpty ? 'Required' : null,
//                 ),
//                 SizedBox(height: 12),
//                 TextFormField(
//                   controller: localVehicleNumberController,
//                   decoration:
//                       _inputDecoration("Vehicle No", Icons.directions_car),
//                   validator: (val) =>
//                       val == null || val.isEmpty ? 'Required' : null,
//                 ),
//               ] else ...[
//
//           Obx(() {
//     final items = driverListController.Driver.map((e) => DropdownItem(
//     key: e.id.toString(),          // 👈 ID jayega backend me
//     value: e.name ?? 'Unknown',    // 👈 Name dikhega UI me
//     )).toList();
//
//     return CustomDropdown(
//     label: 'Driver *',
//     value: selectedDriverId, // yaha ID store hoti hai
//     items: items,
//     onChanged: (val) {
//     setState(() {
//     selectedDriverId = val;
//
//     // ID se corresponding name bhi le lo
//     final selectedDriver = driverListController.Driver.firstWhere(
//     (e) => e.id.toString() == val,
//     );
//
//     selectedDriverName = selectedDriver.name;
//     });
//     },
//     prefixIcon: Icon(Icons.person),
//     validator: (val) => val == null || val.isEmpty ? 'Required' : null,
//     );
//     });
//
//     // Obx(() {
//                 //   final items =
//                 //       driverListController.Driver.map((e) => DropdownItem(
//                 //             key: e.id.toString(),
//                 //             value: e.name ?? 'Unknown',
//                 //           )).toList();
//                 //
//                 //   return CustomDropdown(
//                 //     label: 'Driver *',
//                 //     value: selectedDriver,
//                 //     items: items,
//                 //     onChanged: (val) => setState(() => selectedDriver = val),
//                 //     prefixIcon: Icon(Icons.person),
//                 //     validator: (val) =>
//                 //         val == null || val.isEmpty ? 'Required' : null,
//                 //   );
//                 // }),
//                 SizedBox(height: 12),
//                 Obx(() {
//                   final items = vehicleListController.vehicle
//                       .map((e) => DropdownItem(
//                             key: e.id.toString(),
//                             value: e.vehicleName ?? 'Unknown',
//                           ))
//                       .toList();
//
//                   return CustomDropdown(
//                     label: 'Vehicle *',
//                     value: selectedVehicle,
//                     items: items,
//                     onChanged: (val) => setState(() => selectedVehicle = val),
//                     prefixIcon: Icon(Icons.directions_car),
//                     validator: (val) =>
//                         val == null || val.isEmpty ? 'Required' : null,
//                   );
//                 }),
//               ],
//               SizedBox(height: 20),
//               Obx(() {
//                 return SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: createOrderController.isLoading.value
//                         ? null
//                         : _submitForm,
//                     child: createOrderController.isLoading.value
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text("Submit", style: TextStyle(fontSize: 16)),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.orange[700],
//                       padding: EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//             ]),
//           ),
//         ),
//       ),
//     );
//   }
// }
