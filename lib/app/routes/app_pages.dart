import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/views/items_crops_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/surveys_banana_modules/addSurveysBanana/bindings/add_surveys_banana_binding.dart';
import '../modules/surveys_banana_modules/addSurveysBanana/views/add_surveys_banana_view.dart';
import '../modules/surveys_banana_modules/editSurveysBanana/bindings/edit_surveys_banana_binding.dart';
import '../modules/surveys_banana_modules/editSurveysBanana/views/edit_surveys_banana_view.dart';
import '../modules/surveys_banana_modules/gestionSurveysBanana/bindings/gestion_surveys_banana_binding.dart';
import '../modules/surveys_banana_modules/gestionSurveysBanana/views/gestion_surveys_banana_drafts_view.dart';
import '../modules/surveys_banana_modules/protocol_bbtd/bindings/protocol_bbtd_binding.dart';
import '../modules/surveys_banana_modules/protocol_bbtd/views/protocol_bbtd_view.dart';
import '../modules/surveys_banana_modules/singleViewGestionSurveysBanana/bindings/single_view_gestion_surveys_banana_binding.dart';
import '../modules/surveys_banana_modules/singleViewGestionSurveysBanana/views/single_view_gestion_surveys_banana_view.dart';
import '../modules/surveys_cassava_modules/addSurveysCassava/bindings/survey_binding.dart';
import '../modules/surveys_cassava_modules/addSurveysCassava/views/survey_cassava_view.dart';
import '../modules/surveys_cassava_modules/editSurveysCassava/bindings/edit_survey_binding.dart';
import '../modules/surveys_cassava_modules/editSurveysCassava/views/edit_survey_view.dart';
import '../modules/surveys_cassava_modules/gestionSurveysCassava/bindings/gestion_surveys_drafts_binding.dart';
import '../modules/surveys_cassava_modules/gestionSurveysCassava/bindings/gestion_surveys_online_binding.dart';
import '../modules/surveys_cassava_modules/gestionSurveysCassava/views/gestion_surveys_drafts_view.dart';
import '../modules/surveys_cassava_modules/gestionSurveysCassava/views/gestion_surveys_online_view.dart';
import '../modules/surveys_cassava_modules/protocol_cmd_cbsd/bindings/protocol_cmd_cbsd_binding.dart';
import '../modules/surveys_cassava_modules/protocol_cmd_cbsd/views/protocol_cmd_cbsd_view.dart';
import '../modules/surveys_cassava_modules/singleViewGestionSurveysCassava/bindings/single_view_gestion_surveys_binding.dart';
import '../modules/surveys_cassava_modules/singleViewGestionSurveysCassava/views/single_view_gestion_surveys_view.dart';
import '../utils/splashScreen.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  // static const INITIAL = Routes.HOME;
  static const INITIAL = Routes.SPLASHSCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.ITEMS_SURVEYS,
      page: () => ItemsCropsView(),
    ),
    GetPage(
      name: _Paths.SURVEY,
      page: () => const SurveyView(),
      binding: SurveyBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SPLASHSCREEN,
      page: () => MyCustomSplashScreen(),
    ),
    GetPage(
      name: _Paths.GESTION_SURVEYS,
      page: () => GestionSurveysDraftsView(),
      binding: GestionSurveysDraftsBinding(),
    ),
    GetPage(
      name: _Paths.GESTION_SURVEYS,
      page: () => GestionSurveysOnlineView(),
      binding: GestionSurveysOnlineBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_SURVEY,
      page: () => const EditSurveyView(),
      binding: EditSurveyBinding(),
    ),
    GetPage(
      name: _Paths.SINGLE_VIEW_GESTION_SURVEYS,
      page: () => const SingleViewGestionSurveysView(),
      binding: SingleViewGestionSurveysBinding(),
    ),
    GetPage(
      name: _Paths.PROTOCOL_CMD_CBSD,
      page: () => const ProtocolCmdCbsdView(),
      binding: ProtocolCmdCbsdBinding(),
    ),
    GetPage(
      name: _Paths.ADD_SURVEYS_BANANA,
      page: () => const AddSurveysBananaView(),
      binding: AddSurveysBananaBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_SURVEYS_BANANA,
      page: () => const EditSurveysBananaView(),
      binding: EditSurveysBananaBinding(),
    ),
    GetPage(
      name: _Paths.GESTION_SURVEYS_BANANA,
      page: () => GestionSurveysBananaView(),
      binding: GestionSurveysBananaBinding(),
    ),
    GetPage(
      name: _Paths.PROTOCOL_BBTD,
      page: () => const ProtocolBbtdView(),
      binding: ProtocolBbtdBinding(),
    ),
    GetPage(
      name: _Paths.SINGLE_VIEW_GESTION_SURVEYS_BANANA,
      page: () => const SingleViewGestionSurveysBananaView(),
      binding: SingleViewGestionSurveysBananaBinding(),
    ),
  ];
}
