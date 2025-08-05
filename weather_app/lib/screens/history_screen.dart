import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class HistoryScreen extends StatelessWidget {
  final FirestoreService _firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Saved Weather History')),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestoreService.getWeatherHistory(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text('Error loading history'));
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) return Center(child: Text('No history yet.'));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              return ListTile(
                title: Text('${data['city']} - ${data['temperature']}°C'),
                subtitle: Text('${data['condition']}'),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _firestoreService.deleteEntry(doc.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
