import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class AddAMCScreen extends StatefulWidget {
  const AddAMCScreen({super.key});

  @override
  State<AddAMCScreen> createState() => _AddAMCScreenState();
}

class _AddAMCScreenState extends State<AddAMCScreen> {
  final _formKey = GlobalKey<FormState>();
  String company = '';
  String product = '';
  int tenure = 12;
  double cost = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add AMC')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Company Name'),
                onSaved: (v) => company = v!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Product'),
                onSaved: (v) => product = v!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Tenure (months)'),
                keyboardType: TextInputType.number,
                onSaved: (v) => tenure = int.parse(v!),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Cost'),
                keyboardType: TextInputType.number,
                onSaved: (v) => cost = double.parse(v!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text('Save'),
                onPressed: () {
                  _formKey.currentState!.save();
                  FirestoreService().addAMC(
                    company: company,
                    product: product,
                    tenure: tenure,
                    cost: cost,
                  );
                  Navigator.pop(context);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
