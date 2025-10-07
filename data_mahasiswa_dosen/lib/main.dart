import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Mahasiswa & Dosen',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, String>> mahasiswaList = [];
  List<String> dosenList = [];

  final TextEditingController namaMhs = TextEditingController();
  final TextEditingController npmMhs = TextEditingController();
  final TextEditingController jurusanMhs = TextEditingController();
  final TextEditingController angkatanMhs = TextEditingController();

  String? selectedDosen;

  void tambahDosen() {
    TextEditingController namaDosen = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Tambah Dosen'),
          content: TextField(
            controller: namaDosen,
            decoration: InputDecoration(hintText: 'Nama Dosen'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  dosenList.add(namaDosen.text);
                });
                Navigator.pop(context);
              },
              child: Text('Simpan'),
            )
          ],
        );
      },
    );
  }

  void tambahMahasiswa() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Tambah Mahasiswa'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: namaMhs,
                  decoration: InputDecoration(hintText: 'Nama Mahasiswa'),
                ),
                TextField(
                  controller: npmMhs,
                  decoration: InputDecoration(hintText: 'NPM'),
                ),
                TextField(
                  controller: jurusanMhs,
                  decoration: InputDecoration(hintText: 'Jurusan'),
                ),
                TextField(
                  controller: angkatanMhs,
                  decoration: InputDecoration(hintText: 'Angkatan'),
                ),
                DropdownButton<String>(
                  hint: Text('Pilih Dosen PA'),
                  value: selectedDosen,
                  items: dosenList.map((String dosen) {
                    return DropdownMenuItem(
                      value: dosen,
                      child: Text(dosen),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedDosen = value;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  mahasiswaList.add({
                    'nama': namaMhs.text,
                    'npm': npmMhs.text,
                    'jurusan': jurusanMhs.text,
                    'angkatan': angkatanMhs.text,
                    'pa': selectedDosen ?? '-',
                  });
                  namaMhs.clear();
                  npmMhs.clear();
                  jurusanMhs.clear();
                  angkatanMhs.clear();
                  selectedDosen = null;
                });
                Navigator.pop(context);
              },
              child: Text('Simpan'),
            )
          ],
        );
      },
    );
  }

  void cariMahasiswa() {
    TextEditingController cariController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Cari Mahasiswa'),
          content: TextField(
            controller: cariController,
            decoration: InputDecoration(hintText: 'Masukkan Nama Mahasiswa'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                final hasil = mahasiswaList.firstWhere(
                  (mhs) => mhs['nama']!.toLowerCase() ==
                      cariController.text.toLowerCase(),
                  orElse: () => {},
                );
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('Hasil Pencarian'),
                      content: hasil.isEmpty
                          ? Text('Mahasiswa tidak ditemukan')
                          : Text(
                              'Nama: ${hasil['nama']}\nNPM: ${hasil['npm']}\nJurusan: ${hasil['jurusan']}\nAngkatan: ${hasil['angkatan']}\nPA: ${hasil['pa']}',
                            ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Tutup'),
                        )
                      ],
                    );
                  },
                );
              },
              child: Text('Cari'),
            )
          ],
        );
      },
    );
  }

  Widget buildList(String title, List<Widget> children) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ExpansionTile(
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        children: children,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data Mahasiswa & Dosen'),
        actions: [
          IconButton(
            onPressed: cariMahasiswa,
            icon: Icon(Icons.search),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildList(
              'Daftar Dosen',
              dosenList.map((e) => ListTile(title: Text(e))).toList(),
            ),
            buildList(
              'Daftar Mahasiswa',
              mahasiswaList.map((mhs) {
                return ListTile(
                  title: Text(mhs['nama'] ?? ''),
                  subtitle: Text(
                      'NPM: ${mhs['npm']} | ${mhs['jurusan']} ${mhs['angkatan']} | PA: ${mhs['pa']}'),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'mhs',
            onPressed: tambahMahasiswa,
            backgroundColor: Colors.brown,
            child: Icon(Icons.school),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'dsn',
            onPressed: tambahDosen,
            backgroundColor: Colors.brown,
            child: Icon(Icons.person),
          ),
        ],
      ),
    );
  }
}
