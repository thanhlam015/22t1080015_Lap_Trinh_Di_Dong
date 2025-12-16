import 'package:flutter/material.dart';
import 'package:flutter_nhom_4/api.dart';
import 'package:flutter_nhom_4/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  final test_api = Api();

  @override
  void initState() {
    super.initState();
  }

  // Hàm điều hướng sử dụng Named Route
  void _navigateToProductDetail(Product product) {
    Navigator.pushNamed(
      context,
      '/productDetail', // Tên Route đã khai báo trong MaterialApp
      arguments: product, // Dữ liệu Product được truyền
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: FutureBuilder<List<Product>>(
        future: test_api.getAllProduct(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snap.hasError) {
            return Center(
              child: Text(
                'Lỗi tải dữ liệu: ${snap.error.toString()}',
                textAlign: TextAlign.center,
              ),
            );
          } else if (snap.hasData && snap.data != null) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildSearchBar(),
                buildHeaderRow(),
                Expanded(child: myGridView(snap.data!)),
              ],
            );
          } else {
            return const Center(child: Text('Không tìm thấy sản phẩm nào.'));
          }
        },
      ),
    );
  }

  Widget buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Tìm Kiếm',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
        onChanged: (value) {},
      ),
    );
  }

  Widget buildHeaderRow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Text(
        'Sản Phẩm Của Cửa Hàng Chúng Tôi',
        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget myGridView(List<Product> ls) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: ls.length,
        itemBuilder: (context, index) {
          return myItem(ls[index]);
        },
      ),
    );
  }

  Widget myItem(Product p) {
    double ratingRate = p.rating != null ? p.rating!.rate : 0.0;
    int ratingCount = p.rating != null ? p.rating!.count : 0;

    return Card(
      elevation: 2.0,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: Image.network(
                p.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 50,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13.0),
                ),
                const SizedBox(height: 4),

                Text(
                  '\$${p.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),

                // InkWell bọc khu vực rating và icon '>' để có thể nhấn và điều hướng
                InkWell(
                  onTap: () {
                    _navigateToProductDetail(
                      p,
                    ); // Gọi hàm điều hướng Named Route
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Phần hiển thị Đánh giá (dù không dùng ở detail, vẫn hiển thị ở list)
                        Row(
                          children: [
                            if (ratingRate > 0)
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 14,
                              ),
                            const SizedBox(width: 4),
                            Text(
                              '${ratingRate.toStringAsFixed(1)} ($ratingCount đánh giá)',
                              style: const TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        // Icon '>'
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
