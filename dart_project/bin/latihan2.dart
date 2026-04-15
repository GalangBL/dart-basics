import 'dart:io';
import 'dart:math';

void main() {
  // 1. Cek usia memilih
  stdout.write("Masukkan usia: ");
  int usia = int.parse(stdin.readLineSync()!);
  if (usia >= 17) {
    print("Boleh memilih");
  } else {
    print("Belum boleh memilih");
  }

  // 2. Cek angka (positif/negatif/nol)
  stdout.write("Masukkan angka: ");
  int angka = int.parse(stdin.readLineSync()!);
  switch (angka.sign) {
    case 1:
      print("Positif");
      break;
    case -1:
      print("Negatif");
      break;
    case 0:
      print("Nol");
      break;
  }

  // 3. Faktorial (while)
  stdout.write("Masukkan angka faktorial: ");
  int n = int.parse(stdin.readLineSync()!);
  int faktorial = 1;
  int i = 1;
  while (i <= n) {
    faktorial *= i;
    i++;
  }
  print("Faktorial: $faktorial");

  // 4. Tebak angka 1-10 (do-while)
  int target = 5;
  int tebak;
  do {
    stdout.write("Tebak angka (1-10): ");
    tebak = int.parse(stdin.readLineSync()!);
  } while (tebak != target);
  print("Benar!");

  // 5. For-in terbalik
  List<int> list = [1, 2, 3, 4, 5];
  print("List terbalik:");
  for (var item in list.reversed) {
    print(item);
  }

  // 6. Tahun kabisat
  stdout.write("Masukkan tahun: ");
  int tahun = int.parse(stdin.readLineSync()!);
  if ((tahun % 4 == 0 && tahun % 100 != 0) || tahun % 400 == 0) {
    print("Tahun kabisat");
  } else {
    print("Bukan tahun kabisat");
  }

  // 7. Hari kerja / weekend
  stdout.write("Masukkan hari: ");
  String hari = stdin.readLineSync()!;
  switch (hari.toLowerCase()) {
    case "sabtu":
    case "minggu":
      print("Akhir pekan");
      break;
    default:
      print("Hari kerja");
  }

  // 8. Hitung jumlah digit
  stdout.write("Masukkan angka: ");
  int angka2 = int.parse(stdin.readLineSync()!);
  int jumlah = 0;
  while (angka2 != 0) {
    angka2 ~/= 10;
    jumlah++;
  }
  print("Jumlah digit: $jumlah");

  // 9. Tebak angka 1-100
  int random = Random().nextInt(100) + 1;
  int guess;
  do {
    stdout.write("Tebak angka (1-100): ");
    guess = int.parse(stdin.readLineSync()!);
    if (guess > random) {
      print("Terlalu besar");
    } else if (guess < random) {
      print("Terlalu kecil");
    }
  } while (guess != random);
  print("Benar!");

  // 10. Kata + panjang
  List<String> words = ["dart", "flutter", "coding"];
  for (var word in words) {
    print("$word (${word.length} huruf)");
  }
}
