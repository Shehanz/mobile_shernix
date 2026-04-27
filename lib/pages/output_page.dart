import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/data_diri_controller.dart';

class OutputPage extends StatelessWidget {
  final DataDiriController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Output Data",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Obx(
        () => Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue.shade50, Colors.white],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card info interval
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    child: Row(
                      children: [
                        Icon(Icons.timer, color: Colors.blue, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Interval ngecek data setiap 1 detik",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Notifikasi perubahan data (blink effect)
                if (controller.isDataChanged.value)
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.notifications_active,
                          color: Colors.green,
                          size: 24,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "🚀 ADA PERUBAHAN DATA! Interval mendeteksi perubahan!",
                            style: TextStyle(
                              color: Colors.green.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                if (controller.isDataChanged.value) SizedBox(height: 20),

                // Title
                Text(
                  "DATA TERKINI",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Data yang berhasil disubmit akan muncul di sini",
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),

                Divider(height: 30),

                // Display data
                if (controller.submittedData.isEmpty)
                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.inbox, size: 80, color: Colors.grey[400]),
                        SizedBox(height: 20),
                        Text(
                          "Belum ada data",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[500],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Submit data dulu di halaman input ya!",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                      ],
                    ),
                  )
                else ...[
                  _buildInfoCard(
                    icon: Icons.person,
                    label: "Nama Lengkap",
                    value: controller.submittedData['nama'] ?? "-",
                    color: Colors.blue,
                  ),
                  SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.email,
                    label: "Email",
                    value: controller.submittedData['email'] ?? "-",
                    color: Colors.orange,
                  ),
                  SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.cake,
                    label: "Umur",
                    value: controller.submittedData['umur'] == "-"
                        ? "Belum diisi"
                        : "${controller.submittedData['umur']} tahun",
                    color: Colors.purple,
                  ),
                  SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.access_time,
                    label: "Waktu Submit",
                    value: controller.submittedData['waktu_submit'] ?? "-",
                    color: Colors.grey,
                  ),
                ],

                Spacer(),

                // Tombol balik
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.arrow_back),
                    label: Text("KEMBALI KE INPUT"),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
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
}

// Widget helper buat info card
Widget _buildInfoCard({
  required IconData icon,
  required String label,
  required String value,
  required Color color,
}) {
  return Card(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: EdgeInsets.all(15),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
