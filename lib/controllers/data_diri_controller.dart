import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataDiriController extends GetxController {
  // Data input dari user
  var nama = "".obs;
  var email = "".obs;
  var umur = "".obs;

  // Data yang udah disubmit (buat ditampilin)
  var submittedData = <String, dynamic>{}.obs;

  // Flag buat ngecek apakah ada perubahan
  var lastCheckValue = "".obs;
  var isDataChanged = false.obs;

  late Worker intervalWorker;

  @override
  void onInit() {
    super.onInit();

    print("Controller diinisialisasi, interval mulai jalan...");

        intervalWorker = interval(
      submittedData, // Watch data yang disubmit
      (_) {
        // Ini akan jalan rutin tiap 1 detik
        print(
          "[${DateTime.now().toString().substring(11, 19)}] Interval jalan - ngecek data...",
        );
        checkForDataChanges();
      },
      time: Duration(seconds: 1),
    );
  }

  // Method buat ngecek perubahan data
  void checkForDataChanges() {
    // Buat string representasi dari data saat ini
    String currentData =
        "${submittedData['nama']}|${submittedData['email']}|${submittedData['umur']}";

    // Bandingin dengan data sebelumnya
    if (currentData != lastCheckValue.value && submittedData.isNotEmpty) {
      // ADA PERUBAHAN BRO!
      isDataChanged.value = true;
      print("PERUBAHAN DATA DETECTED!");
      print("   Nama: ${submittedData['nama']}");
      print("   Email: ${submittedData['email']}");
      print("   Umur: ${submittedData['umur']}");
      lastCheckValue.value = currentData;

      // Reset flag setelah 2 detik
      Future.delayed(Duration(seconds: 2), () {
        isDataChanged.value = false;
      });
    }
    // else if (submittedData.isNotEmpty) {
    //   print("⏸️  Tidak ada perubahan data, interval tetep jalan...");
    // }
  }

  // Method buat submit data dari input page
  void submitData() {
    if (nama.value.isEmpty || email.value.isEmpty) {
      Get.snackbar(
        "Error",
        "Nama dan email harus diisi bro!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    print("📝 User submit data: ${nama.value}");

    // Update data yang disubmit
    submittedData.value = {
      'nama': nama.value,
      'email': email.value,
      'umur': umur.value.isEmpty ? "-" : umur.value,
      'waktu_submit': DateTime.now().toString(),
    };

    // Reset input form
    nama.value = "";
    email.value = "";
    umur.value = "";

    Get.snackbar(
      "Sukses",
      "Data disimpan! Interval akan mendeteksi perubahan dalam 1 detik",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    print("Controller ditutup, interval didispose");
    intervalWorker.dispose();
    super.onClose();
  }
}
