import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditImagePickerFarmController extends GetxController {
  var editSelectedImageFarmPath = ''.obs;
  var editSelectedImageFarmSize = ''.obs;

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

      /// 🔥 1️⃣ Supprimer l’ancienne image locale si elle existe
      if (editSelectedImageFarmPath.value.isNotEmpty) {
        final oldFile = File(editSelectedImageFarmPath.value);
        if (await oldFile.exists()) {
          await oldFile.delete();
        }
      }

      final originalFile = File(pickedFile.path);

      /// 2️⃣ Compression
      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        originalFile.absolute.path,
        '${originalFile.parent.path}/farm_${DateTime.now().millisecondsSinceEpoch}.jpg',
        quality: 70,
      );

      final File finalFile =
          compressedFile != null ? File(compressedFile.path) : originalFile;

      /// 3️⃣ Mise à jour des observables
      editSelectedImageFarmPath.value = finalFile.path;

      final sizeInMB = finalFile.lengthSync() / (1024 * 1024);
      editSelectedImageFarmSize.value = "${sizeInMB.toStringAsFixed(2)} MB";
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

  /// 🧹 Optionnel : nettoyage manuel (ex : bouton Supprimer)
  Future<void> clearImage() async {
    if (editSelectedImageFarmPath.value.isNotEmpty) {
      final file = File(editSelectedImageFarmPath.value);
      if (await file.exists()) {
        await file.delete();
      }
    }
    editSelectedImageFarmPath.value = '';
    editSelectedImageFarmSize.value = '';
  }
}
