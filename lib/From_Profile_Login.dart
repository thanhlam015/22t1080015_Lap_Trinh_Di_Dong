import 'package:flutter/material.dart';
import 'package:flutter_nhom_4/user_Profile.dart';

class FromProfileLogin extends StatefulWidget {
  const FromProfileLogin({super.key});

  @override
  State<FromProfileLogin> createState() => _FromProfileLoginState();
}

class _FromProfileLoginState extends State<FromProfileLogin> {
  LoginResponse? loginData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is LoginResponse) {
      setState(() {
        loginData = args;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Kiểm tra dữ liệu
    if (loginData == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Hồ sơ")),
        body: const Center(child: Text("Vui lòng đăng nhập để xem thông tin.")),
      );
    }

    // Chỉ lấy Profile, KHÔNG lấy Token để hiển thị
    final Profile user = loginData!.profile;

    return Scaffold(
      backgroundColor: Colors.grey[50], // Màu nền nhẹ nhàng
      extendBodyBehindAppBar: true, // Để nền tràn lên cả AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- PHẦN HEADER (Ảnh + Tên) ---
            _buildModernHeader(user),

            const SizedBox(height: 20),

            // --- PHẦN THÔNG TIN CHI TIẾT ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Thông tin cá nhân",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Card chứa thông tin
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildProfileItem(
                          Icons.person,
                          "Họ và tên",
                          "${user.firstName} ${user.lastName}",
                        ),
                        _buildDivider(),
                        _buildProfileItem(
                          Icons.badge,
                          "Mã nhân viên (ID)",
                          "#${user.id}",
                        ),
                        _buildDivider(),
                        _buildProfileItem(
                          Icons.alternate_email,
                          "Username",
                          user.username,
                        ),
                        _buildDivider(),
                        // Nếu model của bạn có email thì bỏ comment dòng dưới
                        // _buildProfileItem(Icons.email, "Email", user.email),
                        // _buildDivider(),
                        _buildProfileItem(
                          Icons.transgender,
                          "Giới tính",
                          user.gender.toUpperCase(),
                        ),
                        _buildDivider(),
                        _buildProfileItem(
                          Icons.cake,
                          "Tuổi",
                          "${user.age} tuổi",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // --- NÚT ĐĂNG XUẤT ---
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        // Xử lý đăng xuất: Xóa token (nếu đã lưu) và quay lại
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[50], // Nền đỏ nhạt
                        foregroundColor: Colors.red, // Chữ đỏ đậm
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout),
                          SizedBox(width: 10),
                          Text(
                            "Đăng xuất",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Header thiết kế cong
  Widget _buildModernHeader(Profile user) {
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        // 1. Nền màu xanh
        Container(
          height: 280,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
        ),

        // 2. Avatar và Tên (Đè lên nền xanh)
        Positioned(
          bottom: 40,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Colors.black.withOpacity(0.2),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  backgroundImage: user.image.isNotEmpty
                      ? NetworkImage(user.image)
                      : null,
                  child: user.image.isEmpty
                      ? const Icon(Icons.person, size: 60, color: Colors.grey)
                      : null,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "${user.firstName} ${user.lastName}",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                "@${user.username}",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Widget hiển thị từng dòng thông tin
  Widget _buildProfileItem(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blue, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      indent: 70,
      endIndent: 20,
      color: Colors.black12,
    );
  }
}
