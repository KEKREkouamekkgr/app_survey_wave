import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditImagePickerPlant21Controller extends GetxController {
  var editSelectedImagePlant21Path = ''.obs;
  var editSelectedImagePlant21Size = ''.obs;

  final ImagePicker _picker = ImagePicker();

  void getImage(ImageSource imageSource) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: imageSource);

      if (pickedFile != null) {
        final originalFile = File(pickedFile.path);

        /// Supprimer l’ancienne image si elle existe
        if (editSelectedImagePlant21Path.value.isNotEmpty) {
          final oldFile = File(editSelectedImagePlant21Path.value);
          if (await oldFile.exists()) {
            await oldFile.delete();
          }
        }

        // Compression
        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          originalFile.absolute.path,
          '${originalFile.parent.path}/plant21_${DateTime.now().millisecondsSinceEpoch}.jpg',
          quality: 70, // Ajuste la qualité selon tes besoins
        );

        if (compressedFile != null) {
          editSelectedImagePlant21Path.value = compressedFile.path;
          final compressedFileSize = File(compressedFile.path).lengthSync();
          final sizeInMB = compressedFileSize / (1024 * 1024);
          editSelectedImagePlant21Size.value =
              "${sizeInMB.toStringAsFixed(2)} MB";
        } else {
          editSelectedImagePlant21Path.value = originalFile.path;
          final sizeInMB = originalFile.lengthSync() / (1024 * 1024);
          editSelectedImagePlant21Size.value =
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
}
