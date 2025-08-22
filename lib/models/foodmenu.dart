// file: models/foodmenu.dart

// Enum นี้ยังชื่อ Foodpic แต่ข้างในเป็นข้อมูลกล้อง
enum Foodpic {
  menu1(namefood: "Canon EOS R8", image: "assets/images/1.png"),
  menu2(namefood: "Leica M-series", image: "assets/images/2.png"),
  menu3(namefood: "Fujifilm X100V", image: "assets/images/3.png"),
  menu4(namefood: "Compact Digital Pink", image: "assets/images/4.png"),
  menu5(namefood: "GoPro HERO", image: "assets/images/5.png"),
  menu6(namefood: "Security Camera", image: "assets/images/6.png"),
  menu7(namefood: "Zorki Rangefinder", image: "assets/images/7.png"),
  menu8(namefood: "Sony Alpha 7S", image: "assets/images/8.png"),
  menu9(namefood: "Leica Q2", image: "assets/images/9.png");

  const Foodpic({
    required this.image,
    required this.namefood, // ตัวแปรเดิม แต่ใช้เก็บชื่อกล้อง
  });
  final String image;
  final String namefood;
}

// Enum นี้ยังชื่อ FoodType แต่ข้างในเป็นชนิดของกล้อง
enum FoodType {
  steak(ty: "Mirrorless"), // ใช้ steak แทน Mirrorless
  fastfood(ty: "Compact"),   // ใช้ fastfood แทน Compact
  noodle(ty: "Action Camera"), // ใช้ noodle แทน Action Camera
  healthy(ty: "Rangefinder"), // ใช้ healthy แทน Rangefinder
  security(ty: "กล้องวงจรปิด"); // เพิ่มชนิดใหม่

  const FoodType({required this.ty});
  final String ty;
}

// Class นี้ยังชื่อ FoodMenu แต่ใช้เก็บข้อมูลกล้อง
class FoodMenu {
  final String name;       // ชื่อกล้อง
  final String type;       // ชนิดกล้อง
  final String component;  // อะไหล่/คุณสมบัติ
  final int price;         // ราคา
  final Foodpic foodpic;   // รูปภาพกล้อง

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
  });
}