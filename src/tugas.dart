import 'dart:io';

int penjumlahan(int a, int b) {
  return a + b;
}

int pengurangan(int a, int b) {
  return a - b;
}

int perkalian(int a, int b) {
  return a * b;
}

String pembagian(int a, int b) {
  if (b == 0) {
    return "Error: Tidak bisa dibagi dengan nol!";
  }
  double hasil = a / b;
  if (hasil % 1 == 0) {
    return hasil.toInt().toString();
  }
  return hasil.toString();
}

void main() {
  stdout.write("Masukkan nilai pertama: ");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan nilai kedua: ");
  int b = int.parse(stdin.readLineSync()!);

  print("\nPilih operasi aritmatika:");
  print("1. Penjumlahan (+)");
  print("2. Pengurangan (-)");
  print("3. Perkalian (*)");
  print("4. Pembagian (/)");
  stdout.write("Masukkan pilihan (1-4): ");
  int pilihan = int.parse(stdin.readLineSync()!);

  switch (pilihan) {
    case 1:
      print("Hasil: ${penjumlahan(a, b)}");
      break;
    case 2:
      print("Hasil: ${pengurangan(a, b)}");
      break;
    case 3:
      print("Hasil: ${perkalian(a, b)}");
      break;
    case 4:
      print("Hasil: ${pembagian(a, b)}");
      break;
    default:
      print("Pilihan tidak valid!");
  }
}
