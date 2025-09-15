import 'package:flutter/material.dart';
import 'package:tahalf_albadil_app/models/candidate_model.dart';

class CandidateDetailsScreen extends StatelessWidget {
  final Candidate candidate;

  const CandidateDetailsScreen({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(candidate.name, style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 80,
                backgroundImage: NetworkImage(candidate.photoUrl),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              candidate.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 10),
            Text(
              candidate.biography,
              style: TextStyle(fontSize: 16, fontFamily: 'Cairo'),
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }
}
