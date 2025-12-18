import 'package:flutter/material.dart';
import 'package:flutter_nhom5/change_color_app.dart';
import 'package:flutter_nhom5/countdown_timer_app.dart';
import 'package:flutter_nhom5/counter_app.dart';
import 'package:flutter_nhom5/house.dart';
import 'package:flutter_nhom5/list.dart';
import 'package:flutter_nhom5/myhome.dart';
import 'package:flutter_nhom5/myplace.dart';
import 'package:flutter_nhom5/picturepage.dart';
import 'package:flutter_nhom5/profile/login.dart';
import 'package:flutter_nhom5/profile/profile.dart';
import 'package:flutter_nhom5/screens/home_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _homeScaffoldKey = GlobalKey<ScaffoldState>();

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.logout, color: Color(0xFF3949AB)),
              SizedBox(width: 10),
              Text('Xác nhận'),
            ],
          ),
          content: const Text('Bạn có chắc chắn muốn thoát khỏi hệ thống không?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('HỦY', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3949AB),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text('ĐĂNG XUẤT', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Widget _lessonItem(BuildContext context, String title, Widget targetPage) {
    return ListTile(
      leading: const Icon(Icons.menu_book, color: Color(0xFF3F51B5), size: 20),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 12),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LessonWrapper(title: title, content: targetPage),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _homeScaffoldKey,
      backgroundColor: const Color(0xFFF0F2F5),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.menu, size: 28),
          onPressed: () => _homeScaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.power_settings_new, size: 28),
            onPressed: () => _confirmLogout(context),
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF3F51B5), Color(0xFF1A237E)]),
              ),
              child: Row(
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 35, color: Color(0xFF3F51B5)),
                  ),
                  SizedBox(width: 15),
                  Text('LÊ SỸ MINH', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("DANH SÁCH BÀI HỌC", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _lessonItem(context, 'Bài 1: Trang Ảnh', const Picturepage(title: '',)),
                  _lessonItem(context, 'Bài 2: Trang Địa Điểm', const MyMyPlace(title: '',)),
                  _lessonItem(context, 'Bài 3: Trang Chủ', const MyHome(title: '',)),
                  _lessonItem(context, 'Bài 4: Trang Danh Sách', const MyList(title: '',)),
                  _lessonItem(context, 'Bài 5: Trang Địa Danh', const MyHouse(title: '',)),
                  _lessonItem(context, 'Bài 6: Trang Đếm Số', const CounterApp(title: '',)),
                  _lessonItem(context, 'Bài 7: Trang Đếm Thời Gian', const CountdownTimerApp(title: '',)),
                  _lessonItem(context, 'Bài 8: Trang Đổi Màu', const ChangeColorApp(title: '',)),
                  _lessonItem(context, 'Bài 9: Báo và Chi Tiết', const HomeScreen(title: '',)),
                  _lessonItem(context, 'Bài 10: Trang Profile', const ProfilePage(title: '',)),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF3F51B5), Color(0xFF1A237E)]),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
            ),
            child: const Center(
              child: Text('LÊ SỸ MINH\n22T1080018', 
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // --- KHÔI PHỤC BANNER LẬP TRÌNH THIẾT BỊ DI ĐỘNG ---
                  Container(
                    width: double.infinity,
                    height: 60,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3F51B5), Color(0xFF1A237E)],
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF1A237E).withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.book, color: Colors.white, size: 20),
                        SizedBox(width: 12),
                        Text(
                          'LẬP TRÌNH THIẾT KẾ ỨNG DỤNG DI ĐỘNG',
                          style: TextStyle(
                            color: Colors.white, 
                            fontWeight: FontWeight.w600, 
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.3,
                    children: [
                      _infoCard('Ngày sinh', '21-05-2004', Icons.cake, Colors.indigo),
                      _infoCard('Quê quán', 'Hà Tĩnh', Icons.location_on, Colors.teal),
                      _infoCard('Học tập', 'ĐH Khoa học Huế', Icons.school, Colors.blueGrey),
                      _infoCard('Ngành', 'Kỹ thuật phần mềm', Icons.code, Colors.blueAccent),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          Text(value, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}

class LessonWrapper extends StatelessWidget {
  final String title;
  final Widget content;

  const LessonWrapper({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _lessonScaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: _lessonScaffoldKey,
      appBar: AppBar(
        backgroundColor: const Color(0xFF3F51B5),
        centerTitle: true,
        elevation: 0,
        title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _lessonScaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 5),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF3F51B5), Color(0xFF1A237E)])),
              child: Center(child: Text("DANH SÁCH BÀI HỌC", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerLink(context, 'Bài 1: Trang Ảnh', const Picturepage(title: '',)),
                  _drawerLink(context, 'Bài 2: Trang Địa Điểm', const MyMyPlace(title: '',)),
                  _drawerLink(context, 'Bài 3: Trang Chủ', const MyHome(title: '',)),
                  _drawerLink(context, 'Bài 4: Trang Danh Sách', const MyList(title: '',)),
                  _drawerLink(context, 'Bài 5: Trang Địa Danh', const MyHouse(title: '',)),
                  _drawerLink(context, 'Bài 6: Trang Đếm Số', const CounterApp(title: '',)),
                  _drawerLink(context, 'Bài 7: Trang Đếm Thời Gian', const CountdownTimerApp(title: '',)),
                  _drawerLink(context, 'Bài 8: Trang Đổi Màu', const ChangeColorApp(title: '',)),
                  _drawerLink(context, 'Bài 9: Báo và Chi Tiết', const HomeScreen(title: '',)),
                  _drawerLink(context, 'Bài 10: Trang Profile', const ProfilePage(title: '',)),
                ],
              ),
            ),
          ],
        ),
      ),
      body: content, 
    );
  }

  Widget _drawerLink(BuildContext context, String title, Widget target) {
    return ListTile(
      leading: const Icon(Icons.menu_book, color: Color(0xFF3F51B5)),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LessonWrapper(title: title, content: target)),
        );
      },
    );
  }
}