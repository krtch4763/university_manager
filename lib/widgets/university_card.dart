import 'package:flutter/material.dart';
import '../models/university.dart';
import '../providers/university_provider.dart';
import '../screens/university_form_screen.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class UniversityCard extends StatelessWidget {
  final University university;
  const UniversityCard({super.key, required this.university});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: university.logoUrl != null && university.logoUrl!.isNotEmpty
                  ? Image.network(
                      university.logoUrl!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image,
                              color: Colors.grey, size: 30),
                    )
                  : Container(
                      width: 60,
                      height: 60,
                      color: Colors.indigo.shade100,
                      child: const Icon(Icons.school,
                          color: Colors.indigo, size: 30),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(university.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('จังหวัด: ${university.city}'),
                  Text('ประเภท: ${university.type}'),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.link, color: Colors.green),
              onPressed: () async {
                if (await canLaunchUrl(Uri.parse(university.website))) {
                  await launchUrl(Uri.parse(university.website),
                      mode: LaunchMode.externalApplication);
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.indigo),
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UniversityFormScreen(university: university),
                  ),
                );
                if (result == true) {
                  context.read<UniversityProvider>().load();
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                context.read<UniversityProvider>().deleteUniversity(university.id!);
              },
            ),
          ],
        ),
      ),
    );
  }
}
