import 'package:flutter/material.dart';
import 'package:flutter_nhom5/api.dart';
import 'package:flutter_nhom5/model/product.dart'; // Đảm bảo model Product có các trường: title, description, price, rating, ratingCount, image, category

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  TextEditingController searchController = TextEditingController();

  List<Product> products = [];
  List<Product> filteredProducts = [];

  String selectedSort = "Mặc định";
  String selectedCategory = "Tất cả"; // State cho Category đang được chọn

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  void loadProducts() async {
    // Giả định API trả về Product model
    List<Product> data = await test_api.getAllProducts(); 
    setState(() {
      products = data;
      filteredProducts = data;
      filterProducts(""); // Áp dụng bộ lọc ban đầu
    });
  }

  // Cập nhật hàm lọc để kết hợp Search và Category
  void filterProducts(String text) {
    setState(() {
      // 1. Lọc theo Search
      List<Product> searchResults = products
          .where((p) =>
              p.title.toLowerCase().contains(text.toLowerCase()) ||
              p.description.toLowerCase().contains(text.toLowerCase()))
          .toList();

      // 2. Lọc theo Category
      if (selectedCategory != "Tất cả") {
        searchResults = searchResults
            .where((p) => p.category.toLowerCase() == selectedCategory.toLowerCase())
            .toList();
      }

      filteredProducts = searchResults;
      
      // Sau khi lọc, áp dụng lại sắp xếp để duy trì thứ tự
      applySort(selectedSort, shouldUpdateState: false); 
    });
  }

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      filterProducts(searchController.text); 
    });
  }

  // Sắp xếp
  void applySort(String type, {bool shouldUpdateState = true}) {
    if (type == "Giá tăng dần") {
      filteredProducts.sort((a, b) => (a.price as num).compareTo(b.price));
    } else if (type == "Giá giảm dần") {
      filteredProducts.sort((a, b) => (b.price as num).compareTo(a.price));
    } else if (type == "Bán chạy") {
      // Sắp xếp theo ratingCount (số lượng bán)
      filteredProducts.sort((a, b) => b.ratingCount.compareTo(a.ratingCount)); 
    } 
    // Mặc định: Giữ nguyên thứ tự sau khi lọc

    if (shouldUpdateState) {
      setState(() {
        selectedSort = type;
      });
    } else {
      selectedSort = type;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // HEADER GIỐNG SHOPEE
      appBar: AppBar(
        automaticallyImplyLeading: false, 
        toolbarHeight: 70, 
        elevation: 0,
        backgroundColor: Colors.deepOrange, // Màu cam đặc trưng
        title: _buildSearchField(), // Search field trong title
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 26),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 24),
            onPressed: () {},
          ),
          const SizedBox(width: 5),
        ],
      ),

      body: Column(
        children: [
          // 🔘 CATEGORY ROW (ĐÃ FIX LỖI OVERFLOWED)
          _buildCategories(),

          const SizedBox(height: 10),

          // SORT DROPDOWN VÀ FILTER
          _buildSortAndFilterRow(),

          const SizedBox(height: 8),

          // PRODUCT LIST
          Expanded(
            child: filteredProducts.isEmpty && searchController.text.isNotEmpty
                ? const Center(child: Text("Không tìm thấy sản phẩm nào."))
                : products.isEmpty
                    ? const Center(child: CircularProgressIndicator(color: Colors.deepOrange))
                    : _buildProductGrid(),
          ),
        ],
      ),
    );
  }

  // Search field (Đã tối ưu cho AppBar)
  Widget _buildSearchField() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextField(
        controller: searchController,
        onChanged: filterProducts,
        decoration: InputDecoration(
          hintText: "Tìm kiếm ...",
          hintStyle: TextStyle(fontSize: 14, color: Colors.grey[500]),
          prefixIcon: const Icon(Icons.search, color: Colors.deepOrange),
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // Category row (Đã Fix Lỗi Tràn)
  Widget _buildCategories() {
    // Danh sách categories giả lập e-commerce
    final categoryData = [
      {'icon': Icons.apps, 'label': "Tất cả", 'key': "Tất cả"},
      {'icon': Icons.devices_other, 'label': "Điện tử", 'key': "Electronics"},
      {'icon': Icons.checkroom, 'label': "Thời trang", 'key': "Fashion"},
      {'icon': Icons.kitchen, 'label': "Gia dụng", 'key': "HomeAppliances"},
      {'icon': Icons.sports_baseball, 'label': "Thể thao", 'key': "Sports"},
      {'icon': Icons.health_and_safety, 'label': "Sức khỏe", 'key': "Health"},
    ];

    return Container(
      color: Colors.white,
      height: 80, // GIẢM CHIỀU CAO ĐỂ FIX OVERFLOW
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
        children: categoryData.map((data) => 
          _categoryItem(
            data['icon'] as IconData, 
            data['label'] as String, 
            data['key'] as String
          )).toList(),
      ),
    );
  }

  Widget _categoryItem(IconData icon, String label, String categoryKey) {
    final bool isSelected = selectedCategory == categoryKey;

    return GestureDetector(
      onTap: () => selectCategory(categoryKey),
      child: Container(
        width: 70, 
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            CircleAvatar(
              radius: 22, // GIẢM KÍCH THƯỚC AVATAR
              backgroundColor: isSelected ? Colors.deepOrange.withOpacity(0.1) : Colors.grey[200], 
              child: Icon(icon, color: isSelected ? Colors.deepOrange : Colors.grey[700], size: 24),
            ),
            const SizedBox(height: 4),
            Text(label, 
              textAlign: TextAlign.center,
              maxLines: 1, // FIX OVERFLOW TEXT
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10, // GIẢM FONT SIZE
                color: isSelected ? Colors.deepOrange : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
              )
            ),
          ],
        ),
      ),
    );
  }

  // Row Sort và Filter
  Widget _buildSortAndFilterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          // Sort Dropdown
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey.shade300)
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedSort,
                  items: [
                    "Mặc định",
                    "Giá tăng dần",
                    "Giá giảm dần",
                    "Bán chạy",
                  ].map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 14)))).toList(),
                  onChanged: (value) => applySort(value!),
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.deepOrange),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Filter Button
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.grey.shade300)
            ),
            child: TextButton.icon(
              onPressed: () {
                // Mở màn hình Filter
              },
              icon: const Icon(Icons.filter_list, size: 18, color: Colors.black87),
              label: const Text("Lọc", style: TextStyle(color: Colors.black87, fontSize: 14)),
            ),
          )
        ],
      ),
    );
  }

  // Product Grid Card Mới
  Widget _buildProductGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredProducts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65, 
      ),
      itemBuilder: (context, index) {
        return _productCard(filteredProducts[index]);
      },
    );
  }

  // Product Card (Đã FIX lỗi thiếu Rating)
  Widget _productCard(Product p) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: const [ // Dùng const cho BoxShadow nếu không thay đổi
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            spreadRadius: 0.5,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ảnh sản phẩm
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
            child: Image.network(
              p.image,
              height: 250, 
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tên sản phẩm
                Text(
                  p.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13.5),
                ),
                const SizedBox(height: 5),

                // Giá và Số lượng đã bán
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${p.price}₫",
                      style: const TextStyle(
                          color: Colors.deepOrange, 
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Đã bán ${p.ratingCount}k", 
                      style: TextStyle(color: Colors.grey[600], fontSize: 11),
                    )
                  ],
                ),
                const SizedBox(height: 5),

                // RATING và ĐỊA ĐIỂM (FIXED)
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 3),
                    Text(
                      "${p.rating}",
                      style: const TextStyle(color: Colors.black87, fontSize: 12),
                    ),
                    const SizedBox(width: 8),

                    const Icon(Icons.location_on_outlined, size: 12, color: Colors.grey),
                    const SizedBox(width: 3),
                    Text(
                      p.category, // Giả định category là nơi bán
                      style: TextStyle(color: Colors.grey[600], fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}