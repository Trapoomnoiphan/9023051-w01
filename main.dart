import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Developer Profile',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueGrey,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'ข้อมูลผู้จัดทำ',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[800],
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                // ส่วนของรูปโปรไฟล์ (CircleAvatar)
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 75,
                      // แนะนำให้ใส่รูปตัวเองในโฟลเดอร์ assets ตาม pubspec.yaml
                      // หรือหากต้องการทดสอบด่วน สามารถเปลี่ยนเป็น NetworkImage ได้ครับ
                      backgroundImage: AssetImage('assets/cat2.png'),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // ชื่อ-นามสกุล ผู้จัดทำ
                const Text(
                  'นายตราภูมิ น้อยพันธ์',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                
                // รหัสนักศึกษา / ตำแหน่ง
                Text(
                  'รหัสนักศึกษา: 6714421001',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.blueGrey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.0),
                  child: Divider(thickness: 1.2),
                ),
                
                // ข้อมูลรายละเอียดเพิ่มเติมในรูปแบบการ์ด
                _buildInfoCard(
                  icon: Icons.school,
                  title: 'สาขาวิชา',
                  subtitle: 'เทคโนโลยีสารสนเทศ (Information Technology)',
                ),
                const SizedBox(height: 12),
                _buildInfoCard(
                  icon: Icons.email,
                  title: 'อีเมลติดต่อ',
                  subtitle: '6714421001@rbru.ac.th',
                ),
                const SizedBox(height: 12),
                _buildInfoCard(
                  icon: Icons.code,
                  title: 'บทบาทหน้าที่',
                  subtitle: 'UI Designer',
                ),
                
                const SizedBox(height: 30),
                
                // ปุ่มสำหรับ Action เพิ่มเติม (เช่น ลิงก์ไป GitHub หรือ Portfolio)
                ElevatedButton.icon(
                  onPressed: () {
                    // ใส่ Action การเชื่อมต่อที่นี่ในอนาคต
                  },
                  icon: const Icon(Icons.link, color: Colors.white),
                  label: const Text(
                    'ดูผลงานเพิ่มเติม (Portfolio)',
                    style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey[800],
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสั้นๆ ในการสร้างการ์ดข้อมูล เพื่อลดความซ้ำซ้อนของโค้ด
  Widget _buildInfoCard({required IconData icon, required String title, required String subtitle}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blueGrey[50],
          child: Icon(icon, color: Colors.blueGrey[800]),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black54),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}