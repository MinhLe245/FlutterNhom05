import 'dart:math';
import 'package:flutter/material.dart';

class MyList extends StatelessWidget {
  const MyList({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }
}

// Danh sách ảnh nền
final List<String> imageUrls = [
  "https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=800&q=80",
  "https://images.unsplash.com/photo-1506784365847-bbad939e9335?auto=format&fit=crop&w=800&q=80",
  "https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=800&q=80",
];

// Hàm random ảnh
String getRandomImage() {
  final random = Random();
  int index = random.nextInt(imageUrls.length);
  return imageUrls[index];
}

Widget myBody() {
  return ListView(
    scrollDirection: Axis.vertical,
    children: List.generate(
      10,
      (index) => item(
        tenLop: "XML và ứng dụng - Nhóm ${index + 1}",
        maLop: "2025-2026.TIN4583.00${index + 1}",
        hocVien: 50 + index,
      ),
    ).toList(),
  );
}

Widget item({required String tenLop, required String maLop, required int hocVien}) {
  return Container(
    padding: const EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
    margin: const EdgeInsets.all(10),
    height: 150,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      image: DecorationImage(
        image: NetworkImage(getRandomImage()),
        fit: BoxFit.cover,
        colorFilter: const ColorFilter.mode(
          Colors.black54,
          BlendMode.darken,
        ),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tenLop,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    maLop,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.more_horiz,
              color: Colors.white,
              size: 30,
            ),
          ],
        ),
        const SizedBox(height: 20),
        const SizedBox(height: 12),
        Text(
          "$hocVien học viên",
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ],
    ),
  );
}
