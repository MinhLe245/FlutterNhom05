import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Cần cho SystemUiOverlayStyle (chỉnh màu status bar)

//=========================================================
// 1. DATA MODEL (ĐÃ THÊM DỮ LIỆU)
//=========================================================
class Hotel {
  final String imageUrl;
  final String tag;
  final String name;
  final double rating;
  final String ratingText;
  final int reviewCount;
  final String location;
  final String roomInfo;
  final String price;
  final String priceDetails;
  final List<String> specialNotes;

  Hotel({
    required this.imageUrl,
    this.tag = '',
    required this.name,
    required this.rating,
    required this.ratingText,
    required this.reviewCount,
    required this.location,
    required this.roomInfo,
    required this.price,
    this.priceDetails = 'Đã bao gồm thuế và phí',
    this.specialNotes = const [],
  });
}

// *** TẠO DATA CHO TỪNG KHÁCH SẠN (ẢNH MỚI) ***
final hotel3 = Hotel(
  imageUrl: 'https://picsum.photos/id/1011/400/300', // Ảnh mới
  tag: 'Bao bữa sáng',
  name: 'aNhill Boutique',
  rating: 9.5,
  ratingText: 'Xuất sắc',
  reviewCount: 95,
  location: 'Huế • Cách bạn 0,6km',
  roomInfo: '1 suite riêng tư: 1 giường',
  price: 'US\$109',
);

final hotel4 = Hotel(
  imageUrl: 'https://picsum.photos/id/1012/400/300', // Ảnh mới
  tag: 'Bao bữa sáng',
  name: 'An Nam Hue Boutique',
  rating: 9.2,
  ratingText: 'Tuyệt hảo',
  reviewCount: 34,
  location: 'Cư Chinh • Cách bạn 0,9km',
  roomInfo: '1 phòng khách sạn: 1 giường',
  price: 'US\$20',
);

final hotel5 = Hotel(
  imageUrl: 'https://picsum.photos/id/1015/400/300', // Ảnh mới
  name: 'Huế Jade Hill Villa',
  rating: 8.0,
  ratingText: 'Rất tốt',
  reviewCount: 1,
  location: 'Cư Chinh • Cách bạn 1,3km',
  roomInfo:
      '1 biệt thự nguyên căn • 1.000 m²:\n4 giường • 3 phòng ngủ • 1 phòng khách • 3 phòng tắm',
  price: 'US\$285',
  specialNotes: [
    'Chỉ còn 1 căn với giá này trên Booking.com',
    'Không cần thanh toán trước',
  ],
);

final hotel6 = Hotel(
  imageUrl: 'https://picsum.photos/id/1016/400/300', // Ảnh mới
  tag: 'Bao bữa sáng',
  name: 'Êm Villa',
  rating: 0.0, // Không có rating
  ratingText: 'Được quản lý bởi một host cá nhân',
  reviewCount: 0,
  location: 'Cư Chinh • Cách bạn 1,1km',
  roomInfo: '1 biệt thự: 3 giường',
  price: 'US\$64',
);


//=========================================================
// 2. WIDGET MyHouse (ĐÃ SỬA LỖI CẤU TRÚC STACK)
//=========================================================

// Chiều cao của các thành phần
const double _kBlueHeaderHeight = 65.0; // Chiều cao thanh xanh
const double _kSearchBarHeight = 56.0; // Chiều cao thanh tìm kiếm
const double _kFilterBarHeight = 70.0;
const double _kCountBarHeight = 45.0; // Chiều cao thanh "757 chỗ nghỉ" (type2)

