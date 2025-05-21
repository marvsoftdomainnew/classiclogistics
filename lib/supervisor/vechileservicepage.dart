import 'package:flutter/material.dart';


class VehicleServicePage extends StatefulWidget {
  @override
  _VehicleServicePageState createState() => _VehicleServicePageState();
}

class _VehicleServicePageState extends State<VehicleServicePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final List<Map<String, TextEditingController>> _dynamicControllers = [];
  final List<Map<String, String>> _submittedData = [];

  @override
  void dispose() {
    for (var fieldControllers in _dynamicControllers) {
      fieldControllers.forEach((key, controller) {
        controller.dispose();
      });
    }
    super.dispose();
  }

  void _addDynamicField() {
    setState(() {
      _dynamicControllers.add({
        'Part No.': TextEditingController(),
        'Description': TextEditingController(),
        'UoM': TextEditingController(),
        'Qty.': TextEditingController(),
      });
    });
  }

  void _removeDynamicField(int index) {
    setState(() {
      _dynamicControllers.removeAt(index);
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      List<Map<String, String>> formData = [];
      for (var fieldControllers in _dynamicControllers) {
        Map<String, String> entry = {};
        fieldControllers.forEach((key, controller) {
          entry[key] = controller.text;
        });
        formData.add(entry);
      }
      setState(() {
        _submittedData.addAll(formData);
        _dynamicControllers.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Form submitted successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Center(child: Text('Vehicle Service Inspection',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                'Inspection List Form',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Add and review parts inspected during vehicle service.',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              const SizedBox(height: 24),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Dynamic Fields Section with Headings
                    if (_dynamicControllers.isNotEmpty)
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Part No.',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              'Description',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'UoM',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Qty.',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                      ),
                    const SizedBox(height: 8),

                    // Generate Dynamic Fields
                    ..._dynamicControllers.asMap().entries.map((entry) {
                      int index = entry.key;
                      Map<String, TextEditingController> controllers =
                          entry.value;
                      return Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              controller: controllers['Part No.'],
                              decoration: InputDecoration(
                                labelText: 'Part No.',
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 3,
                            child: TextFormField(
                              controller: controllers['Description'],
                              decoration: InputDecoration(
                                labelText: 'Description',
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: controllers['UoM'],
                              decoration: InputDecoration(
                                labelText: 'UoM',
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: controllers['Qty.'],
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Qty.',
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                if (double.tryParse(value) == null) {
                                  return 'Invalid number';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: Icon(Icons.remove_circle, color: Colors.red),
                            onPressed: () => _removeDynamicField(index),
                          ),
                        ],
                      );
                    }).toList(),

                    const SizedBox(height: 16),

                    // Add Field Button
                    ElevatedButton.icon(
                      onPressed: _addDynamicField,
                      icon: Icon(Icons.add),
                      label: Text('Add Part',style: TextStyle(color: Colors.white),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Submit Button
                    ElevatedButton(
                      onPressed: _submitForm,
                      child: Text('Submit',style: TextStyle(color: Colors.white),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Submitted Data Section
              Text(
                'Submitted Data:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _submittedData.isEmpty
                  ? Text('No data submitted yet.')
                  : ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: _submittedData.length,
                itemBuilder: (context, index) {
                  final data = _submittedData[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      title: Text('Submission #${index + 1}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: data.entries.map((entry) {
                          return Text('${entry.key}: ${entry.value}');
                        }).toList(),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
