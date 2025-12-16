import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Place')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [block1(), block2(), block3(), block4()],
      ),
    );
  }

  Widget block1() {
    var src =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQltVoDwaMuRluUFkO6sGOe8iLV9kx6IbKvMw&s";
    return Image.network(src);
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Text("Một cái gì đó", style: TextStyle(fontSize: 20)),
              Text("Thêm một cái gì đó", style: TextStyle(color: Colors.grey)),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Icon(Icons.phone, color: Colors.blue),
              Text("CALL", style: TextStyle(color: Colors.blue)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.near_me, color: Colors.blue),
              Text("ROUTE", style: TextStyle(color: Colors.blue)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: Colors.blue),
              Text("SHARE", style: TextStyle(color: Colors.blue)),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    return Container(
      padding: EdgeInsets.only(left: 90, right: 90),
      child: Text(
        "Buổi sáng trên phố nhỏ thật yên bình. Ánh nắng dịu dàng len lỏi qua những tán cây xanh, phản chiếu xuống mặt đường còn vương hơi sương. Tiếng chim hót ríu rít tạo nên âm thanh trong trẻo, như một bản nhạc mở đầu ngày mới. Người dân bắt đầu ra chợ, những gánh hàng rong tấp nập với mùi hương quen thuộc của bánh mì, xôi nóng, cà phê thơm lừng. Trẻ nhỏ ríu rít đến trường, áo trắng đồng phục tinh khôi. Mọi thứ gợi cảm giác giản dị nhưng đầy sức sống, khiến ta thêm yêu từng khoảnh khắc đời thường.",
      ),
    );
  }
}