class MyHouse extends StatelessWidget {
  const MyHouse({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    // Lấy chiều cao của status bar (nơi hiển thị pin, sóng)
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    // Vị trí Top của thanh tìm kiếm
    final double searchBarTopPosition =
        (statusBarHeight + _kBlueHeaderHeight) - (_kSearchBarHeight / 2);

    // *** Tính tổng chiều cao của các thanh CỐ ĐỊNH ***
    final double totalFixedHeaderHeight = statusBarHeight +
        _kBlueHeaderHeight +
        _kFilterBarHeight +
        _kCountBarHeight;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0), // Màu nền xám nhạt
      appBar: null, // Không dùng AppBar
      body: Stack(
        children: [
          // *** SỬA LỖI LOGIC: LỚP 1 LÀ NỘI DUNG CUỘN (ListView) ***
          ListView(
            padding: EdgeInsets.only(
              top: totalFixedHeaderHeight,
              left: 12.0,
              right: 12.0,
              bottom: 12.0,
            ),
            children: [
              type3(), // Card aNhill
              type4(), // Card An Nam
              type5(), // Card Huế Jade
              type6(), // Card Êm Villa
            ],
          ),

          // LỚP 2: CÁC THANH CỐ ĐỊNH (Xanh, Lọc, Đếm)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildFixedHeaders(context), // Hàm chứa các thanh cố định
          ),

          // LỚP 3: THANH TÌM KIẾM (Nổi bên trên)
          Positioned(
            top: searchBarTopPosition,
            left: 16,
            right: 16,
            child: _buildFloatingSearchBar(), // Hàm tạo thanh tìm kiếm
          ),
        ],
      ),
    );
  }

  // Hàm này tạo ra các thanh cố định (xanh, lọc, đếm)
  Widget _buildFixedHeaders(BuildContext context) {
    return Column(
      children: [
        // Thanh màu xanh (thay thế AppBar)
        _buildBlueHeader(context),
        // Thanh phân loại (type1)
        type1(),
        // Thanh đếm chỗ nghỉ (type2)
        type2(),
        // *** SỬA LỖI: Xóa type3() khỏi đây ***
      ],
    );
  }

  // Hàm mới: Tạo thanh màu xanh
  Widget _buildBlueHeader(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    return Container(
      height: _kBlueHeaderHeight + statusBarHeight,
      padding: EdgeInsets.only(top: statusBarHeight),
      color: const Color(0xFF003399),
    );
  }

  // Hàm tạo thanh tìm kiếm (GIỮ NGUYÊN STYLE VIỀN CAM CỦA BẠN)
  Widget _buildFloatingSearchBar() {
    return Container(
      height: _kSearchBarHeight,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: Colors.white, // Nền trắng
        borderRadius: BorderRadius.circular(12.0), // Bo tròn
        border: Border.all(
          // Thêm viền
          color: Colors.orange, // màu cam
          width: 2, // độ dày viền
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.chevron_left, size: 30.0, color: Colors.black),
          const SizedBox(width: 20.0),
          Expanded(
            child: Text(
              'Xung quanh vị trí hiện tại   23 thg 10 – 24 thg 10',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15.0,
                color: Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

//=========================================================
// 3. CÁC HÀM BODY (GIỮ NGUYÊN STYLE CỦA BẠN)
//=========================================================

// type1() - Thanh "Sắp xếp", "Lọc", "Bản đồ"
Widget type1() {
  return Container(
    height: _kFilterBarHeight,
    color: Colors.white, // Giữ nguyên nền trắng
    padding: const EdgeInsets.only(top: _kSearchBarHeight / 2),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildFilterButton(
          Icons.swap_vert,
          'Sắp xếp',
          hasNotification: true,
        ),
        _buildFilterButton(
          Icons.filter_list,
          'Lọc',
        ),
        _buildFilterButton(
          Icons.map_outlined, // Icon đúng như ảnh
          'Bản đồ',
        ),
      ],
    ),
  );
}

// type2() - Dòng chữ "757 chỗ nghỉ"
Widget type2() {
  return Container(
    height: _kCountBarHeight,
    width: double.infinity,
    color: const Color(0xFFF0F0F0), // Nền xám
    alignment: Alignment.centerLeft,
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: const Text(
      '757 chỗ nghỉ',
      style: TextStyle(
        fontSize: 12, // Giữ nguyên font size 12
      ),
    ),
  );
}

// *** THÊM CÁC HÀM TYPE MỚI (THEO ẢNH "ẢNH Ở TRÊN") ***
Widget type3() {
  return HotelCard(hotel: hotel3);
}

Widget type4() {
  return HotelCard(hotel: hotel4);
}

Widget type5() {
  return HotelCard(hotel: hotel5);
}

Widget type6() {
  return HotelCard(hotel: hotel6);
}

//=========================================================
// 4. CÁC WIDGET HỖ TRỢ (GIỮ NGUYÊN + THÊM HOTELCARD)
//=========================================================

// Hàm helper cho một nút filter (dùng cho type1)
Widget _buildFilterButton(IconData icon, String label,
    {bool hasNotification = false}) {
  Widget iconWidget = hasNotification
      ? Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: Colors.black, size: 22),
            Positioned(
              right: -3,
              top: -3,
              child: Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        )
      : Icon(icon, color: Colors.black, size: 22);

  return TextButton(
    onPressed: () {},
    style: TextButton.styleFrom(
      foregroundColor: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    child: Row(
      children: [
        iconWidget,
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontWeight: FontWeight.normal)),
      ],
    ),
  );
}

// *** WIDGET MỚI CHO CARD "ẢNH TRÊN" (THEO ẢNH BẠN GỬI) ***
class HotelCard extends StatelessWidget {
  final Hotel hotel;
  const HotelCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ảnh bên trái
                  Container(
                    width: 120,
                    height: 140,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(hotel.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Thông tin bên phải
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          hotel.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (hotel.rating > 0) const SizedBox(height: 4),
                        if (hotel.rating > 0) _buildStars(),
                        const SizedBox(height: 4),
                        _buildRatingInfo(hotel),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined,
                                size: 12, color: Colors.grey[700]),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                hotel.location,
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey[700]),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hotel.roomInfo,
                          style: const TextStyle(fontSize: 12),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hotel.price,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        ...hotel.specialNotes.map(
                          (note) => Padding(
                            padding: const EdgeInsets.only(top: 2.0),
                            child: Text(
                              note,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: note.contains('Không')
                                    ? Colors.green[700]
                                    : Colors.red[700],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Icon trái tim trên cùng bên phải
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, size: 20),
                  color: Colors.white,
                  onPressed: () {},
                ),
              ),
            ),
            // Tag "Bao bữa sáng" (nếu có) nằm bên trái ảnh
            if (hotel.tag.isNotEmpty)
              Positioned(
                top: 8,
                left: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
                  ),
                  child: Text(
                    hotel.tag,
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
          ],
        ),
        // Gạch ngang dưới mỗi type
        const Divider(
          height: 1,
          color: Colors.grey,
        ),
      ],
    );
  }

  Widget _buildStars() {
    return Row(
      children: List.generate(
        5,
        (index) => const Icon(
          Icons.star,
          color: Colors.amber,
          size: 14,
        ),
      ),
    );
  }

  Widget _buildRatingInfo(Hotel hotel) {
    if (hotel.rating == 0.0) {
      return Text(
        hotel.ratingText,
        style: const TextStyle(
          fontSize: 12,
          fontStyle: FontStyle.italic,
          color: Colors.black87,
        ),
      );
    }
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFF003399),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            hotel.rating.toString().replaceAll('.', ','),
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            '${hotel.ratingText} • ${hotel.reviewCount} đánh giá',
            style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[700]),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
