import 'dart:convert';

import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave_center/app/data/databases/Helpers/encrypt.dart';
import 'package:wave_center/app/data/databases/env.dart';

class AuthServices {
  final Dio dio = Dio();
  var isLoading = false.obs;

  AuthServices() {
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }

  // Options personnalisées
  final options = Options(
    headers: {
      'Content-Type':
          'application/json', // Le serveur sait qu'on envoie du JSON
      'Accept': 'application/json', // On attend du JSON en réponse
    },
    validateStatus: (status) {
      return status != null && status < 500; // Ne pas throw pour 3xx et 4xx
    },
  );

  Future<void> loginOfflineFirst(String email, String password) async {
    isLoading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      // 📦 Récupération des données en cache
      final storedEmail = prefs.getString('user_email');
      final storedPasswordEncrypted = prefs.getString('user_password');

      if (storedEmail != null && storedPasswordEncrypted != null) {
        final decryptedPassword =
            await CryptoHelper.decryptText(storedPasswordEncrypted);

        if (email == storedEmail && password == decryptedPassword) {
          // Get.snackbar('Succès', 'Connexion hors-ligne réussie');
          Get.offAllNamed('/home');
          return;
        } else {
          Get.snackbar('Erreur', 'Informations incorrectes (hors-ligne)');
          return;
        }
      }

      // 🌐 Connexion en ligne
      final response = await dio.post(
        '${Env.baseUrlApiMobile}/login',
        data: {'email': email, 'password': password},
        options: options,
      );

      if (response.statusCode == 200) {
        final data =
            response.data is String ? jsonDecode(response.data) : response.data;

        final token = data['token'];
        final user = data['user'];

        final encryptedPassword = await CryptoHelper.encryptText(password);

        await prefs.setString('token', token);
        await prefs.setInt('user_id', user['id']);
        await prefs.setString('user_name', user['name']);
        await prefs.setString('surname', user['surname'] ?? '');
        await prefs.setString('user_email', user['email']);
        await prefs.setString('host_institution', user['host_institution']);
        await prefs.setString('country', user['country']);
        await prefs.setString('user_password', encryptedPassword);

        Get.snackbar('Succès', 'Connexion réussie (en ligne)');
        Get.offAllNamed('/home');
      } else {
        Get.snackbar('Erreur', 'Échec de la connexion');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final responseData = e.response!.data;
        String errorMessage;

        if (responseData is String) {
          try {
            final decoded = jsonDecode(responseData);
            errorMessage = decoded['message'] ?? 'Erreur inconnue';
          } catch (_) {
            errorMessage = responseData;
          }
        } else if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['message'] ?? 'Erreur inconnue';
        } else {
          errorMessage = 'Erreur inconnue';
        }

        Get.snackbar('Erreur', errorMessage);
      } else {
        Get.snackbar(
            'Erreur', 'Pas de connexion internet ou aucune donnée en cache');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String email, String password) async {
    isLoading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await dio.post(
        '${Env.baseUrlApiMobile}/register',
        data: {
          'email': email,
          'password': password,
        },
        options: options, // 👈 AJOUTE ÇA ici et dans tous les autres dio.post()
      );

      if (response.statusCode == 201) {
        final data = response.data;
        final token = data['token'];
        final user = data['user'];

        final userId = user['id'];
        final userName = user['name'];
        final userEmail = user['email'];
        final hostInstitution = user['host_institution'];
        final country = user['country'];

        final encryptedPassword = await CryptoHelper.encryptText(password);

        await prefs.setString('token', token);
        await prefs.setInt('user_id', userId);
        await prefs.setString('user_name', userName);
        await prefs.setString('user_email', userEmail);
        await prefs.setString('host_institution', hostInstitution);
        await prefs.setString('country', country);
        await prefs.setString(
            'user_password', encryptedPassword); // ✅ ici seulement

        Get.snackbar('Succès', 'Inscription réussie');
        Get.offAllNamed('/home');
      } else {
        Get.snackbar('Erreur', 'Échec de l\'inscription');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        Get.snackbar(
            'Erreur', e.response?.data['message'] ?? 'Erreur inconnue');
      } else {
        Get.snackbar('Erreur', 'Pas de connexion internet');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetPassword(String email) async {
    isLoading.value = true;
    try {
      final response = await dio.post(
        '${Env.baseUrlApiMobile}/password/reset',
        data: {'email': email},
      );

      if (response.statusCode == 200) {
        Get.snackbar('Succès', 'Email de réinitialisation envoyé');
      } else {
        Get.snackbar('Erreur', 'Échec de la réinitialisation du mot de passe');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        Get.snackbar(
            'Erreur', e.response?.data['message'] ?? 'Erreur inconnue');
      } else {
        Get.snackbar('Erreur', 'Pas de connexion internet');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkAuthentication() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null) {
      Get.offAllNamed('/home');
    } else {
      Get.offAllNamed('/login');
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // supprime toutes les données stockées
    Get.snackbar('Succès', 'Déconnexion réussie');
    Get.offAllNamed('/login');
  }
}
