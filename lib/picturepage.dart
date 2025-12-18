import 'package:flutter/material.dart';

class Picturepage extends StatelessWidget {
  const Picturepage({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: myBody());
  }
}

Widget myBody() {
  return SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          part1(),
          SizedBox(height: 25),
          part2(),
          SizedBox(height: 25),
          part3(),
          SizedBox(height: 50),
          part4(),
          SizedBox(height: 10),
          part5(),
        ],
      ),
    ),
  );
}

Widget part1() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,

    children: [
      IconButton(
        onPressed: () {},
        icon: Icon(Icons.notifications),
        color: Colors.black,
        iconSize: 30,
      ),
      IconButton(
        onPressed: () {},
        icon: Icon(Icons.extension),
        color: Colors.black,
        iconSize: 30,
      ),
    ],
  );
}

Widget part2() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      Text(
        "Welcome,",
        style: TextStyle(
          fontSize: 40,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text("Charlie", style: TextStyle(fontSize: 30, color: Colors.black)),
    ],
  );
}

Widget part3() {
  return Column(
    children: [
      TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          hintText: "Search",
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: const Color.fromARGB(255, 18, 197, 48), width: 1),
          ),
        ),
      ),
    ],
  );
}
Widget part4(){

  return Column(
    children: [
      Text("Saved Places", style: TextStyle(fontSize: 20,color: Colors.black)),
    ],
  );
}
Widget part5() {
  // Khoảng cách 5.0 giữa các ảnh vẫn được giữ nguyên
  return GridView.count(
    crossAxisCount: 2, 
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(), 
    mainAxisSpacing: 5.0,
    crossAxisSpacing: 5.0, 
    padding: EdgeInsets.zero, 
    
    children: [
      _buildRoundedImage('assets/images/picture1.png'),
      _buildRoundedImage('assets/images/picture2.png'),
      _buildRoundedImage('assets/images/picture3.png'),
      _buildRoundedImage('assets/images/picture4.png'),
    ],
  );
}

// Hàm mới để xử lý việc làm ảnh nhỏ lại và bo tròn
Widget _buildRoundedImage(String imagePath) {
  return Padding(
    // 1. Tạo khoảng trống 10.0 xung quanh ảnh
    // Điều này làm cho ảnh thật sự nhỏ lại so với ô lưới 
    padding: const EdgeInsets.all(10.0), 
    child: ClipRRect(
      // 2. Bo tròn góc ảnh
      borderRadius: BorderRadius.circular(15.0), // Giá trị 15.0 để bo tròn rõ hơn
      child: Image.asset(
        imagePath, 
        fit: BoxFit.cover, // Ảnh phủ đầy không gian còn lại (sau khi padding)
      ),
    ),
  );
}