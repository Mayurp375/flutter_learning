import 'package:flutter/material.dart';
import 'package:untitled/domain/data_model.dart';
import 'package:untitled/util/utils.dart';

class PatientProfileScreen extends StatelessWidget {
  final PatientData patient;

  const PatientProfileScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Soft background color for modern contrast
      backgroundColor: Utils.backgroundCustomColourByHexadecimal(),
      appBar: AppBar(
        title: const Text('Patient Profile'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 2. Header Section with Profile Photo
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.blueAccent.withOpacity(0.1),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage(
                        Utils.initializePhotoUrl(patient.id ?? ''),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    patient.name ?? 'Unknown Patient',
                    style: const TextStyle(
                      fontSize: 24, 
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Patient ID: ${patient.id ?? '-'}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ),

            // 3. Information Cards
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Medical Information",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard([
                    _infoRow(Icons.cake, 'Age', '${patient.age ?? '-'} Years'),
                    _infoRow(Icons.person_outline, 'Gender', patient.gender),
                    _infoRow(Icons.medical_services_outlined, 'Diagnosis', patient.diagnosis),
                  ]),
                  const SizedBox(height: 24),
                  const Text(
                    "Contact Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard([
                    _infoRow(Icons.phone_android, 'Phone', patient.phone),
                    _infoRow(Icons.location_on_outlined, 'Address', patient.address),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper: Creates a clean white card for a group of data
  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  // Helper: Creates a modern data row with an icon
  Widget _infoRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blueAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blueAccent, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                Text(
                  value ?? '-',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
