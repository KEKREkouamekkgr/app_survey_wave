import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditImagePickerPlant5Controller extends GetxController {
  var editSelectedImagePlant5Path = ''.obs;
  var editSelectedImagePlant5Size = ''.obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> getImage(ImageSource imageSource) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: imageSource);

      if (pickedFile == null) {
        Get.snackbar(
          'Erreur',
          'Aucune image sélectionnée',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      /// 🗑️ Supprimer l’ancienne image si elle existe
      if (editSelectedImagePlant5Path.value.isNotEmpty) {
        final oldFile = File(editSelectedImagePlant5Path.value);
        if (await oldFile.exists()) {
          await oldFile.delete();
        }
      }

      final originalFile = File(pickedFile.path);

      /// 🗜️ Compression
      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        originalFile.absolute.path,
        '${originalFile.parent.path}/plant5_${DateTime.now().millisecondsSinceEpoch}.jpg',
        quality: 70,
      );

      final File finalFile =
          compressedFile != null ? File(compressedFile.path) : originalFile;

      /// 📦 Mise à jour des valeurs
      editSelectedImagePlant5Path.value = finalFile.path;

      final sizeInMB = finalFile.lengthSync() / (1024 * 1024);
      editSelectedImagePlant5Size.value = "${sizeInMB.toStringAsFixed(2)} MB";
    } catch (e) {
      Get.snackbar(
        'Erreur',
        'Échec de la sélection de l’image : $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// 🧹 Optionnel : suppression manuelle
  Future<void> clearImage() async {
    if (editSelectedImagePlant5Path.value.isNotEmpty) {
      final file = File(editSelectedImagePlant5Path.value);
      if (await file.exists()) {
        await file.delete();
      }
    }
    editSelectedImagePlant5Path.value = '';
    editSelectedImagePlant5Size.value = '';
  }
}
