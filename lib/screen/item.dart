// file: item_page.dart

import 'package:flutter/material.dart';
import '../models/foodmenu.dart'; // import ไฟล์เดิม
import 'addform.dart';

class ItemPage extends StatefulWidget {
  const ItemPage({super.key});

  @override
  State<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends State<ItemPage> {
  // ใช้ List<FoodMenu> เหมือนเดิม แต่เก็บข้อมูลกล้อง
  final List<FoodMenu> cameras = [
    FoodMenu(name: "Sony Alpha 7S", type: FoodType.steak.ty, component: "Full-frame, Low light king", price: 65900, foodpic: Foodpic.menu8),
    FoodMenu(name: "GoPro HERO", type: FoodType.noodle.ty, component: "Waterproof, 5.3K Video", price: 14500, foodpic: Foodpic.menu5),
    FoodMenu(name: "Security Camera", type: FoodType.security.ty, component: "Outdoor, Night Vision", price: 4900, foodpic: Foodpic.menu6),
  ];

  Color getBackgroundColor(String type) {
    if (type == FoodType.steak.ty) return Colors.blue.shade100;
    if (type == FoodType.fastfood.ty) return Colors.purple.shade100;
    if (type == FoodType.noodle.ty) return Colors.orange.shade100;
    if (type == FoodType.healthy.ty) return Colors.brown.shade100;
    if (type == FoodType.security.ty) return Colors.grey.shade300;
    return Colors.grey.shade200;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Camera Catalog"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 80.0),
        itemCount: cameras.length,
        itemBuilder: (context, index) {
          final item = cameras[index];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: getBackgroundColor(item.type),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text("ชนิด: ${item.type}", style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                      const SizedBox(height: 10),
                      Text("ราคา: ${item.price} บาท", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.0),
                  child: Image.asset(item.foodpic.image, width: 100, height: 100, fit: BoxFit.cover),
                )
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add_a_photo_outlined),
        onPressed: () async {
          final newCamera = await Navigator.push<FoodMenu>(
            context,
            MaterialPageRoute(builder: (context) => const AddForm()),
          );

          if (newCamera != null) {
            setState(() {
              cameras.add(newCamera);
            });
          }
        },
      ),
    );
  }
}