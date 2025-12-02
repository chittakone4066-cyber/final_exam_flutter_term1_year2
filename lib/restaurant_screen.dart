import 'package:aj_song/models/restaurant.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class RestaurantScreen extends StatefulWidget {
  const RestaurantScreen({super.key});

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  
  final CollectionReference restaurantCollection = FirebaseFirestore.instance
      .collection('restaurants');
  Future<void> deleteRestaurant(String restaurantId) async {
    await restaurantCollection.doc(restaurantId).delete();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('ລຶບຂໍ້ມູນສຳເລັດ!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restaurant List Page'),
        backgroundColor: Colors.purple,
      ),
      body: StreamBuilder(
        stream: restaurantCollection.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Text('ມີບາງຢ່າງຜິດພາດເກີດຂື້ນ');
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: const Text('ຍັງບໍ່ມີຂໍ້ມູນຮ້ານອາຫານເທື່ອ'));
          }
          final List<Restaurant> restaurantList = snapshot.data!.docs.map((
            doc,
          ) {
            return Restaurant.formFirestore(doc);
          }).toList();
          return ListView.builder(
            itemCount: restaurantList.length,
            itemBuilder: (BuildContext context, int index) {
              final restaurant = restaurantList[index];
              return Card(
                elevation: 3,
                child: ListTile(
                  title: Text(restaurant.name),
                  subtitle: Text(restaurant.address),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(restaurant.tel),
                      IconButton(
                        onPressed: () {
                          deleteRestaurant(restaurant.id);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
