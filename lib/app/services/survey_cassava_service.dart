import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave_center/app/data/databases/db_local_cassava.dart';
import 'package:wave_center/app/data/databases/env.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:path/path.dart';

class SurveyCassavaServices extends GetxController {
  late dio.Dio dioInstance;
  final DatabaseLocal dbLocal = DatabaseLocal();
  static final RxString userToken = ''.obs;
  final Connectivity connectivity = Connectivity();

  static SurveyController surveyController = Get.find<SurveyController>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    dioInstance = dio.Dio();

    dioInstance.interceptors.add(
      dio.InterceptorsWrapper(
        onRequest: (options, handler) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('token');
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['Content-Type'] = 'application/json';
          options.headers['Accept'] = 'application/json';
          return handler.next(options);
        },
        onError: (e, handler) async {
          if (e.response?.statusCode == 401) {
            Get.snackbar('Session expirée', 'Veuillez vous reconnecter.');
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.clear();
            Get.offAllNamed('/login');
          } else {
            return handler.next(e);
          }
        },
      ),
    );

    loadUserData(); // Charger le token dès le début
  }

  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userToken.value = prefs.getString('token') ?? '';
    print(userToken.isEmpty
        ? '❌ Aucun token utilisateur trouvé'
        : '🔑 Token utilisateur chargé : ${userToken.value}');
  }

  Future<bool> hasInternet() async {
    var result = await connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  Future<void> submitSurveyToServer(SurveyModel survey) async {
    isLoading.value = true;
    try {
      String formattedDate = survey.formattedDatePage1 ?? '';
      try {
        formattedDate =
            DateFormat('dd/MM/yyyy').parse(formattedDate).toIso8601String();
      } catch (_) {
        print('⚠️ Erreur de format de date. Utilisation brute.');
      }

      print(
          '🔁 Envoi du survey vers : ${Env.baseUrlApiMobile}/cassava/apistore');

      final data = Map<String, dynamic>.from(survey.toMap())
        ..['formattedDatePage1'] = formattedDate;

      // Images
      final addImage = (String key, String? path) async {
        if (path != null && path.isNotEmpty) {
          data[key] =
              await dio.MultipartFile.fromFile(path, filename: basename(path));
        }
      };

      await addImage('imageFarm', survey.imageFarmPath);
      await addImage('image1', survey.imagePath1);
      await addImage('image2', survey.imagePath2);
      await addImage('image3', survey.imagePath3);
      await addImage('image4', survey.imagePath4);
      await addImage('image5', survey.imagePath5);
      await addImage('image6', survey.imagePath6);
      await addImage('image7', survey.imagePath7);
      await addImage('image8', survey.imagePath8);
      await addImage('image9', survey.imagePath9);
      await addImage('image10', survey.imagePath10);
      await addImage('image11', survey.imagePath11);
      await addImage('image12', survey.imagePath12);
      await addImage('image13', survey.imagePath13);
      await addImage('image14', survey.imagePath14);
      await addImage('image15', survey.imagePath15);
      await addImage('image16', survey.imagePath16);
      await addImage('image17', survey.imagePath17);
      await addImage('image18', survey.imagePath18);
      await addImage('image19', survey.imagePath19);
      await addImage('image20', survey.imagePath20);
      await addImage('image21', survey.imagePath21);
      await addImage('image22', survey.imagePath22);
      await addImage('image23', survey.imagePath23);
      await addImage('image24', survey.imagePath24);
      await addImage('image25', survey.imagePath25);
      await addImage('image26', survey.imagePath26);
      await addImage('image27', survey.imagePath27);
      await addImage('image28', survey.imagePath28);
      await addImage('image29', survey.imagePath29);
      await addImage('image30', survey.imagePath30);

      final response = await dioInstance.post(
        '${Env.baseUrlApiMobile}/cassava/apistore',
        data: dio.FormData.fromMap(data),
      );

      if (response.statusCode == 201) {
        print('✅ Envoi réussi pour le survey ID: ${survey.id}');
        if (survey.id != null) {
          await dbLocal.updateSurveySyncStatus(survey.id!, true);
        }
      } else {
        print('🛑 Statut serveur: ${response.statusCode}');
        print('🛑 Détail: ${response.data}');
      }
    } catch (e) {
      print('❌ Erreur lors de l\'envoi: $e');
      throw e;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitAllSurveys() async {
    if (await hasInternet()) {
      List<SurveyModel> pending = await dbLocal.getSurveys();
      pending = pending.where((s) => !s.isSynced).toList();

      for (var survey in pending) {
        int retryCount = 0;
        bool success = false;

        while (!success && retryCount < 7) {
          try {
            await submitSurveyToServer(survey);
            success = true;
          } catch (e) {
            retryCount++;
            print('⏳ Tentative #$retryCount échouée pour ID: ${survey.id}');
            await Future.delayed(
                Duration(milliseconds: (2 << retryCount) * 1000));
          }
        }

        if (!success) {
          print(
              '❌ Échec total après $retryCount tentatives pour ID: ${survey.id}');
        }
      }
    } else {
      Get.snackbar('Pas de connexion', 'Veuillez réessayer plus tard.');
    }
  }

  Future<void> submitSingleSurvey(int surveyId) async {
    try {
      if (await hasInternet()) {
        final survey = await dbLocal.getSurveyById(surveyId);

        if (survey == null) {
          print('❌ Aucun survey trouvé avec ID: $surveyId');
          return;
        }

        await submitSurveyToServer(survey);
        print('✅ Envoi réussi pour le survey ID: $surveyId');
      } else {
        Get.snackbar('Pas de connexion', 'Veuillez réessayer plus tard.');
      }
    } catch (e) {
      print('❌ Erreur lors de l\'envoi du survey ID $surveyId: $e');
      Get.snackbar(
          'Erreur', 'Échec de l\'envoi du survey. Veuillez réessayer.');
    }
  }
}
