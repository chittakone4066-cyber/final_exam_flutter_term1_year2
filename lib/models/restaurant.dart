import 'package:cloud_firestore/cloud_firestore.dart';

class Restaurant {
  final String id;
  final String name;
  final String address;
  final String tel;

  const Restaurant({
    required this.address,
    required this.id,
    required this.name,
    required this.tel,
  }); 

  factory Restaurant.formFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Restaurant(
      address: data['address'] ?? 'No Address',
      id: doc.id,
      name: data['name'] ?? 'Unknown Restaurant',
      tel: data['tel'] ?? 'No tel',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'address': address, 'tel': tel};
  }
}
