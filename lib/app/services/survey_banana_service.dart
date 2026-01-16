import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave_center/app/data/databases/env.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:path/path.dart';
import '../data/databases/db_local_banana.dart';
import '../data/models/banana/survey_banana_model.dart';
import '../modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';

/*********************************************************************************** */
//Pas totalement terminé , le lien pour sauvegarder les données aussi la staille des images.
/*********************************************************************************** */
class SurveyBananaServices extends GetxController {
  late dio.Dio dioInstance;
  final DatabaseLocalBanana dbLocal = DatabaseLocalBanana();
  static final RxString userToken = ''.obs;
  final Connectivity connectivity = Connectivity();

  final AddSurveyControllerBanana addSurveyControllerBanana =
      Get.put(AddSurveyControllerBanana());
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

  Future<void> submitSurveyToServer(SurveyBananaModel survey) async {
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
      await addImage('image1', survey.selectedImagePlant1Path);
      await addImage('image2', survey.selectedImagePlant2Path);
      await addImage('image3', survey.selectedImagePlant3Path);
      await addImage('image4', survey.selectedImagePlant4Path);
      await addImage('image5', survey.selectedImagePlant5Path);
      await addImage('image6', survey.selectedImagePlant6Path);
      await addImage('image7', survey.selectedImagePlant7Path);
      await addImage('image8', survey.selectedImagePlant8Path);
      await addImage('image9', survey.selectedImagePlant9Path);
      await addImage('image10', survey.selectedImagePlant10Path);
      await addImage('image11', survey.selectedImagePlant11Path);
      await addImage('image12', survey.selectedImagePlant12Path);
      await addImage('image13', survey.selectedImagePlant13Path);
      await addImage('image14', survey.selectedImagePlant14Path);
      await addImage('image15', survey.selectedImagePlant15Path);
      await addImage('image16', survey.selectedImagePlant16Path);
      await addImage('image17', survey.selectedImagePlant17Path);
      await addImage('image18', survey.selectedImagePlant18Path);
      await addImage('image19', survey.selectedImagePlant19Path);
      await addImage('image20', survey.selectedImagePlant20Path);
      await addImage('image21', survey.selectedImagePlant21Path);
      await addImage('image22', survey.selectedImagePlant22Path);
      await addImage('image23', survey.selectedImagePlant23Path);
      await addImage('image24', survey.selectedImagePlant24Path);
      await addImage('image25', survey.selectedImagePlant25Path);
      await addImage('image26', survey.selectedImagePlant26Path);
      await addImage('image27', survey.selectedImagePlant27Path);
      await addImage('image28', survey.selectedImagePlant28Path);
      await addImage('image29', survey.selectedImagePlant29Path);
      await addImage('image30', survey.selectedImagePlant30Path);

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
      List<SurveyBananaModel> pending = await dbLocal.getSurveys();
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
