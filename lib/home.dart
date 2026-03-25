import 'package:flutter/material.dart';

class Student {
  String name;
  int age;

  Student({required this.name, required this.age});
}

// ==========================================
// 1. CLASS VỎ (StatefulWidget)
// ==========================================
class Home extends StatefulWidget {
  const Home({super.key}); // Đưa constructor lên đầu cho gọn gàng

  @override
  State<Home> createState() => _HomeState();
}

// ==========================================
// 2. CLASS LÕI (State) - Nơi chứa Dữ liệu và Hàm build
// ==========================================
class _HomeState extends State<Home> {
  // Đưa danh sách students vào đây, bỏ chữ "final" đi
  List<Student> students = [
    Student(name: "John", age: 20),
    Student(name: "Alice", age: 22),
    Student(name: "Bsaob", age: 19),
    Student(name: "Bsaob", age: 19),
    Student(name: "Bsaob", age: 19),
    Student(name: "Bsaob", age: 19),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 200,
          width: double
              .infinity, // Thêm dòng này để Container chiếm toàn bộ chiều rộng
          color: const Color(0xFFE0E034),
          alignment: Alignment.center,
          // padding: const EdgeInsets.fromLTRB(3, 4, 5, 6),
          child: Stack(
            children: [
              Container(
                color: Colors.redAccent,
                width: 200,
                alignment: Alignment.bottomLeft,
                child: ListView(
                  children: students.map((s) {
                    return Container(
                      padding: const EdgeInsets.all(16.0),
                      alignment: Alignment.topCenter,
                      child: Text("Name: ${s.name}, Age: ${s.age}"),
                    );
                  }).toList(),
                ),
              ),

              // Đã thêm tọa độ (bottom, right) cho Positioned
              // Nếu không có tọa độ, nó sẽ dính chặt vào góc trên bên trái
              Positioned(
                bottom: 0,
                right: 0,
                child: ElevatedButton(
                  onPressed: () {
                    print("Hello");
                    // 💡 GỢI Ý: Đây là cách bạn làm nút Thêm mới hoạt động thực sự:
                    /*
                    setState(() {
                      students.add(Student(name: "Học sinh mới", age: 18));
                    });
                    */
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize
                        .min, // ⚠️ Quan trọng: Giúp nút bấm không bị kéo dài vô tận
                    children: const [
                      Icon(Icons.add),
                      SizedBox(width: 8),
                      Text("Thêm mới"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
