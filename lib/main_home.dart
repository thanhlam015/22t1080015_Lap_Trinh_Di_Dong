import 'package:flutter/material.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {'title': 'Bài 1: Bài đầu tiên', 'route': '/bai1', 'icon': Icons.home},
    {
      'title': 'Bài 2: Trang phong cảnh',
      'route': '/bai2',
      'icon': Icons.landscape,
    },
    {'title': 'Bài 3: GridView Ảnh', 'route': '/bai3', 'icon': Icons.grid_on},
    {
      'title': 'Bài 4: Giao diện lớp học',
      'route': '/bai4',
      'icon': Icons.people,
    },
    {
      'title': 'Bài 5: Màu ngẫu nhiên',
      'route': '/bai6',
      'icon': Icons.color_lens,
    },
    {'title': 'Bài 6: Đếm số', 'route': '/bai5', 'icon': Icons.numbers},
    {'title': 'Bài 7: Đếm thời gian', 'route': '/bai7', 'icon': Icons.timer},
    {'title': 'Bài 8: Tính BMI', 'route': '/bai8', 'icon': Icons.calculate},
    {'title': 'Bài 9: Form đăng nhập', 'route': '/login', 'icon': Icons.login},
    {
      'title': 'Bài 10: Form đăng ký',
      'route': '/bai10',
      'icon': Icons.app_registration,
    },
    {
      'title': 'Bài 11: Form feedback/báo cáo',
      'route': '/bai11',
      'icon': Icons.feedback,
    },
    {
      'title': 'Bài 12: Danh sách sản phẩm',
      'route': '/bai12',
      'icon': Icons.list,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh Sách Bài Tập Flutter'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      drawer: _buildAppDrawer(context),

      body: _buildMenuBody(context),
    );
  }

  Widget _buildMenuBody(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10.0),

      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
        childAspectRatio: 1.0,
      ),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final item = menuItems[index];

        return InkWell(
          onTap: () {
            Navigator.pushNamed(context, item['route']);
          },
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item['icon'], size: 48, color: Colors.blue[600]),
                  const SizedBox(height: 10),
                  Text(
                    item['title'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            accountName: const Text(
              'Trương Văn thanh Lâm',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            accountEmail: const Text('22T1080015@husc.edu.vn'),
            currentAccountPicture: Icon(
              Icons.menu_book,
              color: Colors.white,
              size: 50.0,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text(
              'DANH SÁCH BÀI TẬP',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            leading: Icon(Icons.list_alt, color: Colors.blue[800]),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const Divider(height: 1),

          ...menuItems.map((item) {
            return ListTile(
              leading: Icon(item['icon']),
              title: Text(item['title']),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, item['route']);
              },
            );
          }),
        ],
      ),
    );
  }
}
