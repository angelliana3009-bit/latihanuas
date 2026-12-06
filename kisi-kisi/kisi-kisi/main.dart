// import 'produk.dart';
// import 'produksususteril.dart';
// import 'produksusuuht.dart';

// void main(){
//   List <Produk> katalog = [];
//   var produkbaru= Produksususteril(harga: 10000, id: 1, kemasan: 'kaca', nama: 'susu beruang');
//   var produkbaru2=Produksusuuht(harga: 12000,id: 2,nama: 'susu uht', rasa: 'cokelas');

//   katalog.add(produkbaru);
//   katalog.add(produkbaru2);

//   for (var element in katalog){
//     if(element is Produksususteril){
//       print(element.getkemasan);
//     }
//   if(element is Produksusuuht){
//       print(element.getrasa);
//   }
//   }
// }




// import 'dart:io';
// import 'produk.dart';
// import 'produksususteril.dart';
// import 'produksusuuht.dart';

// List<Produk> katalog = [];
// int nomor = 1;

// void main() {
//   while (true) {
//     tampilmenu();
//     var pilih = stdin.readLineSync();
//     switch (pilih) {
//       case '1':
//         tambahproduk();
//         break;
//       case '2':
//         lihatproduk();
//         break;
//       case '3':
//         hapusproduk();
//         break;
//     }
//   }
// }

// void tampilmenu() {
//   print('\n--Supermarket Apa Adanya--');
//   print('1. Tambah Produk');
//   print('2. Lihat Produk');
//   print('3. Hapus Produk');
//   stdout.write('Pilih: ');
// }

// void tambahproduk() {
//   print('1. Produk Susu Steril');
//   print('2. Produk Susu UHT');
//   var jenis = stdin.readLineSync();

//   stdout.write('Nama Produk: ');
//   var nama = stdin.readLineSync();
//   stdout.write('Harga Produk: ');
//   var harga = double.parse(stdin.readLineSync()!);

//   if (jenis == '1') {
//     stdout.write('Kemasan (1. Kaca / 2. Kaleng): ');
//     var k = stdin.readLineSync();
//     var kemasan = '';
//     if (k == '1') kemasan = 'Kaca';
//     if (k == '2') kemasan = 'Kaleng';

//     var produk = Produksususteril(id: nomor, nama: nama, harga: harga, kemasan: kemasan);

//     stdout.write('Ada diskon? (ya/tidak): ');
//     if (stdin.readLineSync() == 'ya') {
//       stdout.write('Persen diskon: ');
//       var persen = int.parse(stdin.readLineSync()!);
//       if (persen > 0) {
//         produk.sethargadiskon = produk.hargaDiskon(persen, harga);
//       }
//     }
//     katalog.add(produk);
//   }

//   if (jenis == '2') {
//     stdout.write('Rasa Produk: ');
//     var rasa = stdin.readLineSync();
//     katalog.add(Produksusuuht(id: nomor, nama: nama, harga: harga, rasa: rasa));
//   }

//   nomor++;
//   print('Produk berhasil ditambahkan');
// }

// void lihatproduk() {
//   if (katalog.isEmpty) {
//     print('Katalog masih kosong');
//     return;
//   }

//   var no = 1;
//   for (var element in katalog) {
//     if (element is Produksususteril) {
//       var diskon = 'Tidak ada Diskon';
//       if (element.gethargadiskon > 0) diskon = '${element.gethargadiskon}';
//       print('$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | $diskon');
//     }
//     if (element is Produksusuuht) {
//       print('$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}');
//     }
//     no++;
//   }
// }

// void hapusproduk() {
//   lihatproduk();
//   if (katalog.isEmpty) return;

//   stdout.write('Masukkan ID produk: ');
//   var id = int.parse(stdin.readLineSync()!);

//   var i = katalog.indexWhere((e) => e.getid == id);
//   if (i == -1) {
//     print('Produk tidak ada dalam list');
//     return;
//   }

//   stdout.write('Apakah Anda yakin hapus produk ${katalog[i].getnama}? (ya/tidak): ');
//   if (stdin.readLineSync() == 'ya') {
//     katalog.removeAt(i);
//     print('Produk berhasil dihapus');
//   } else {
//     print('Produk tidak jadi dihapus');
//   }
// }