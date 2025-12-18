import 'package:flutter/material.dart';

class MyMyPlace extends StatelessWidget {
  const MyMyPlace({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return SingleChildScrollView(
      child: Column(children: [block1(), block2(), block3(), block4()]),
    );
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1559586616-361e18714958?q=80&w=1548&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(
      src,
      fit: BoxFit.cover,
      height: 250,
      width: double.infinity,
    );
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hoang mạc Sahara",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Phía Bắc Châu Phi",
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: Colors.red, size: 30),
                  SizedBox(width: 5),
                  Text(
                    "41",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Icon(Icons.phone, color: Colors.blue, size: 28),
              SizedBox(height: 8),
              Text("Call", style: TextStyle(color: Colors.blue)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.directions, color: Colors.blue, size: 28),
              SizedBox(height: 8),
              Text("Route", style: TextStyle(color: Colors.blue)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: Colors.blue, size: 28),
              SizedBox(height: 8),
              Text("Share", style: TextStyle(color: Colors.blue)),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var text =
        "Sa mạc Sahara nằm ở Bắc Phi, là sa mạc nóng lớn nhất thế giới với diện tích khoảng 9,2 triệu km². Khí hậu rất khô, ngày nóng trên 50°C, đêm lạnh, và lượng mưa rất ít. Nơi đây có cồn cát, cao nguyên, và oases, với các loài sinh vật thích nghi như lạc đà, thằn lằn, và cây chịu hạn. Người dân Berber và Tuareg sống chủ yếu ở các oases, dựa vào chăn nuôi lạc đà.";
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
