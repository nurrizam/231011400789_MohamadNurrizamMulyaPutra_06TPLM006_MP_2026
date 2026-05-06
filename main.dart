import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> workshopList = [
    {
      "judul": "Flutter Basic",
      "tanggal": "10 Juni 2026",
      "lokasi": "Lab Komputer A",
      "kuota": "20"
    },
    {
      "judul": "UI/UX Design",
      "tanggal": "12 Juni 2026",
      "lokasi": "Ruang Multimedia",
      "kuota": "15"
    },
    {
      "judul": "Backend API",
      "tanggal": "15 Juni 2026",
      "lokasi": "Lab Komputer B",
      "kuota": "25"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workshop Kampus"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: workshopList.length,
        itemBuilder: (context, index) {
          final data = workshopList[index];

          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data["judul"]!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.date_range, size: 16),
                      SizedBox(width: 6),
                      Text("Tanggal: ${data["tanggal"]}"),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16),
                      SizedBox(width: 6),
                      Text("Lokasi: ${data["lokasi"]}"),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.people, size: 16),
                      SizedBox(width: 6),
                      Text("Kuota: ${data["kuota"]} orang"),
                    ],
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Berhasil daftar ${data["judul"]}"),
                          ),
                        );
                      },
                      child: Text("Daftar"),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
