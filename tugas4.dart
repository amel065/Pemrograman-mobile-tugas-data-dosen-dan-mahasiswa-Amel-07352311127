import 'dart:io';

class Dosen {
  String nama;
  String nip;
  String mataKuliah;
  String kelas;

  Dosen(this.nama, this.nip, this.mataKuliah, this.kelas);

  @override
  String toString() {
    return "$nama (NIP: $nip, MK: $mataKuliah, Kelas: $kelas)";
  }
}

class Mahasiswa {
  String nama;
  String npm;
  String jurusan;
  String angkatan;
  String kelas;
  Dosen dosenPa;

  Mahasiswa(this.nama, this.npm, this.jurusan, this.angkatan, this.kelas, this.dosenPa);

  @override
  String toString() {
    return """
Nama        : $nama
NPM         : $npm
Jurusan     : $jurusan
Angkatan    : $angkatan
Kelas       : $kelas
Dosen PA    : ${dosenPa.nama}
""";
  }
}

List<Dosen> daftarDosen = [];
List<Mahasiswa> daftarMahasiswa = [];

void inputDosen() {
  print("\n=== Input Data Dosen ===");
  stdout.write("Nama Dosen   : ");
  String nama = stdin.readLineSync()!;
  stdout.write("NIP Dosen    : ");
  String nip = stdin.readLineSync()!;
  stdout.write("Mata Kuliah  : ");
  String mk = stdin.readLineSync()!;
  stdout.write("Kelas        : ");
  String kelas = stdin.readLineSync()!;

  daftarDosen.add(Dosen(nama, nip, mk, kelas));
  print("✅ Data dosen berhasil ditambahkan!\n");
}

void tampilDosen() {
  print("\n=== Daftar Dosen ===");
  if (daftarDosen.isEmpty) {
    print("Belum ada data dosen.");
  } else {
    for (int i = 0; i < daftarDosen.length; i++) {
      print("${i + 1}. ${daftarDosen[i]}");
    }
  }
}

void inputMahasiswa() {
  print("\n=== Input Data Mahasiswa ===");
  if (daftarDosen.isEmpty) {
    print("❌ Belum ada data dosen! Silakan input dosen dulu.\n");
    return;
  }

  stdout.write("Nama Mahasiswa : ");
  String nama = stdin.readLineSync()!;
  stdout.write("NPM            : ");
  String npm = stdin.readLineSync()!;
  stdout.write("Jurusan        : ");
  String jurusan = stdin.readLineSync()!;
  stdout.write("Angkatan       : ");
  String angkatan = stdin.readLineSync()!;
  stdout.write("Kelas          : ");
  String kelas = stdin.readLineSync()!;

  print("\nPilih Dosen PA:");
  for (int i = 0; i < daftarDosen.length; i++) {
    print("${i + 1}. ${daftarDosen[i].nama}");
  }
  stdout.write("Masukkan nomor dosen PA: ");
  int pilihan = int.parse(stdin.readLineSync()!) - 1;

  if (pilihan >= 0 && pilihan < daftarDosen.length) {
    Dosen dosenPa = daftarDosen[pilihan];
    daftarMahasiswa.add(Mahasiswa(nama, npm, jurusan, angkatan, kelas, dosenPa));
    print("✅ Data mahasiswa berhasil ditambahkan!\n");
  } else {
    print("❌ Pilihan dosen tidak valid!\n");
  }
}

void tampilMahasiswa() {
  print("\n=== Daftar Mahasiswa ===");
  if (daftarMahasiswa.isEmpty) {
    print("Belum ada data mahasiswa.");
  } else {
    for (int i = 0; i < daftarMahasiswa.length; i++) {
      print("${i + 1}. ${daftarMahasiswa[i].nama} - ${daftarMahasiswa[i].npm}");
    }
  }
}

void cariMahasiswa() {
  print("\n=== Cari Data Mahasiswa ===");
  stdout.write("Masukkan nama atau NPM: ");
  String keyword = stdin.readLineSync()!.toLowerCase();

  bool ditemukan = false;
  for (var m in daftarMahasiswa) {
    if (m.nama.toLowerCase().contains(keyword) || m.npm.toLowerCase().contains(keyword)) {
      print("\nData ditemukan:\n");
      print(m);
      ditemukan = true;
      break;
    }
  }

  if (!ditemukan) {
    print("❌ Data mahasiswa tidak ditemukan.\n");
  }
}

void main() {
  while (true) {
    print("""
=== SISTEM DATA MAHASISWA & DOSEN PA ===
1. Input Data Dosen
2. Lihat Data Dosen
3. Input Data Mahasiswa
4. Lihat Data Mahasiswa
5. Cari Mahasiswa
6. Keluar
""");
    stdout.write("Pilih menu (1-6): ");
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case "1":
        inputDosen();
        break;
      case "2":
        tampilDosen();
        break;
      case "3":
        inputMahasiswa();
        break;
      case "4":
        tampilMahasiswa();
        break;
      case "5":
        cariMahasiswa();
        break;
      case "6":
        print("Program selesai. Terima kasih!");
        return;
      default:
        print("Pilihan tidak valid!\n");
    }
  }
}
