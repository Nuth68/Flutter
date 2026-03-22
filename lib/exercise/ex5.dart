import 'package:flutter/material.dart';

void ex5() {
  runApp(DashboardApp());
}

class DashboardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ HEADER
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: false,
        elevation: 0,
        leading: Icon(Icons.menu, color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF3F51B5), Color(0xFF7986CB)],
            ),
          ),
        ),
      ),

      // ✅ WHITE BACKGROUND
      backgroundColor: Colors.white,

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ GREETING
            Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Text(
                "Hello, Student! 👋",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              "Here's your overview",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 16),

            // ✅ STAT CARDS ROW
            Row(
              children: [
                Expanded(
                  child: buildStatCard(
                    color: Color(0xFFBBDEFB),
                    value: "12",
                    label: "COURSES",
                    sublabel: "3 in progress",
                    emoji: "📚",
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: buildStatCard(
                    color: Color(0xFFF8BBD0),
                    value: "3.8",
                    label: "GPA",
                    sublabel: "Top 15%",
                    emoji: "🏆",
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            // ✅ LIST TILES
            buildListTile(
              icon: Icons.access_time,
              iconColor: Color(0xFF3F51B5),
              title: "Recent Activity",
              subtitle: "2 new updates",
            ),
            buildListTile(
              icon: Icons.edit,
              iconColor: Color(0xFFFFA000),
              title: "Assignments",
              subtitle: "3 pending",
            ),
            buildListTile(
              icon: Icons.settings,
              iconColor: Color(0xFF757575),
              title: "Settings",
              subtitle: "Profile & prefs",
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard({
    required Color color,
    required String value,
    required String label,
    required String sublabel,
    required String emoji,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // ✅ CARD CONTENT
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3F51B5),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3F51B5),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  sublabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),

            // ✅ ICON OVERLAY
            Positioned(
              top: 0,
              right: 0,
              child: Text(
                emoji,
                style: TextStyle(fontSize: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: iconColor.withOpacity(0.15),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey, fontSize: 12),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      onTap: () {},
    );
  }
}