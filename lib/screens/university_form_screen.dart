import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/university.dart';
import '../providers/university_provider.dart';

class UniversityFormScreen extends StatefulWidget {
  final University? university;

  const UniversityFormScreen({super.key, this.university});

  @override
  State<UniversityFormScreen> createState() => _UniversityFormScreenState();
}

class _UniversityFormScreenState extends State<UniversityFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _types = ['รัฐ', 'เอกชน'];

  late TextEditingController _nameController;
  late TextEditingController _cityController;
  late TextEditingController _typeController;
  late TextEditingController _websiteController;
  late TextEditingController _logoController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.university?.name ?? '');
    _cityController = TextEditingController(text: widget.university?.city ?? '');
    _typeController = TextEditingController(text: widget.university?.type ?? '');
    _websiteController =
        TextEditingController(text: widget.university?.website ?? '');
    _logoController =
        TextEditingController(text: widget.university?.logoUrl ?? '');
  }

  void _saveForm() async {
    if (_formKey.currentState!.validate()) {
      final newUni = University(
        id: widget.university?.id,
        name: _nameController.text.trim(),
        city: _cityController.text.trim(),
        type: _typeController.text.trim(),
        website: _websiteController.text.trim(),
        logoUrl: _logoController.text.trim(),
      );

      final provider = context.read<UniversityProvider>();

      if (widget.university == null) {
        await provider.addUniversity(newUni);
      } else {
        await provider.updateUniversity(newUni);
      }

      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.university != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'แก้ไขข้อมูลมหาวิทยาลัย' : 'เพิ่มมหาวิทยาลัย'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              if (_logoController.text.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Image.network(
                    _logoController.text,
                    height: 100,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                  ),
                ),
              _textField(_nameController, 'ชื่อมหาวิทยาลัย'),
              const SizedBox(height: 12),
              _textField(_cityController, 'จังหวัด / เมือง'),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _typeController.text.isEmpty ? null : _typeController.text,
                decoration: const InputDecoration(
                  labelText: 'ประเภท (รัฐ / เอกชน)',
                  border: OutlineInputBorder(),
                ),
                items: _types
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => _typeController.text = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'กรุณาเลือกประเภท' : null,
              ),
              const SizedBox(height: 12),
              _textField(_websiteController, 'เว็บไซต์'),
              const SizedBox(height: 12),
              _textField(_logoController, 'URL โลโก้มหาวิทยาลัย'),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _saveForm,
                icon: const Icon(Icons.save),
                label: Text(isEdit ? 'บันทึกการแก้ไข' : 'เพิ่มข้อมูล'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textField(TextEditingController c, String label,
      {bool isNumber = false}) {
    return TextFormField(
      controller: c,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration:
          InputDecoration(labelText: label, border: const OutlineInputBorder()),
      validator: (v) => v == null || v.isEmpty ? 'กรุณากรอกข้อมูล' : null,
    );
  }
}
