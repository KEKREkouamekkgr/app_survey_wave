import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditImagePickerPlant11Controller extends GetxController {
  var editSelectedImagePlant11Path = ''.obs;
  var editSelectedImagePlant11Size = ''.obs;

  final ImagePicker _picker = ImagePicker();

  void getImage(ImageSource imageSource) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: imageSource);

      if (pickedFile != null) {
        final originalFile = File(pickedFile.path);

        // Compression
        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          originalFile.absolute.path,
          '${originalFile.parent.path}/plant11_${DateTime.now().millisecondsSinceEpoch}.jpg',
          quality: 70, // Ajuste la qualité selon tes besoins
        );

        if (compressedFile != null) {
          editSelectedImagePlant11Path.value = compressedFile.path;
          final compressedFileSize = File(compressedFile.path).lengthSync();
          final sizeInMB = compressedFileSize / (1024 * 1024);
          editSelectedImagePlant11Size.value =
              "${sizeInMB.toStringAsFixed(2)} MB";
        } else {
          editSelectedImagePlant11Path.value = originalFile.path;
          final sizeInMB = originalFile.lengthSync() / (1024 * 1024);
          editSelectedImagePlant11Size.value =
              "${sizeInMB.toStringAsFixed(2)} MB";
        }
      } else {
        Get.snackbar('Erreur', 'Aucune image sélectionnée',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Erreur', 'Échec de la sélection de l’image : $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }

  void editGetImage(ImageSource imageSource) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: imageSource);

      if (pickedFile != null) {
        final originalFile = File(pickedFile.path);
        // Vérifie et supprime l'ancienne image si elle existe
        if (editSelectedImagePlant11Path.value.isNotEmpty) {
          final oldImageFile = File(editSelectedImagePlant11Path.value);
          if (await oldImageFile.exists()) {
            await oldImageFile.delete();
            print("🗑️ Ancienne image supprimée avec succès.");
          }
        }

        // Compression
        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          originalFile.absolute.path,
          '${originalFile.parent.path}/plant11_${DateTime.now().millisecondsSinceEpoch}.jpg',
          quality: 70, // Ajuste la qualité selon tes besoins
        );

        if (compressedFile != null) {
          editSelectedImagePlant11Path.value = compressedFile.path;
          final compressedFileSize = File(compressedFile.path).lengthSync();
          final sizeInMB = compressedFileSize / (1024 * 1024);
          editSelectedImagePlant11Size.value =
              "${sizeInMB.toStringAsFixed(2)} MB";
          print("✅ Image compressée et sauvegardée: ${compressedFile.path}");
        } else {
          editSelectedImagePlant11Path.value = originalFile.path;
          final sizeInMB = originalFile.lengthSync() / (1024 * 1024);
          editSelectedImagePlant11Size.value =
              "${sizeInMB.toStringAsFixed(2)} MB";
          print("⚠️ Compression échouée, image originale utilisée.");
        }
      } else {
        Get.snackbar('Erreur', 'Aucune image sélectionnée',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Erreur', 'Échec de la modification de l’image : $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }
}
