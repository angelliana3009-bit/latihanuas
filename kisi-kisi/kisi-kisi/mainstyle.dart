import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

List<Produk> katalog = [];
int nomor = 1;

void tampilmenu() {
  print('--Supermarket Apa Adanya--');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  stdout.write('Pilih menu: ');
}

void tambahproduk() {
  print('Pilih jenis produk:');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilihan: ');
  var jenis = stdin.readLineSync();

  switch (jenis) {
    case '1':
      stdout.write('Nama Produk: ');
      var nama = stdin.readLineSync()!;
      stdout.write('Harga Produk: ');
      var harga = double.parse(stdin.readLineSync()!);
      print('Kemasan:');
      print('1. Kaca');
      print('2. Kaleng');
      stdout.write('Pilih kemasan: ');
      var pilihkemasan = stdin.readLineSync();
      var kemasan = '';
      if (pilihkemasan == '1') {
        kemasan = 'Kaca';
      } else if (pilihkemasan == '2') {
        kemasan = 'Kaleng';
      }

      stdout.write('Apakah ada diskon? (ya/tidak): ');
      var adadiskon = stdin.readLineSync();
      var persen = 0;
      if (adadiskon == 'ya') {
        stdout.write('Masukkan persentase diskon (tanpa %): ');
        persen = int.parse(stdin.readLineSync()!);
      }

      var produkbaru = Produksususteril(
          id: nomor, nama: nama, harga: harga, kemasan: kemasan);
      if (persen > 0) {
        var hasil = produkbaru.hargaDiskon(persen, harga);
        produkbaru.sethargadiskon = hasil;
      }
      katalog.add(produkbaru);
      nomor++;
      print('Produk berhasil ditambahkan');
      break;

    case '2':
      stdout.write('Nama Produk: ');
      var nama = stdin.readLineSync()!;
      stdout.write('Harga Produk: ');
      var harga = double.parse(stdin.readLineSync()!);
      stdout.write('Rasa Produk: ');
      var rasa = stdin.readLineSync()!;

      var produkbaru = Produksusuuht(
          id: nomor, nama: nama, harga: harga, rasa: rasa);
      katalog.add(produkbaru);
      nomor++;
      print('Produk berhasil ditambahkan');
      break;

    default:
      print('Pilihan jenis produk tidak valid');
  }
}

void lihatproduk() {
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
  } else {
    var no = 1;
    for (var element in katalog) {
      if (element is Produksususteril) {
        var diskon = element.gethargadiskon > 0
            ? element.gethargadiskon
            : 'Tidak ada Diskon';
        print(
            '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | $diskon');
      }
      if (element is Produksusuuht) {
        print(
            '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}');
      }
      no++;
    }
  }
}

void hapusproduk() {
  lihatproduk();
  if (katalog.isNotEmpty) {
    stdout.write('Masukkan ID produk yang ingin dihapus: ');
    var id = int.parse(stdin.readLineSync()!);

    var index = -1;
    for (var i = 0; i < katalog.length; i++) {
      if (katalog[i].getid == id) {
        index = i;
      }
    }

    if (index == -1) {
      print('Produk tidak ada dalam list');
    } else {
      stdout.write(
          'Apakah Anda yakin hapus produk ${katalog[index].getnama}? (ya/tidak): ');
      var konfirmasi = stdin.readLineSync();
      if (konfirmasi == 'ya') {
        katalog.removeAt(index);
        print('Produk berhasil dihapus');
      } else {
        print('Produk tidak jadi dihapus');
      }
    }
  }
}

void main() {
  while (true) {
    tampilmenu();
    var pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Menu tidak valid');
    }
    print('');
  }
}