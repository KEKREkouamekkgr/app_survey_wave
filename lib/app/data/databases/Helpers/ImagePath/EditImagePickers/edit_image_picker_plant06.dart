import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditImagePickerPlant6Controller extends GetxController {
  var editSelectedImagePlant6Path = ''.obs;
  var editSelectedImagePlant6Size = ''.obs;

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
      if (editSelectedImagePlant6Path.value.isNotEmpty) {
        final oldFile = File(editSelectedImagePlant6Path.value);
        if (await oldFile.exists()) {
          await oldFile.delete();
        }
      }

      final originalFile = File(pickedFile.path);

      /// 🗜️ Compression
      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        originalFile.absolute.path,
        '${originalFile.parent.path}/plant6_${DateTime.now().millisecondsSinceEpoch}.jpg',
        quality: 70,
      );

      final File finalFile =
          compressedFile != null ? File(compressedFile.path) : originalFile;

      /// 📦 Mise à jour des valeurs
      editSelectedImagePlant6Path.value = finalFile.path;

      final sizeInMB = finalFile.lengthSync() / (1024 * 1024);
      editSelectedImagePlant6Size.value = "${sizeInMB.toStringAsFixed(2)} MB";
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
    if (editSelectedImagePlant6Path.value.isNotEmpty) {
      final file = File(editSelectedImagePlant6Path.value);
      if (await file.exists()) {
        await file.delete();
      }
    }
    editSelectedImagePlant6Path.value = '';
    editSelectedImagePlant6Size.value = '';
  }
}
