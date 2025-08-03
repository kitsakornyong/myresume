import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Resume',
      debugShowCheckedModeBanner: false,
      home: MyProfilePage(),
    );
  }
}

class MyProfilePage extends StatelessWidget {
  final Color mainColor = Colors.deepPurple;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: mainColor,
        title: Text('My Resume'),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: mainColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(
                    'assets/images/resume.jpg')
                
                ),
                SizedBox(height: 12),
                Text(
                  'นายกฤษกร ดำมินเศก',
                  style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text('66310226', style: TextStyle(color: Colors.white70)),
                Text('วิทยาการคอมพิวเตอร์',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          SizedBox(height: 20),

          buildProfileSection(
            icon: 	Icons.pets,
            title: 'งานอดิเรก',
            content: ' ดูหนัง , เล่นกับแมว',
          ),
         
        

          buildProfileSection(
            icon: Icons.school,
            title: 'การศึกษา',
            content:
                'ประถม: โรงเรียนอุสาหะวิทยา\nมัธยม: โรงเรียนตาคลีประชาสรรค์',
          ),
          buildProfileSection(
          icon: Icons.home,
           title: 'ที่อยู่ / ภูมิลำเนา',
            content: '60/3 หมู่ 9 ตำบลช่องแค\nอำเภอตาคลี จังหวัดนครสวรรค์ 60210',
          ),

          buildProfileSection(
            icon: Icons.phone_android,
            title: 'ติดต่อ',
            content: 'FB: Kitsakorn Damminsek\nTel: 0998093439',
          ),
        ],
      ),
    );
  }

  Widget buildProfileSection({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.deepPurple),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 4),
                Text(content),
              ],
            ),
          )
        ],
      ),
    );
  }
}