// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:flutter/material.dart';

// class VehicleServicePage extends StatefulWidget {
//   @override
//   _VehicleServicePageState createState() => _VehicleServicePageState();
// }

// class _VehicleServicePageState extends State<VehicleServicePage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final List<Map<String, TextEditingController>> _dynamicControllers = [];
//   final List<Map<String, String>> _submittedData = [];

//   @override
//   void dispose() {
//     for (var fieldControllers in _dynamicControllers) {
//       fieldControllers.forEach((_, controller) => controller.dispose());
//     }
//     super.dispose();
//   }

//   void _addDynamicField() {
//     setState(() {
//       _dynamicControllers.add({
//         'Part No.': TextEditingController(),
//         'Description': TextEditingController(),
//         'UoM': TextEditingController(),
//         'Qty.': TextEditingController(),
//       });
//     });
//   }

//   void _removeDynamicField(int index) {
//     setState(() {
//       _dynamicControllers.removeAt(index);
//     });
//   }

//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       final formData = _dynamicControllers.map((controllers) {
//         return {
//           for (var field in controllers.entries) field.key: field.value.text
//         };
//       }).toList();

//       setState(() {
//         _submittedData.addAll(formData);
//         _dynamicControllers.clear();
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Form submitted successfully!')),
//       );
//     }
//   }

//   Widget _buildPartCard(int index, Map<String, TextEditingController> controllers) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             _buildTextField("Part No.", controllers['Part No.']!),
//             const SizedBox(height: 10),
//             _buildTextField("Description", controllers['Description']!),
//             const SizedBox(height: 10),
//             Row(
//               children: [
//                 Expanded(child: _buildTextField("UoM", controllers['UoM']!)),
//                 const SizedBox(width: 10),
//                 Expanded(child: _buildTextField("Qty.", controllers['Qty.']!, isNumber: true)),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Align(
//               alignment: Alignment.centerRight,
//               child: IconButton(
//                 onPressed: () => _removeDynamicField(index),
//                 icon: const Icon(Icons.delete_forever, color: Colors.red),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(String label, TextEditingController controller, {bool isNumber = false}) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: isNumber ? TextInputType.number : TextInputType.text,
//       decoration: InputDecoration(
//         labelText: label,
//         border: const OutlineInputBorder(),
//       ),
//       validator: (value) {
//         if (value == null || value.isEmpty) return 'Required';
//         if (isNumber && double.tryParse(value) == null) return 'Invalid number';
//         return null;
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: AppBar(
//         title: const Text('Vehicle Service Inspection'),
//         backgroundColor: AppColors.darkPrimary,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Text('Inspection List Form',
//                   style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 6),
//               Text(
//                 'Add and review parts inspected during vehicle service.',
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
//               ),
//               const SizedBox(height: 20),

//               // Dynamic Parts List
//               ..._dynamicControllers.asMap().entries.map(
//                 (entry) => _buildPartCard(entry.key, entry.value),
//               ),

//               const SizedBox(height: 16),

//               // Add Part Button
//               ElevatedButton.icon(
//                 onPressed: _addDynamicField,
//                 icon: const Icon(Icons.add, color: AppColors.white,),
//                 label: const Text('Add Part', style: TextStyle(color: AppColors.white),),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.accentGreen,
//                   padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
//                   textStyle: const TextStyle(fontSize: 16),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Submit Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: _submitForm,
//                   child: const Text('Submit', style: TextStyle(color: AppColors.white),),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.darkPrimary,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     textStyle: const TextStyle(fontSize: 16),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // Submitted Data
//               if (_submittedData.isNotEmpty) ...[
//                 Text('Submitted Data',
//                     style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 12),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: _submittedData.length,
//                   itemBuilder: (context, index) {
//                     final data = _submittedData[index];
//                     return Card(
//                       elevation: 2,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       margin: const EdgeInsets.symmetric(vertical: 6),
//                       child: ListTile(
//                         title: Text('Submission #${index + 1}'),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: data.entries
//                               .map((entry) => Text('${entry.key}: ${entry.value}'))
//                               .toList(),
//                         ),
//                       ),
//                     );
//                   },
//                 )
//               ] else
//                 const Text('No data submitted yet.'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
