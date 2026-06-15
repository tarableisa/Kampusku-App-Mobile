import 'package:flutter/material.dart';
import '../models/student.dart';

class DetailDataPage extends StatelessWidget {
  final Student student;
  const DetailDataPage({super.key, required this.student});

  Widget _buildRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: const Color(0xFF667eea)),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF667eea).withOpacity(0.4)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(value),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Data')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: Color(0xFF667eea),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.school, size: 64, color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),
            _buildRow(
              icon: Icons.numbers,
              label: 'Nomor',
              value: student.id.toString(),
            ),
            _buildRow(icon: Icons.person, label: 'Nama', value: student.name),
            _buildRow(
              icon: Icons.calendar_month,
              label: 'Tanggal Lahir',
              value: student.birthDate,
            ),
            _buildRow(
              icon: Icons.male,
              label: 'Jenis Kelamin',
              value: student.gender,
            ),
            _buildRow(
              icon: Icons.location_on,
              label: 'Alamat',
              value: student.address,
            ),
            _buildRow(
              icon: Icons.email_outlined,
              label: 'Email',
              value: student.email,
            ),
            _buildRow(
              icon: Icons.school_outlined,
              label: 'Jurusan',
              value: student.major,
            ),
            _buildRow(
              icon: Icons.phone,
              label: 'Nomor Telepon',
              value: student.phone,
            ),
          ],
        ),
      ),
    );
  }
}
