import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/university_provider.dart';
import '../widgets/university_card.dart';
import 'university_form_screen.dart';

class UniversityListScreen extends StatelessWidget {
  const UniversityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UniversityProvider>();
    final items = provider.items;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 6,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF3F51B5),
                Color(0xFF5C6BC0),
              ], // 💜 ไล่เฉดสีน้ำเงิน-ม่วง
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'University',
          style: TextStyle(
            color: Colors.white, // ✅ สีขาว
            fontSize: 22, // ✅ ขนาดใหญ่ขึ้น
            fontWeight: FontWeight.bold, // ✅ ตัวหนา
            letterSpacing: 1.3, // ✅ ระยะตัวอักษร
            shadows: [
              Shadow(
                offset: Offset(1, 1),
                blurRadius: 3,
                color: Colors.black26, // ✅ เงานุ่มๆ ให้ดูเด่น
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'รีเฟรชข้อมูล',
            onPressed: () => provider.load(),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.indigo.shade50,
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหาชื่อ / เมือง / ประเภท...',
                prefixIcon: const Icon(Icons.search, color: Colors.indigo),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => provider.search(v),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'ยังไม่มีข้อมูลมหาวิทยาลัย',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, i) =>
                        UniversityCard(university: items[i]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.add, color: Colors.white), // ✅ ไอคอนสีขาว
        label: const Text(
          'เพิ่มมหาวิทยาลัย',
          style: TextStyle(
            color: Colors.white, // ✅ ตัวหนังสือสีขาว
            fontWeight: FontWeight.bold, // ✅ หนาขึ้นให้เด่น
            fontSize: 16, // ✅ ใหญ่ขึ้นนิด
            letterSpacing: 0.5, // ✅ เพิ่มช่องไฟเล็กน้อย
          ),
        ),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UniversityFormScreen()),
          );
          if (result == true) context.read<UniversityProvider>().load();
        },
      ),
    );
  }
}
