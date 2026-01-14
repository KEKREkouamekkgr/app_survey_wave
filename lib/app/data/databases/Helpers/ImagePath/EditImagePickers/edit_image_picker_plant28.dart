import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditImagePickerPlant28Controller extends GetxController {
  var editSelectedImagePlant28Path = ''.obs;
  var editSelectedImagePlant28Size = ''.obs;

  final ImagePicker _picker = ImagePicker();

  void getImage(ImageSource imageSource) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: imageSource);

      if (pickedFile != null) {
        final originalFile = File(pickedFile.path);

        /// Supprimer l’ancienne image si elle existe
        if (editSelectedImagePlant28Path.value.isNotEmpty) {
          final oldFile = File(editSelectedImagePlant28Path.value);
          if (await oldFile.exists()) {
            await oldFile.delete();
          }
        }

        // Compression
        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          originalFile.absolute.path,
          '${originalFile.parent.path}/plant28_${DateTime.now().millisecondsSinceEpoch}.jpg',
          quality: 70, // Ajuste la qualité selon tes besoins
        );

        if (compressedFile != null) {
          editSelectedImagePlant28Path.value = compressedFile.path;
          final compressedFileSize = File(compressedFile.path).lengthSync();
          final sizeInMB = compressedFileSize / (1024 * 1024);
          editSelectedImagePlant28Size.value =
              "${sizeInMB.toStringAsFixed(2)} MB";
        } else {
          editSelectedImagePlant28Path.value = originalFile.path;
          final sizeInMB = originalFile.lengthSync() / (1024 * 1024);
          editSelectedImagePlant28Size.value =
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
