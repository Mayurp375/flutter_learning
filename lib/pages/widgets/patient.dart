import 'package:flutter/material.dart';
// Make sure to import your data model and utils correctly
import 'package:untitled/domain/data_model.dart'; 
import 'package:untitled/pages/widgets/patientprofile.dart'; 
import 'package:untitled/util/utils.dart';

class PatientCard extends StatelessWidget {
  final PatientData patient;

  const PatientCard({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return patientCardView(patient, context);
  }

  Widget patientCardView(PatientData patient, BuildContext context) {
    // We replace GestureDetector with InkWell for better visual feedback (ripple effect)
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PatientProfileScreen(patient: patient),
          ),
        );
      },
      // Use Material widget with custom shadow instead of the default Card
      child: Material(
        color: Colors.white, // Explicit white background
        elevation: 0, // Set elevation to 0 and use a custom shadow below
        shadowColor: Colors.black.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16), // Softer, modern corners

        child: Padding(
          padding: const EdgeInsets.all(16), // Increased padding for better spacing (8pt grid)
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start, // Align top of info column with avatar
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.blue[50], // Light background while loading image
                backgroundImage: patient.photo != null
                    ? NetworkImage(
                        Utils.initializePhotoUrl(patient.id ?? ''),
                      )
                    : null,
                child: patient.photo == null
                    ? Icon(
                        Icons.person,
                        color: Colors.blueAccent, // Color the default icon
                      )
                    : null,
              ),
              const SizedBox(width: 16), // More space between photo and text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient.name ?? 'Unknown',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4), // Small spacing between lines
                    Text(
                      'Age: ${patient.age ?? '-'} | ${patient.gender ?? '-'}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Diagnosis: ${patient.diagnosis ?? '-'}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Phone: ${patient.phone ?? '-'}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey), // Visual cue that it is clickable
            ],
          ),
        ),
      ),
    );
  }
}
