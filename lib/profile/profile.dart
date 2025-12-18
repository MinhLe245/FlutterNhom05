// lib/profile.dart
import 'package:flutter/material.dart';
import './../services/profile_api.dart';
import 'login.dart';
import 'package:shared_preferences/shared_preferences.dart';

// --- WIDGET HEADER TỐI GIẢN ---
class _ProfileHeader extends StatelessWidget {
  final User user;
  const _ProfileHeader({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: const Color.fromARGB(255, 255, 255, 255), // Nền trắng
      child: Center(
        child: Column(
          children: [
            CircleAvatar(
              radius: 55,
              backgroundImage: NetworkImage(user.image),
              backgroundColor: Colors.grey.shade200,
            ),
            const SizedBox(height: 12),
            Text(
              '${user.firstName} ${user.lastName}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            Text(
              user.email,
              style: TextStyle(fontSize: 14, color: Colors.blueGrey.shade400),
            ),
          ],
        ),
      ),
    );
  }
}
// ===================================


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required String title});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with SingleTickerProviderStateMixin {
  final ProfileApi _profileApi = ProfileApi();
  late Future<User?> _userProfileFuture;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _userProfileFuture = _profileApi.fetchUserProfile();
    _tabController = TabController(length: 3, vsync: this); // 3 tab
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('authToken');
    await prefs.remove('userProfile'); 
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false, 
      );
    }
  }
  
  Future<void> _handleRefresh() async {
    setState(() {
      _userProfileFuture = _profileApi.fetchUserProfile();
    });
    await Future.delayed(const Duration(milliseconds: 500)); 
  }


  // --- Widget chi tiết (ListTile) ---
  Widget _buildDetailTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(label),
      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87)),
    );
  }

  // --- NỘI DUNG TAB 1: CƠ BẢN ---
  Widget _buildBasicInfo(User user) {
    return ListView(
      children: [
        _buildDetailTile(Icons.person, 'Tên đăng nhập', user.username),
        _buildDetailTile(Icons.email, 'Email', user.email),
        _buildDetailTile(Icons.phone, 'Điện thoại', user.phone),
        _buildDetailTile(Icons.cake, 'Tuổi', '${user.age} tuổi'),
        _buildDetailTile(Icons.person_pin, 'Giới tính', user.gender),
        const Divider(),
        _buildDetailTile(Icons.bloodtype, 'Nhóm máu', user.bloodGroup),
        _buildDetailTile(Icons.school, 'Trường ĐH', user.university),
      ],
    );
  }

  // --- NỘI DUNG TAB 2: ĐỊA CHỈ ---
  Widget _buildAddressInfo(User user) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Địa chỉ Cá nhân', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        _buildDetailTile(Icons.location_on, 'Địa chỉ', user.address.address),
        _buildDetailTile(Icons.location_city, 'Thành phố/Bang', '${user.address.city}, ${user.address.state}'),
        _buildDetailTile(Icons.public, 'Quốc gia', user.address.country),
      ],
    );
  }

  // --- NỘI DUNG TAB 3: CÔNG TY ---
  Widget _buildCompanyInfo(User user) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Thông tin Công ty', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        _buildDetailTile(Icons.business, 'Tên công ty', user.company.name),
        _buildDetailTile(Icons.work, 'Chức danh', user.company.title),
        _buildDetailTile(Icons.apartment, 'Phòng ban', user.company.department),
        const Divider(),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('Địa chỉ Công ty:', style: TextStyle(fontSize: 14, color: Colors.blueGrey)),
        ),
        _buildDetailTile(Icons.pin_drop, 'Địa chỉ', user.company.address.address),
        _buildDetailTile(Icons.location_city, 'Thành phố/Bang', '${user.company.address.city}, ${user.company.address.state}'),
      ],
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ sơ cá nhân', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal, // Đổi màu AppBar
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Đăng xuất',
            onPressed: _logout,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator( 
        onRefresh: _handleRefresh,
        color: Colors.teal,
        child: FutureBuilder<User?>(
          future: _userProfileFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: Colors.teal));
            } else if (snapshot.data == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Không thể tải thông tin hồ sơ. Vui lòng đăng nhập lại.'),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _logout,
                      child: const Text('Trở về Đăng nhập'),
                    ),
                  ],
                ),
              );
            } else {
              final user = snapshot.data!;
              return Column(
                children: [
                  _ProfileHeader(user: user), // Header mới nằm trên cùng
                  
                  // TabBar cho các phần thông tin chi tiết
                  TabBar(
                    controller: _tabController,
                    labelColor: Colors.teal,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.teal,
                    tabs: const [
                      Tab(text: 'Cơ bản', icon: Icon(Icons.info_outline)),
                      Tab(text: 'Địa chỉ', icon: Icon(Icons.location_city)),
                      Tab(text: 'Công ty', icon: Icon(Icons.work_outline)),
                    ],
                  ),
                  
                  // Nội dung các Tab
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildBasicInfo(user),
                        _buildAddressInfo(user),
                        _buildCompanyInfo(user),
                      ],
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}