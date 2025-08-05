import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference _weatherRef =
      FirebaseFirestore.instance.collection('weather_history');

  Future<void> saveWeatherData(Map<String, dynamic> data) async {
    await _weatherRef.add({
      'city': data['name'],
      'temperature': data['main']['temp'],
      'condition': data['weather'][0]['description'],
      'timestamp': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getWeatherHistory() {
    return _weatherRef.orderBy('timestamp', descending: true).snapshots();
  }

  Future<void> deleteEntry(String docId) async {
    await _weatherRef.doc(docId).delete();
  }
}
