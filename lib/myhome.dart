import 'package:flutter/material.dart';

class MyHome extends StatelessWidget {
  const MyHome({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'XIN CHÀO MỌI NGƯỜI',
          style: TextStyle(color: Colors.red, fontSize: 40),
        ),
        Icon(
          Icons.heart_broken,color:Colors.red , size: 150,

        ),
        Text("Chúng tôi là lớp LTDD - Nhóm 05 ",style: TextStyle(color:Colors.blue, fontSize: 30)),
      ],
    );
  }
}
