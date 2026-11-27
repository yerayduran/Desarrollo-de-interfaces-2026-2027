import 'package:flutter/material.dart';
import '../model/job_opportunity_data.dart';
import '../widgets/custom_text_field.dart';
import 'details_screen.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  bool _isRemote = false;
  bool _flutter = false;
  bool _android = false;
  bool _ios = false;
  RangeValues _salary = const RangeValues(20000, 35000);

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _goToDetails() {
    if (_formKey.currentState?.validate() ?? false) {
      final data = JobOpportunityData(
        title: _titleController.text.trim(),
        isRemote: _isRemote,
        flutter: _flutter,
        android: _android,
        ios: _ios,
        minSalary: _salary.start.round(),
        maxSalary: _salary.end.round(),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailsScreen(data: data)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sharing opportunities')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Titulo',
                controller: _titleController,
                obscureText: false,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Ingresa tu titulo de trabajo'
                    : null,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Remoto'),
                value: _isRemote,
                onChanged: (v) => setState(() => _isRemote = v),
              ),
              const SizedBox(height: 16),
              const Text('Coding experience in', style: TextStyle(fontSize: 16)),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Flutter'),
                value: _flutter,
                onChanged: (v) => setState(() => _flutter = v ?? false),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Android'),
                value: _android,
                onChanged: (v) => setState(() => _android = v ?? false),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('iOS'),
                value: _ios,
                onChanged: (v) => setState(() => _ios = v ?? false),
              ),
              const SizedBox(height: 16),
              const Text('Salary', style: TextStyle(fontSize: 16)),
              RangeSlider(
                values: _salary,
                min: 0,
                max: 100000,
                divisions: 20,
                labels: RangeLabels('${_salary.start.round()}', '${_salary.end.round()}'),
                onChanged: (v) => setState(() => _salary = v),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _goToDetails,
                child: const Text('Ver Detalles'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}