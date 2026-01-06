import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/addSurveysBanana/controllers/general_information_banana_controller.dart';

import '../../addSurveysBanana/controllers/survey_general_plant1_banana_controller.dart';

class SingleGeneralInformationBananaController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    loadUserData();
    _loadTmController();
  }

  final GeneralInformationControllerBanana generalInformationControllerBanana =
      Get.put(GeneralInformationControllerBanana());
  final Plant1ControllerBanana plant1ControllerBanana =
      Get.put(Plant1ControllerBanana());

  final TextEditingController userIdController = TextEditingController();
  final TextEditingController tmController = TextEditingController();
  final TextEditingController lfssController = TextEditingController();
  final TextEditingController lfsfController = TextEditingController();
  final TextEditingController dciController = TextEditingController();
  final TextEditingController fnController = TextEditingController();
  final TextEditingController totalSuckerNumberPlant1Controller =
      TextEditingController();
  RxString spaGPSAutoController = "".obs; // Adresse automatique
  RxString latGPSAutoController = ''.obs; // Lat automatique
  RxString longGPSAutoController = ''.obs; // Long automatique
  RxString altGPSAutoController = ''.obs; // Altitude automatique
  RxString accGPSAutoController = ''.obs; //  Précision automatique
  final selectedOptionNorthSouth =
      RxnString(); // Option sélectionnée (nullable)
  final TextEditingController dlaController = TextEditingController();
  final selectedOptionEastWest = RxnString(); // Option sélectionnée (nullable)
  final TextEditingController dloController = TextEditingController();
  //J'ai sauté des champs à partir de state/zone/Province jusqu'à location/village
  final TextEditingController locationVillageController =
      TextEditingController();
  final TextEditingController falGPSController = TextEditingController();
  final TextEditingController dtslfsController = TextEditingController();
  final TextEditingController ncfpslfsController = TextEditingController();
  final TextEditingController cropAgeController = TextEditingController();
  final TextEditingController interWithinFieldController =
      TextEditingController();
  final TextEditingController cropAroundFieldController =
      TextEditingController();

  final TextEditingController afsController = TextEditingController();
  final selectedFieldAreaUnit =
      ''.obs; // Variable observable pour la valeur sélectionnée

  final TextEditingController otherProductionTypeController =
      TextEditingController();
  // Variables observables pour les pays et districts sélectionnés
  var selectedInstitution = RxString('');
  var selectedCountry = RxString('');
  var selectedRegion = RxString('');
  var selectedDistrict = RxString('');
  var selectedImageFarmPath = ''.obs;
  var selectedImageFarmSize = ''.obs;

  //Déclaration des clé Etrangère
  var crop_id = 1.obs;
  var disease_id = 1.obs;
  // var agroZone = 1.obs;
  // var managedUnmanaged = 1.obs;
  // var weediness = 1.obs;
  Rx<int?> agroZone = Rx<int?>(null);
  Rx<int?> managedUnmanaged = Rx<int?>(null);
  Rx<int?> weediness = Rx<int?>(null);

  // final productionType = ''.obs;
  RxString productionType = RxString('');
//Liste des Institutions
  final List<String> institutionList = [
    'Central And West African Virus Epidemiology (WAVE-Center)',
    'Institut National de Recherche Agricole du Bénin (INRAB)',
    'Centre de Recherches Agronomiques de l\'Université de Parakou (CRA-UP)',
    'Institut Togolais de Recherche Agronomique (ITRA)',
    'Centre National de Spécialisation en Agriculture (CNSA)'
  ];

  // Liste des Pays
  final Map<String, List<String>> countryList = {
    'Central And West African Virus Epidemiology (WAVE-Center)': [
      'Bénin',
      'Burkina Faso',
      'Cameroun',
      'Côte d\'Ivoire',
      'Gabon',
      'Ghana',
      'Guinée',
      'Libéria',
      'Nigeria',
      'République Centrafricaine',
      'République Démocratique du Congo (Kinshasa)',
      'République du Congo (Brazzaville)',
      'Sierra Leone',
      'Togo'
    ]
  };

// Liste des pays et leurs RÉGIONS
  final Map<String, List<String>> regionList = {
    'Bénin': [
      'Alibori',
      'Atacora',
      'Atlantique',
      'Borgou',
      'Collines',
      'Couffo',
      'Donga',
      'Littoral',
      'Mono',
      'Oueme',
      'Plateau_Ben',
      'Zou'
    ],
    'Burkina Faso': [
      'Balé',
      'Bam',
      'Banwa',
      'Bazèga',
      'Bougouriba',
      'Boulgou',
      'Boulkiemdé',
      'Comoé',
      'Ganzourgou',
      'Gnagna',
      'Gourma',
      'Houet',
      'Ioba',
      'Kadiogo',
      'Kénédougou',
      'Komandjari',
      'Kompienga',
      'Kossi',
      'Koulpélogo',
      'Kourittenga',
      'Kourwéogo',
      'Léraba',
      'Loroum',
      'Mouhoun',
      'Nahouri',
      'Namentenga',
      'Nayala',
      'Noumbiel',
      'Oubritenga',
      'Oudalan',
      'Passoré',
      'Poni',
      'Sanguié',
      'Sanmatenga',
      'Séno',
      'Sissili',
      'Soum',
      'Sourou',
      'Tapoa',
      'Tuy',
      'Yagha',
      'Yatenga',
      'Ziro',
      'Zondoma',
      'Zoundwéogo'
    ],
    'Cameroun': [
      'Bamboutos',
      'Bénoué',
      'Boumba-et-Ngoko',
      'Boyo',
      'Bui',
      'Central_Camer',
      'Diamaré',
      'Dja-et-Lobo',
      'Djérem',
      'Donga-Mantung',
      'Fako',
      'Faro',
      'Faro-et-Déo',
      'Haut-Nkam',
      'Haut-Nyong',
      'Haute-Sanaga',
      'Hauts-Plateaux',
      'Kadey',
      'Koung-Khi',
      'Kupe-Manenguba',
      'Lebialem',
      'Lekié',
      'Logone-et-Chari',
      'Lom-et-Djérem',
      'Manyu',
      'Mayo-Banyo',
      'Mayo-Danay',
      'Mayo-Kani',
      'Mayo-Louti',
      'Mayo-Rey',
      'Mayo-Sava',
      'Mayo-Tsanaga',
      'Mbam-et-Inoubou',
      'Mbam-et-Kim',
      'Mbéré',
      'Mefou-et-Afamba',
      'Mefou-et-Akono',
      'Meme',
      'Menchum',
      'Menoua',
      'Mezam',
      'Mfoundi',
      'Mifi',
      'Momo',
      'Moungo',
      'Mvila',
      'Ndé',
      'Ndian',
      'Ngo-Ketunjia',
      'Nkam',
      'Noun',
      'Nyong-et-Kellé',
      'Nyong-et-Mfoumou',
      'Nyong-et-So\'o',
      'Océan',
      'Sanaga-Maritime',
      'Vallée-du-Ntem',
      'Vina',
      'Wouri'
    ],
    'Côte d\'Ivoire': [
      'Agneby-Tiassa',
      'Bafing',
      'Bagoue',
      'Belier',
      'Bere',
      'Bounkani',
      'Cavally',
      'District Autonome D\'Abidjan',
      'District Autonome De Yamoussoukro',
      'Folon',
      'Gbeke',
      'Gbokle',
      'Goh',
      'Gontougo',
      'Grands Ponts',
      'Guemon',
      'Hambol',
      'Haut-Sassandra',
      'Iffou',
      'Indenie-Djuablin',
      'Kabadougou',
      'Loh-Djiboua',
      'Marahoue',
      'Me',
      'Moronou',
      'N\'Zi',
      'Nawa',
      'Poro',
      'San Pedro',
      'Sud-Comoe',
      'Tchologo',
      'Tonkpi',
      'Worodougou'
    ],
    'Gabon': [
      'Estuaire',
      'Haut-Ogooue',
      'Moyen-Ogooue',
      'Ngounie',
      'Nyanga',
      'Ogooue-Ivindo',
      'Ogooue-Lolo',
      'Ogooue-Maritime',
      'Woleu-Ntem'
    ],
    'Ghana': [
      'Ahafo',
      'Ashanti',
      'Bono',
      'Bono East',
      'Central_Ghana',
      'Eastern',
      'Greater Accra',
      'Northern',
      'Northern East',
      'Oti',
      'Savannah',
      'Upper East',
      'Upper West',
      'Volta',
      'Western',
      'Western North'
    ],
    'Guinée': [
      'Boke',
      'Conakry',
      'Faranah',
      'Kankan',
      'Kindia',
      'Labe',
      'Mamou',
      'Nzerekore'
    ],
    'Libéria': [
      'Bomi',
      'Bong',
      'Gbarpolu',
      'Grand Bassa',
      'Grand Cape Mount',
      'Grand Gedeh',
      'Grand Kru',
      'Lofa',
      'Margibi',
      'Maryland',
      'Montserrado',
      'Nimba',
      'River Gee',
      'Rivercess',
      'Sinoe'
    ],
    'Nigeria': [
      'Abia',
      'Adamawa',
      'Akwa Ibom',
      'Anambra',
      'Bauchi',
      'Bayelsa',
      'Benue',
      'Borno',
      'Cross River',
      'Delta',
      'Ebonyi',
      'Edo',
      'Ekiti',
      'Enugu',
      'Federal Capital Territory',
      'Gombe',
      'Imo',
      'Jigawa',
      'Kaduna',
      'Kano',
      'Katsina',
      'Kebbi',
      'Kogi',
      'Kwara',
      'Lagos',
      'Nasarawa',
      'Niger',
      'Ogun',
      'Ondo',
      'Osun',
      'Oyo',
      'Plateau_Nig',
      'Rivers',
      'Sokoto',
      'Taraba',
      'Yobe',
      'Zamfara'
    ],
    'République Centrafricaine': [
      'Bamingui-Bangoran',
      'Bangui',
      'Basse-Kotto',
      'Haute-Kotto',
      'Haut-Mbomou',
      'Kémo',
      'Lobaye',
      'Mambéré-Kadéï',
      'Mbomou',
      'Nana-Gribizi',
      'Nana-Mambéré',
      'Ombella M\'Poko',
      'Ouaka',
      'Ouham',
      'Ouham Pendé',
      'Sangha-Mbaéré',
      'Vakaga'
    ],
    'République Démocratique du Congo': [
      'Bas-Uele',
      'Equateur',
      'Haut-Katanga',
      'Haut-Lomami',
      'Haut-Uele',
      'Ituri',
      'Kasaï',
      'Kasaï-Central',
      'Kasaï-Oriental',
      'Kinshasa',
      'Kongo-Central',
      'Kwango',
      'Kwilu',
      'Lomami',
      'Lualaba',
      'Maï-Ndombe',
      'Maniema',
      'Mongala',
      'Nord-Kivu',
      'Nord-Ubangi',
      'Sankuru',
      'Sud-Kivu',
      'Sud-Ubangi',
      'Tanganyika',
      'Tshopo',
      'Tshuapa'
    ],
    'République du Congo': [
      'Bouenza',
      'Brazzaville',
      'Cuvette',
      'Cuvette-Ouest',
      'Kouilou',
      'Lekoumou',
      'Likouala',
      'Niari',
      'Plateaux_Congo',
      'Point-Noire',
      'Pool',
      'Sangha'
    ],
    'Sierra Leone': [
      'Bo',
      'Bombali',
      'Bonthe',
      'Fabala',
      'Kailahun',
      'Kambia',
      'Karene',
      'Kenema',
      'Koinadugu',
      'Kono',
      'Moyamba',
      'Port Loko',
      'Pujehun',
      'Tonkolili',
      'Western Area Rural',
      'Western Area Urban'
    ],
    'Togo': ['Centrale', 'Kara', 'Maritime', 'Plateaux_Togo', 'Savanes']
  };

// Liste des Provinces et leurs Districts
  final Map<String, List<String>> districtList = {
    //benin
    'Alibori': [
      'Banikoara',
      'Gogounou',
      'Kandi',
      'Karimama',
      'Malanville',
      'Segbana'
    ],
    'Atlantique': [
      'Abomey-Calavi',
      'Allada',
      'Kpomasse',
      'Ouidah',
      'So-Ava',
      'Toffo',
      'Tori-Bossito',
      'Ze'
    ],
    'Atacora': [
      'Boukombe',
      'Kerou',
      'Kobli',
      'Kouande',
      'Materi',
      'Natitingou',
      'Pehunco',
      'Tanguieta',
      'Toucountouna'
    ],
    'Borgou': [
      'Bembereke',
      'Kalale',
      'N\'Dali',
      'Nikki',
      'Parakou',
      'Perere',
      'Sinende',
      'Tchaourou'
    ],
    'Collines': [
      'Bante',
      'Dassa-Zoume',
      'Glazoue',
      'Ouesse',
      'Savalou',
      'Save'
    ],
    'Couffo': [
      'Aplahoue',
      'Djakotomey',
      'Dogbo',
      'Klouekanme',
      'Lalo',
      'Toviklin'
    ],
    'Donga': ['Bassila', 'Copargo', 'Djougou', 'Ouake'],
    'Littoral': ['Cotonou'],
    'Mono': ['Athieme', 'Bopa', 'Come', 'Grand-Popo', 'Houeyogbe', 'Lokossa'],
    'Oueme': [
      'Adjarra',
      'Adjohoun',
      'Aguegues',
      'Akpo-Misserete',
      'Avrankou',
      'Bonou',
      'Dangbo',
      'Porto-Novo',
      'Seme-Kpodji'
    ],
    'Plateau_Ben': ['Adja-Ouere', 'Ifangni', 'Ketou', 'Pobe', 'Sakete'],
    'Zou': [
      'Abomey',
      'Agbangnizoun',
      'Bohicon',
      'Cove',
      'Djidja',
      'Ouinhi',
      'Za-Kpota',
      'Zagnanado',
      'Zogbodomey'
    ],

    //Burkina Faso
    'Bam': ['Bourzanga', 'Kongoussi', 'Rollo', 'Samsila', 'Senguenega'],
    'Balé': ['Bagassi', 'Bana', 'Boromo', 'Fara', 'Mafèrè', 'Noudjoudé'],
    'Bamako': ['Koulikoro', 'Diema', 'Mopti', 'Ségou'],
    'Bougouriba': ['Bégoni', 'Diébougou', 'Iôlôniôrô', 'Dolo'],
    'Boulgou': ['Bissiga', 'Bogandé', 'Béguédo', 'Boulsa'],
    'Boulkiemdé': ['Béguédo', 'Bingama', 'Tampougué'],
    'ComoComoéé': ['Niangoloko', 'Tiéfora', 'Moussin', 'Mangodara'],
    'Gnagna': ['Bilanga', 'Bieha', 'Gogo', 'Mali', 'Nagningou'],
    'Kadiogo': ['Ouagadougou', 'Pabré', 'Kombissiri', 'Komsilga', 'Zorgho'],
    'Kénédougou': ['Kangala', 'Morlaba', 'Samôgôgouan', 'Orodara'],
    'Kossi': ['Djibasso', 'Bomborokui', 'Bourasso'],
    'Léraba': ['Dandé', 'Kantchari', 'Ouéléni'],
    'Loroum': ['Bahn', 'Ouindigui', 'Sollé'],
    'Mouhoun': ['Dédougou', 'Ouarkoye', 'Douna', 'Zoungou'],
    'Namentenga': ['Boulsa', 'Bouroum', 'Ziga'],
    'Nahouri': ['Tiébélé', 'Zecco', 'Ziou'],
    'Oudalan': ['Gorom-Gorom', 'Oursi'],
    'Poni': ['Gaoua', 'Loropéni', 'Téo'],
    'Sanmatenga': ['Barsalogho', 'Korsimoro', 'Zongo'],
    'Sanguié': ['Pouni', 'Téhen'],
    'Sissili': ['Bourou', 'Katiola', 'Tidié'],
    'Soum': ['Arbinda', 'Djibo', 'Tougouri'],
    'Tuy': ['Béguédo', 'Dissihn', 'Diègue'],
    'Yatenga': ['Barga', 'Rambo', 'Tangaye', 'Senguènèga'],
    'Zoundwéogo': ['Béré', 'Guéguéré', 'Gogounou'],

    //République Centraficaine
    'Bamingui-Bangoran': [
      'Bamingui',
      'Ndélé',
    ],
    'Bangui': [
      'Bangui',
    ],
    'Basse-Kotto': [
      'Alindao',
      'Kembé',
      'Mingala',
      'Mobaye',
      'Satéma',
      'Zangba',
    ],
    'Haute-Kotto': [
      'Bria',
      'Ouadda',
      'Yalinga',
    ],
    'Haut-Mbomou': [
      'Bambouti',
      'Djéma',
      'Obo',
      'Zémio',
    ],
    'Kémo': [
      'Dékoa',
      'Mala',
      'Ndjoukou',
      'Sibut',
    ],
    'Lobaye': [
      'Boda',
      'Bimbo',
      'Boganda',
      'Boganangone',
      'Mbaïki',
      'Mongoumba',
    ],
    'Mambéré-Kadéï': [
      'Amada-Gaza',
      'Berbérati',
      'Carnot',
      'Dédé-Mokouba',
      'Gamboula',
      'Gadzi',
      'Sosso-Nakombo',
    ],
    'Mbomou': [
      'Bakouma',
      'Bangassou',
      'Gambo',
      'Ouango',
      'Rafai',
    ],
    'Nana-Gribizi': [
      'Kaga-Bandoro',
      'Mbrès',
    ],
    'Nana-Mambéré': [
      'Abba',
      'Baoro',
      'Baboua',
      'Bouar',
    ],
    'Ombella M\'Poko': [
      'Bimbo',
      'Boali',
      'Bogangolo',
      'Bossembélé',
      'Damara',
      'Yaloké',
    ],
    'Ouham': [
      'Batangafo',
      'Bossangoa',
      'Bouca',
      'Kabo',
      'Markounda',
      'Nangha Boguila',
      'Nana-Bakassa',
    ],
    'Ouham Pendé': [
      'Bocaranga',
      'Bozoum',
      'Bossemtélé',
      'Ngaoundaye',
      'Paoua',
    ],
    'Sangha-Mbaéré': [
      'Bayanga',
      'Bambio',
      'Nola',
    ],
    'Ouaka': [
      'Bakala',
      'Bambari',
      'Grimari',
      'Ippy',
      'Kouango',
    ],
    'Vakaga': [
      'Birao',
      'Ouanda-Djallé',
    ],

    //Côte d'Ivoire
    'Agneby-Tiassa': [
      'Agboville',
      'Akoupé',
      'Sikensi',
      'Taabo',
      'Tiassalé',
    ],
    'Bagoue': [
      'Boundiali',
      'Kouto',
      'Tengrela',
    ],
    'Bafing': [
      'Koro',
      'Ouaninou',
      'Touba',
    ],
    'Béler': [
      'Didievi',
      'Djekanou',
      'Tiébissou',
    ],
    'Bere': [
      'Mankono',
      'Kounahiri',
      'Djoékorona',
    ],
    'Cavally': [
      'Bloléquin',
      'Guiglo',
      'Taï',
    ],
    'Comoe': [
      'Tiapoum',
    ],
    'District Autonome D\'Abidjan': [
      'Abidjan',
      'Cocody',
      'Yopougon',
    ],
    'Goh': [
      'Yamoussoukro',
    ],
    'Guemon': [
      'Duékoué',
      'Facobly',
      'Guiglo',
    ],
    'Gbeke': [
      'Botro',
      'Bouaké',
      'Béoumi',
      'Sakassou',
    ],
    'Gontougo': [
      'Bondoukou',
      'Bongouanou',
      'Koun Fao',
      'Sandegue',
      'Tanda',
      'Transua',
    ],
    'Grand-Bassam': [
      'Grand-Bassam',
    ],
    'Grands Ponts': [
      'Dabou',
      'Grand-Lahou',
      'Jacqueville',
    ],
    'Hambol': [
      'Dabakala',
      'Katiola',
      'Niakaramandougou',
    ],
    'Haut-Sassandra': [
      'Daloa',
      'Issia',
      'Vavoua',
    ],
    'Indenie-Djuablin': [
      'Abengourou',
      'Agnibilékrou',
      'Béttié',
    ],
    'Iffou': [
      'Daoukro',
      'M\'Bahiakro',
      'Prikro',
    ],
    'Kabadougou': [
      'Gbeleban',
      'Madinani',
      'Odienne',
      'Samatiguila',
      'Séguélon',
    ],
    'Loh-Djiboua': [
      'Divo',
      'Guitry',
      'Lakota',
      'Sinfra',
    ],
    'Marahoue': [
      'Bouaflé',
      'Bouaké',
      'Divo',
    ],
    'Nawa': [
      'Buyo',
      'Guéyo',
      'Méagui',
      'Soubré',
    ],
    'N\'Zi': [
      'Bocanda',
      'Dimbokro',
      'Kouassi-Kouassikro',
    ],
    'Poro': [
      'Korhogo',
      'M\'Bengué',
      'Sinématiali',
    ],
    'San Pedro': [
      'San Pedro',
      'Tabou',
    ],
    'Sassandra': [
      'Sassandra',
    ],
    'Sikensi': [
      'Sikensi',
    ],
    'Tchologo': [
      'Ferkessédougou',
      'Kong',
      'Ouangolodougou',
    ],
    'Tonpi': [
      'Bingerville',
      'Bloléquin',
      'Sandaou',
    ],

    //Cameroun
    'Bamboutos': [
      'Babadjou',
      'Batcham',
      'Galim',
      'Mbouda',
    ],
    'Bénoué': [
      'Bascheo',
      'Bibemi',
      'Dembo',
      'Demsa',
      'Garoua 1er',
      'Garoua 2e',
      'Garoua 3e',
      'Lagdo',
      'Pitoa',
    ],
    'Boumba-et-Ngoko': [
      'Moloundou',
      'Mokolo',
      'Salapoumbe',
      'Yokadouma',
    ],
    'Boyo': [
      'Bum',
      'Fundong',
      'Njinkom',
      'Tatum',
    ],
    'Central_Camer': [
      'Yaoundé 1er',
      'Yaoundé 2e',
      'Yaoundé 3e',
      'Yaoundé 4e',
      'Yaoundé 5e',
      'Yaoundé 6e',
      'Yaoundé 7e',
    ],
    'Douala': [
      'Douala 1er',
      'Douala 2e',
      'Douala 3e',
      'Douala 4e',
      'Douala 5e',
      'Douala 6e',
    ],
    'Fako': [
      'Buea',
      'Limbe 1st',
      'Limbe 2nd',
      'Limbe 3rd',
      'Muyuka',
      'Tiko',
    ],
    'Kadey': [
      'Bertoua 1er',
      'Bertoua 2e',
      'Betare-Oya',
      'Bikok',
      'Bomba',
      'Dimako',
      'Djoum',
      'Lomie',
      'Messok',
      'Ndelele',
      'Ngoura',
      'Nbang',
      'Ndom',
      'Tchollire',
    ],
    'Lekié': [
      'Batchenga',
      'Ebolowa 1er',
      'Ebolowa 2e',
      'Monatele',
      'Obala',
      'Okola',
      'Saa',
      'Zouele',
    ],
    'Mefou-et-Afamba': [
      'Afanloum',
      'Akono',
      'Assamba',
      'Awae',
      'Bikok',
      'Edzendouan',
      'Esse',
      'Mfou',
      'Nkolafamba',
      'Soa',
    ],
    'Mefou-et-Akono': [
      'Akwa',
      'Ngoumou',
    ],
    'Moungo': [
      'Bamenda',
      'Douala',
      'Edea 1er',
      'Kribi',
    ],
    'Sanaga-Maritime': [
      'Dibamba',
      'Edea 1er',
      'Koung-Khi',
    ],
    'Vina': [
      'Ngaoundere 1er',
      'Ngaoundere 2e',
      'Vina',
    ],

    //République Démocratique du Congo
    'Bas-Uele': [
      'Aba',
      'Aketi',
      'Ango',
      'Bambesa',
      'Bondo',
      'Dingila',
      'Buta',
      'Beni'
    ],
    'Bas-Congo': ['Boma', 'Matadi', 'Moanda'],
    'Ituri': [
      'Ariwara',
      'Bunia',
      'Djugu',
      'Ingbokolo',
      'Irumu',
      'Mahagi',
      'Mambasa',
      'Mongwalu'
    ],
    'Kasaï': ['Dekese', 'Kananga', 'Miabi', 'Mweka'],
    'Kasaï-Central': [
      'Demba',
      'Dibaya',
      'Dibaya-Lubwe',
      'Dimbelenge',
      'Kananga',
      'Kazumba',
      'Luiza'
    ],
    'Kasaï-Oriental': [
      'Kabeya-Kamwanga',
      'Katanda',
      'Katako-Kombe',
      'Lukalaba',
      'Lusambo'
    ],
    'Kinshasa': ['Kinshasa'],
    'Kwilu': [
      'Bagata',
      'Bandundu',
      'Bulungu',
      'Idiofa',
      'Kikwit',
      'Masi-Manimba',
      'Gungu',
      'Mangai'
    ],
    'Kongo-Central': ['Boma', 'Matadi', 'Seke-Banza', 'Songololo', 'Kikwit'],
    'Lualaba': ['Kapanga', 'Kolwezi', 'Lubudi', 'Mutshatsha'],
    'Maniema': [
      'Kalima',
      'Kasongo',
      'Lubutu',
      'Punga',
      'Kasongo-Lunda',
      'Kindu'
    ],
    'Maï-Ndombe': ['Inongo', 'Kiri', 'Mushie', 'Oshwe', 'Yumbi', 'Nioki'],
    'Nord-Kivu': [
      'Beni',
      'Butembo',
      'Goma',
      'Masisi',
      'Oïcha',
      'Nyiragongo',
      'Lubero',
      'Walikale',
      'Rutshuru',
      'Goma'
    ],
    'Sud-Kivu': [
      'Baraka',
      'Bukavu',
      'Fizi',
      'Kabare',
      'Idjwi',
      'Mwenga',
      'Shabunda',
      'Walungu',
      'Uvira'
    ],
    'Tanganyika': ['Kalemie', 'Manono', 'Moba', 'Nyunzu'],
    'Tshopo': [
      'Bafwasende',
      'Banalia',
      'Basoko',
      'Isangi',
      'Kisangani',
      'Opala',
      'Ubundu',
      'Yangambi',
      'Yahuma'
    ],
    'Equateur': [
      'Bikoro',
      'Boende',
      'Bolomba',
      'Ingende',
      'Lukula',
      'Mbandaka',
      'Makanza',
      'Lisala',
      'Lukolela',
      'Bumba'
    ],
    'Sankuru': [
      'Bena-Dibele',
      'Kole',
      'Lodja',
      'Lomela',
      'Lubefu',
      'Lusambo',
      'Tshumbe'
    ],
    'Mongala': ['Bongandanga', 'Bumba', 'Lisala'],
    'Nord-Ubangi': [
      'Bosobolo',
      'Businga',
      'Gbadolite',
      'Mobayi-Mbongo',
      'Yakoma'
    ],
    'Sud-Ubangi': ['Budjala', 'Gemena', 'Gungu', 'Libenge', 'Zongo'],
    'Haut-Uele': [
      'Aba',
      'Faradje',
      'Isiro',
      'Niangara',
      'Wamba',
      'Watsa',
      'Rungu',
      'Dungu'
    ],
    'Haut-Katanga': [
      'Kambove',
      'Kipushi',
      'Lubumbashi',
      'Sakania',
      'Likasi',
      'Mitwaba',
      'Kalemie',
      'Kasenga',
      'Pweto',
      'Kasaji'
    ],
    'Haut-Lomami': [
      'Kabalo',
      'Kabinda',
      'Kamina',
      'Lubao',
      'Lualaba',
      'Bukama'
    ],
    'Lomami': ['Kabinda', 'Lubao', 'Mwene-Ditu', 'Luilu', 'Lomami'],
    'Kwango': ['Feshi', 'Kasongo-Lunda', 'Kenge', 'Popokabaka', 'Kahemba'],

    //Réplublique du Congo-Brazzaville
    'Bouenza': [
      'Boko-Songho',
      'Kingoue',
      'Loudima',
      'Mabombo',
      'Madingou',
      'Mouyondzi',
      'Nkayi',
      'Tsiaki',
      'Yamba'
    ],
    'BrazzavillBrazzavillee': ['Brazzaville'],
    'Cuvette': [
      'Boundji',
      'Cuvette-Ouest',
      'Epena',
      'Kelle',
      'Makoua',
      'Mossaka',
      'Ngoko',
      'Owando',
      'Oyo'
    ],
    'Cuvette-Ouest': ['Etoumbi', 'Ewo', 'Mbomo', 'Okoyo'],
    'Kouilou': [
      'Hinda',
      'Kakameoka',
      'Madingo-Kayes',
      'Mayama',
      'Mvouti',
      'Nzambi',
      'Tchiamba-Nzassi'
    ],
    'Lekoumou': ['Allembe', 'Komono', 'Mayeye', 'Sibiti', 'Zanaga'],
    'Likouala': [
      'Betou',
      'Bouanila',
      'Dongou',
      'Enyelle',
      'Epena',
      'Impfondo',
      'Liranga',
      'Linguenie',
      'Mokeko'
    ],
    'Niari': [
      'Banba',
      'Divenie',
      'Kibangou',
      'Kimba',
      'Kimongo',
      'Kindamba',
      'Kouilou',
      'Londela-Kayes',
      'Louingui',
      'Louvakou',
      'Mayama',
      'Makabana',
      'Makotimpoko',
      'Mbinda',
      'Moungoundou-Nord',
      'Moungoundou-Sud',
      'Moutamba',
      'Nyanga',
      'Yaya',
      'Yamba'
    ],
    'Plateaux_Congo': [
      'Abala',
      'Allembe',
      'Djambala',
      'Gamboma',
      'Kakameoka',
      'Kelle',
      'Kinkala',
      'Lekana',
      'Makoua',
      'Mokeko',
      'Mossaka',
      'Moungoundou-Nord',
      'Moungoundou-Sud',
      'Moutamba',
      'Nyanga',
      'Ollombo',
      'Ongogni',
      'Ouesso',
      'Owando'
    ],
    'Pool': [
      'Boko',
      'Goma-Tsetse',
      'Ignie',
      'Kinkala',
      'Kindamba',
      'Louingui',
      'Loumo',
      'Mayama',
      'Mindouli',
      'Mouyondzi',
      'Ngabe',
      'Pikounda',
      'Sibiti'
    ],
    'Sangha': ['Mokeko', 'Ngbala', 'Pikounda', 'Sembe', 'Souanke'],
    'Point-Noire': ['Point-Noire'],

    //Gabon
    'Estuaire': ['Komo', 'Komo-Mondah', 'Libreville', 'Noya'],
    'Haut-Ogooue': [
      'Bayi-Brikolo',
      'Djoue',
      'Djouori-Agnili',
      'Lebombi-Leyou',
      'Lekabi-Lewolo',
      'Lekoko',
      'Lekoni-Lekori',
      'Ogooue-Letili',
      'Passa',
      'Plateaux',
      'Sebe-Brikolo'
    ],
    'Moyen-Ogooue': ['Abanga-Bigne', 'Ogooue et Lacs'],
    'Ngounie': [
      'Boumi-Louetsi',
      'Dola',
      'Douigni',
      'Doutsila',
      'Douya-Onoye',
      'Louetsi-Bibaka',
      'Louetsi-Wano',
      'Mougalaba',
      'Mougoutsi',
      'Ndolou',
      'Ogoulou',
      'Tsamba-Magotsi'
    ],
    'Nyanga': [
      'Basse-Banio',
      'Douigni',
      'Doutsila',
      'Haute-Banio',
      'Mongo',
      'Mougoutsi'
    ],
    'Ogooue-Ivindo': ['Ivindo', 'Lope', 'Mvoung', 'Zadie'],
    'Ogooue-Lolo': [
      'Lolo-Bouenguidi',
      'Lombo-Bouenguidi',
      'Mouloundou',
      'Offoue-Onoye'
    ],
    'Ogooue-Maritime': ['Bendje', 'Etimboue', 'Ndougou', 'Ndougou'],
    'Woleu-Ntem': ['Haut-Komo', 'Haut-Ntem', 'Ntem', 'Okano', 'Woleu'],
    //Ghana
    'Ahafo': [
      'Asunafo North Municipal',
      'Asunafo South',
      'Asutifi North',
      'Asutifi South',
      'Ahafo Ano North',
      'Ahafo Ano South East',
      'Ahafo Ano South West'
    ],
    'Ashanti': [
      'Adansi Akrofuom',
      'Adansi Asokwa',
      'Adansi North',
      'Adansi South',
      'Afigya Kwabre North',
      'Afigya Kwabre South',
      'Amansie Central',
      'Amansie South',
      'Amansie West',
      'Asante Akim Central Municipal',
      'Asante Akim North',
      'Asante Akim South',
      'Asokore Mampong Municipal',
      'Asokwa Municipal',
      'Atwima Kwanwoma',
      'Atwima Mponua',
      'Atwima Nwabiagya North',
      'Atwima Nwabiagya South',
      'Bekwai Municipal',
      'Bosomtwe',
      'Bosome Freho',
      'Ejisu Municipal',
      'Ejura-Sekyedumase',
      'Juaben Municipal',
      'Kumasi Metropolitan',
      'Kwabre East',
      'Kwadaso Municipal',
      'Mampong Municipal',
      'Offinso Municipal',
      'Offinso North',
      'Oforikrom Municipal',
      'Old Tafo Municipal',
      'Suame Municipal',
      'Sekyere Afram Plains North',
      'Sekyere Central',
      'Sekyere East',
      'Sekyere Kumawu',
      'Sekyere South'
    ],
    'Bono': [
      'Banda',
      'Berekum East Municipal',
      'Berekum West',
      'Dormaa East',
      'Dormaa Municipal',
      'Dormaa West',
      'Jaman North',
      'Jaman South Municipal',
      'Kintampo North Municipal',
      'Kintampo South',
      'Nkoranza North',
      'Nkoranza South',
      'Pru East',
      'Pru West',
      'Techiman Municipal',
      'Techiman North',
      'Tain',
      'Sunyani Municipal',
      'Sunyani West'
    ],
    'Bono East': [
      'Atebubu Amantin',
      'Kintampo North Municipal',
      'Kintampo South',
      'Nkoranza North',
      'Nkoranza South',
      'Pru East',
      'Pru West',
      'Sene East',
      'Sene West',
      'Techiman Municipal',
      'Techiman North'
    ],
    'Central_Ghana': [
      'Abura-Asebu-Kwamankese',
      'Agona East',
      'Agona West Municipal',
      'Ajumako-Enyan-Essiam',
      'Asikuma-Odoben-Brakwa',
      'Assin Fosu',
      'Assin North',
      'Assin South',
      'Awutu Senya',
      'Awutu Senya East',
      'Cape Coast Metropolitan',
      'Effia Kwesimintsim Municipal',
      'Ekumfi',
      'Gomoa Central',
      'Gomoa East',
      'Gomoa West',
      'Komenda-Edina-Eguafo-Abirem Municipal',
      'Mfantseman Municipal',
      'Twifo Atti-Morkwa',
      'Twifo Hemang Lower Denkyira',
      'Upper Denkyira East Municipal',
      'Upper Denkyira West',
      'Weija Gbawe Municipal'
    ],
    'Eastern': [
      'Abuakwa North',
      'Abuakwa South',
      'Achiase',
      'Akwapem North',
      'Akwapem South',
      'Akyem Mansa',
      'Asene Akroso Manso',
      'Asuogyaman',
      'Atiwa East',
      'Atiwa West',
      'Ayensuano',
      'Birim Central Municipal',
      'Birim North',
      'Birim South',
      'Denkyembour',
      'Fanteakwa North',
      'Fanteakwa South',
      'Kwaebibirem',
      'Kwahu Afram Plains North',
      'Kwahu Afram Plains South',
      'Kwahu East',
      'Kwahu South',
      'Kwahu West',
      'Lower Manya',
      'New Juaben North Municipal',
      'New Juaben South Municipal',
      'Nsawam Adoagyiri',
      'Okere',
      'Suhum Municipal',
      'Upper Manya',
      'Upper West Akim',
      'West Akim',
      'Yilo Krobo'
    ],
    'Greater Accra': [
      'Ablekuma Central Municipal',
      'Ablekuma North Municipal',
      'Ablekuma West Municipal',
      'Accra Metropolis',
      'Ada East',
      'Ada West',
      'Adenta Municipal',
      'Ashaiman Municipal',
      'Ayawaso Central Municipal',
      'Ayawaso East Municipal',
      'Ayawaso North Municipal',
      'Ayawaso West',
      'Ga Central Municipal',
      'Ga East',
      'Ga North Municipal',
      'Ga South Municipal',
      'Ga West Municipal',
      'Korle Klottey Municipal',
      'Kpone Katamanso',
      'La-Nkwantanang-Madina',
      'La Dade-Kotopon',
      'Ledzokuku Municipal',
      'Ningo/Prampram',
      'Okaikwei North Municipal',
      'Pusiga',
      'Shai Osudoku',
      'Tema Metropolitan',
      'Tema West Municipal',
      'Weija Gbawe Municipal'
    ],
    'Northern': [
      'Bunkpurugu Nakpanduri',
      'Chereponi',
      'Gushegu',
      'Karaga',
      'Kpandai',
      'Kumbungu',
      'Mion',
      'Nanton',
      'Nanumba North',
      'Nanumba South',
      'Saboba',
      'Sagnerigu',
      'Savelugu',
      'Tolon',
      'Yendi Municipal'
    ],
    'Northern East': [
      'Bunkpurugu Nakpanduri',
      'East Mamprusi',
      'Mamprugu Moagduri',
      'West Mamprusi Municipal',
      'Yunyoo-Nasuan'
    ],
    'Savannah': [
      'Central Gonja',
      'East Gonja Municipal',
      'North Gonja',
      'Sawla-Tuna-Kalba',
      'West Gonja'
    ],
    'Upper East': [
      'Bawku Municipal',
      'Bawku West',
      'Binduri',
      'Bolgatanga Municipal',
      'Bongo',
      'Builsa North',
      'Builsa South',
      'Garu',
      'Kasena Nankana East',
      'Kasena Nankana West',
      'Talensi',
      'Tempane',
      'Tolon'
    ],
    'Upper West': [
      'Daffiama Bussie Issa',
      'Jirapa',
      'Lambussie-Karni',
      'Lawra',
      'Nadowli-Kaleo',
      'Nandom',
      'Sissala East',
      'Sissala West',
      'Wa East',
      'Wa Municipal',
      'Wa West'
    ],
    'Volta': [
      'Adaklu',
      'Afadzato South',
      'Agotime Ziope',
      'Akatsi North',
      'Akatsi South',
      'Anloga',
      'Ho Municipal',
      'Ho West',
      'Hohoe Municipal',
      'Keta Municipal',
      'Ketu North',
      'Ketu South',
      'Kpando Municipal',
      'North Dayi',
      'North Tongu',
      'South Dayi',
      'South Tongu'
    ],
    'Western': [
      'Ahanta West Municipal',
      'Ellembelle',
      'Jomoro',
      'Mpohor',
      'Nzema East',
      'Prestea/Huni Valley',
      'Shama',
      'Tarkwa Nsuaem',
      'Wassa Amenfi Central',
      'Wassa Amenfi East',
      'Wassa Amenfi West',
      'Wassa East'
    ],
    'Western North': [
      'Bia East',
      'Bia West',
      'Bibiani-Anhwiaso-Bekwai Municipal',
      'Bodi',
      'Juaboso',
      'Sefwi-Wiawso',
      'Sefwi Akontombra'
    ],
    'Oti': [
      'Biakoye',
      'Jasikan',
      'Kadjebi',
      'Krachi East Municipal',
      'Krachi Nchumuru',
      'Krachi West',
      'Kpando Municipal',
      'Nkwanta North',
      'Nkwanta South Municipal'
    ],

    //Guinée
    'Boke': [
      'Boffa',
      'Boke',
      'Fria',
      'Gaoual',
      'Koundara',
    ],
    'Conakry': [
      'Conakry',
    ],
    'Faranah': [
      'Dabola',
      'Dinguiraye',
      'Faranah',
      'Kissidougou',
    ],
    'Kindia': [
      'Coyah',
      'Dubreka',
      'Forecariah',
      'Kindia',
      'Telimele',
    ],
    'Kankan': [
      'Kankan',
      'Kerouane',
      'Kouroussa',
      'Mandiana',
      'Siguiri',
    ],
    'Labe': [
      'Koubia',
      'Labe',
      'Lelouma',
      'Mali',
      'Tougue',
    ],
    'Mamou': [
      'Dalaba',
      'Mamou',
      'Pita',
    ],
    'Nzerekore': [
      'Beyla',
      'Gueckedou',
      'Lola',
      'Macenta',
      'Nzerekore',
      'Yomou',
    ],

    // Libéria
    'Bomi': [
      'Dowein',
      'Klay',
      'Senjeh',
      'Suehn Mecca',
    ],
    'Bong': [
      'Boinsen',
      'Fuamah',
      'Jorquelleh',
      'Kokoyah',
      'Kpaai',
      'Panta',
      'Salala',
      'Sanoyeah',
      'Tukpahblee',
      'Yeallequelleh',
      'Zota',
    ],
    'Grand Bassa': [
      'Commonwealth 2',
      'District #1',
      'District #2',
      'District #3',
      'District #4',
      'Neekreen',
      'Owensgrove',
      'St. John River City',
    ],
    'Grand Cape Mount': [
      'Commonwealth',
      'Garwula',
      'Golakonneh',
      'Porkpa',
      'Tewor',
    ],
    'Grand Gedeh': [
      'B\'hai',
      'Cavala',
      'Gbao',
      'Glio-Twarbo',
      'Konobo',
      'Putu',
      'Tchien',
    ],
    'Grand Kru': [
      'Barclayville',
      'Bolee',
      'Bolloh',
      'Buah',
      'Dorbor',
      'Dweh',
      'Felo-Jekwi',
      'Fenetoe',
      'Forpoh',
      'Gee',
      'Grand Cess Wedabo',
      'Kpi',
      'Lower Jloh',
      'Nrokwia-Wesldow',
      'Trenbo',
      'Upper Jloh',
      'Wlogba',
    ],
    'Lofa': [
      'Foya',
      'Kolahun',
      'Quardu Boundi',
      'Salayea',
      'Vahun',
      'Voinjama',
      'Zorzor',
    ],
    'Maryland': [
      'Gwelekpoken',
      'Harper',
      'Karluway #1',
      'Karluway #2',
      'Nyorken',
      'Pleebo/Sodoken',
      'Whojah',
    ],
    'Montserrado': [
      'Careysburg',
      'Commonwealth 1',
      'Greater Monrovia',
      'St. Paul River',
      'Todee',
    ],
    'Nimba': [
      'Buu-Yao',
      'Doe',
      'Garr-Bain',
      'Gbehlay-Geh',
      'Gbi & Doru',
      'Gboe-Ploe',
      'Gbor',
      'Kparblee',
      'Kpayan',
      'Leewehpea-Mahn',
      'Meinpea-Mahn',
      'Nyenawliken',
      'Nyenebo',
      'Sanniquellie Mahn',
      'Twan River',
      'Yarmein',
      'Yarpea Mahn',
      'Yarwein Mehnsonnoh',
      'Zoe-Gbao',
    ],
    'River Gee': [
      'Chedepo',
      'Gbeapo',
      'Karforh',
      'Glaro',
      'Jo River',
      'Nanee',
      'Potupo',
      'Sarbo',
      'Seekon',
      'Tuobo',
    ],
    'Rivercess': [
      'Beawor',
      'Central Rivercess',
      'Doedain',
      'Fen River',
      'Jo River',
      'Norwein',
      'Sam Gbalor',
      'Zarflahn',
    ],
    'Sinoe': [
      'Bodae',
      'Bokon',
      'Butaw',
      'Dugbe River',
      'Greenville',
      'Jaedae',
      'Jeadepo',
      'Juarzon',
      'Kpayan',
      'Kulu Shaw Boe',
      'Plahn Nyarn',
      'Sanquin Dist #1',
      'Sanquin Dist #2',
      'Sanquin Dist #3',
      'Wedjah',
    ],

    // Nigéria
    'Abia': [
      'Aba North',
      'Aba South',
      'Arochukwu',
      'Isiala-Ngwa North',
      'Isiala-Ngwa South',
      'Isu',
      'Isiukwuato',
      'Ohafia',
      'Obi Ngwa'
    ],
    'Adamawa': [
      'Demsa',
      'Fufore',
      'Ganye',
      'Gombi',
      'Guyuk',
      'Jada',
      'Lamurde',
      'Madagali',
      'Mayo-Belwa',
      'Michika',
      'Mubi North',
      'Mubi South',
      'Numan'
    ],
    'Akwa Ibom': [
      'Abak',
      'Akpabuyo',
      'Eket',
      'Esit - Eket',
      'Essien Udim',
      'Etim Ekpo',
      'Etinan',
      'Ibeno',
      'Ibesikpo Asutan',
      'Ikot Abasi',
      'Ikot Ekpene',
      'Ini',
      'Mbo',
      'Mkpat Enin',
      'Nsit Atai',
      'Nsit Ibom',
      'Nsit Ubium',
      'Obot Akara',
      'Onna'
    ],
    'Anambra': [
      'Aguata',
      'Anambra East',
      'Anambra West',
      'Anaocha',
      'Awka North',
      'Awka South',
      'Ayamelum',
      'Dunukofia',
      'Idemili North',
      'Idemili South',
      'Ekwusigo',
      'Ihiala',
      'Igbo-Etiti',
      'Igbo-Eze North',
      'Igbo-Eze South',
      'Njikoka',
      'Nnewi North',
      'Nnewi South',
      'Ogbaru',
      'Onitsha North',
      'Onitsha South'
    ],
    'Bauchi': [
      'Alkaleri',
      'Bauchi',
      'Bogoro',
      'Damban',
      'Dass',
      'Gamawa',
      'Ganjuwa',
      'Kirfi',
      'Misau',
      'Shira',
      'Tafawa Balewa'
    ],
    'Bayelsa': ['Brass', 'Ekeremor', 'Kolokuma/Opokuma', 'Nembe', 'Ogbia'],
    'Benue': [
      'Agatu',
      'Buruku',
      'Gboko',
      'Logo',
      'Makurdi',
      'Obi',
      'Ogbadibo',
      'Oju',
      'Okpokwu',
      'Otukpo'
    ],
    'Borno': [
      'Abadam',
      'Askira/Uba',
      'Bama',
      'Bayo',
      'Biu',
      'Dikwa',
      'Damboa',
      'Gubio',
      'Kala/Balge',
      'Kukawa',
      'Maiduguri',
      'Marte',
      'Mobbar',
      'Monguno',
      'Ngala',
      'Nganzai',
      'Shani'
    ],
    'Cross River': [
      'Abi',
      'Akamkpa',
      'Bakassi',
      'Bekwara',
      'Biase',
      'Boki',
      'Calabar-Municipal',
      'Calabar South',
      'Etung',
      'Ikom',
      'Odukpani',
      'Obubra',
      'Obudu'
    ],
    'Delta': [
      'Aniocha North',
      'Aniocha South',
      'Bomadi',
      'Ethiope East',
      'Ethiope West',
      'Ika North East',
      'Ika South',
      'Isoko North',
      'Isoko South',
      'Ndokwa East',
      'Ndokwa West',
      'Okpe'
    ],
    'Ebonyi': [
      'Abakaliki',
      'Afikpo North',
      'Afikpo South',
      'Ebonyi',
      'Ezza North',
      'Ezza South',
      'Ikwo',
      'Ohaozara',
      'Ohaukwu'
    ],
    'Edo': [
      'Akoko-Edo',
      'Egor',
      'Esan Central',
      'Esan North East',
      'Esan South East',
      'Esan West',
      'Etsako Central',
      'Etsako East',
      'Etsako West',
      'Igueben',
      'Ikpoba-Okha',
      'Oredo'
    ],
    'Ekiti': [
      'Ado Ekiti',
      'Afijio',
      'Ekiti East',
      'Ekiti South West',
      'Ekiti West',
      'Efon',
      'Emure',
      'Ijero',
      'Ikere',
      'Ikole',
      'Ilejemeji',
      'Ilesha East',
      'Ilesha West'
    ],
    'Enugu': [
      'Aninri',
      'Awgu',
      'Ezeagu',
      'Enugu East',
      'Enugu North',
      'Enugu South',
      'Igbo-Etiti',
      'Igbo-Eze North',
      'Igbo-Eze South',
      'Isi-Uzo',
      'Nkanu East',
      'Nkanu West',
      'Nsukka'
    ],
    'Federal Capital Territory': [
      'Abuja Municipal',
      'Bwari',
      'Gwagwalada',
      'Kwali',
      'Uke'
    ],
    'Gombe': [
      'Akko',
      'Balanga',
      'Billiri',
      'Dukku',
      'Funakaye',
      'Ganjuwa',
      'Gombe',
      'Kwami'
    ],
    'Imo': [
      'Aboh-Mbaise',
      'Ahiazu-Mbaise',
      'Ehime-Mbano',
      'Ezinihitte',
      'Ideato North',
      'Ideato South',
      'Ihitte/Uboma',
      'Isiala Mbano',
      'Mbaitoli',
      'Mbaise',
      'Ngor-Okpala',
      'Njaba',
      'Nkwerre',
      'Obowo',
      'Oguta'
    ],
    'Jigawa': [
      'Auyo',
      'Babura',
      'Birni Kudu',
      'Birnin Kudu',
      'Birnin Magaji',
      'Dutse',
      'Gagarawa',
      'Gumel',
      'Hadejia',
      'Kafin Hausa',
      'Kazaure',
      'Kiri Kasamma',
      'Kumbotso',
      'Kuyambana',
      'Miga'
    ],
    'Kaduna': [
      'Jaba',
      'Kachia',
      'Kaduna North',
      'Kaduna South',
      'Kagarko',
      'Kaura',
      'Kaura Namoda',
      'Kauru',
      'Lere',
      'Makarfi',
      'Sabon Gari',
      'Sanga'
    ],
    'Kano': [
      'Ajingi',
      'Bagwai',
      'Bichi',
      'Dala',
      'Dawakin Kudu',
      'Dawakin Tofa',
      'Fagge',
      'Gabasawa',
      'Gezawa',
      'Gwarzo',
      'Gwale',
      'Kano Municipal',
      'Katsina',
      'Kiru',
      'Kumbotso',
      'Madobi',
      'Makoda',
      'Minjibir',
      'Nasarawa',
      'Rimin Gado'
    ],
    'Katsina': [
      'Bakori',
      'Batagarawa',
      'Batsari',
      'Dutsin-Ma',
      'Faskari',
      'Funtua',
      'Ingwai',
      'Jibia',
      'Kaita',
      'Kankara',
      'Katsina',
      'Kurfi',
      'Malamfashi',
      'Musawa'
    ],
    'Kebbi': [
      'Aleiro',
      'Bagudo',
      'Birnin Kebbi',
      'Danko/Wasagu',
      'Gwandu',
      'Jega',
      'Kabo',
      'Kebbe',
      'Kalgo',
      'Maiyama',
      'Sakaba'
    ],
    'Kogi': [
      'Adavi',
      'Ajaokuta',
      'Bassa',
      'Dekina',
      'Ibaji',
      'Idah',
      'Igalamela-Odolu',
      'Ijumu',
      'Kabba/Bunu',
      'Kogi',
      'Lokoja',
      'Ofu',
      'Okene'
    ],
    'Kwara': [
      'Asa',
      'Edu',
      'Ekiti',
      'Ilorin East',
      'Ilorin South',
      'Ilorin West',
      'Isin',
      'Kaiama',
      'Moro',
      'Offa',
      'Oke-Ero',
      'Oyun'
    ],
    'Lagos': [
      'Agege',
      'Alimosho',
      'Amuwo-Odofin',
      'Apapa',
      'Badagry',
      'Epe',
      'Ifako-Ijaye',
      'Ikeja',
      'Ikorodu',
      'Kosofe',
      'Lagos Island',
      'Lagos Mainland',
      'Mushin',
      'Ojo',
      'Shomolu'
    ],
    'Nasarawa': [
      'Awe',
      'Doma',
      'Keffi',
      'Kokona',
      'Lafia',
      'Nasarawa',
      'Nasarawa-Eggon',
      'Toto'
    ],
    'Niger': [
      'Agaie',
      'Bida',
      'Chanchaga',
      'Edati',
      'Gurara',
      'Kontagora',
      'Lavun',
      'Lapai',
      'Mariga',
      'Mokwa',
      'Rafi',
      'Shiroro',
      'Tafa'
    ],
    'Ogun': [
      'Abeokuta North',
      'Abeokuta South',
      'Ado-Odo/Ota',
      'Egbado North',
      'Egbado South',
      'Imeko-Afon',
      'Ipokia',
      'Obafemi-Owode',
      'Odeda',
      'Odogbolu',
      'Ogun Waterside',
      'Remo North',
      'Shagamu'
    ],
    'Ondo': [
      'Akoko North East',
      'Akoko North West',
      'Akoko South East',
      'Akoko South West',
      'Akure North',
      'Akure South',
      'Ese-Odo',
      'Idanre',
      'Ifedore',
      'Ilaje',
      'Ile-Oluji/Oke-Igbo',
      'Irele',
      'Odigbo',
      'Ose',
      'Owo'
    ],
    'Osun': [
      'Aiyedire',
      'Atakunmosa East',
      'Atakunmosa West',
      'Boluwaduro',
      'Boripe',
      'Ede North',
      'Ede South',
      'Ife Central',
      'Ife East',
      'Ife North',
      'Ife South',
      'Ilesa East',
      'Ilesa West',
      'Irepodun',
      'Iwo',
      'Olorunda'
    ],
    'Oyo': [
      'Akinyele',
      'Atiba',
      'Atisbo',
      'Egbeda',
      'Ibadan North',
      'Ibadan North East',
      'Ibadan North West',
      'Ibadan South East',
      'Ibadan South West',
      'Ibarapa Central',
      'Ibarapa East',
      'Ibarapa North',
      'Ido',
      'Irepo',
      'Isingbo',
      'Itesiwaju',
      'Ogbomoso North'
    ],
    'Plateau_Nig': [
      'Bokkos',
      'Jos East',
      'Jos North',
      'Jos South',
      'Kanam',
      'Langtang North',
      'Langtang South',
      'Mangu',
      'Pankshin',
      'Qua\'an Pan',
      'Riyom',
      'Shendam'
    ],
    'Rivers': [
      'Abua/Odual',
      'Ahoada East',
      'Ahoada West',
      'Akuku-Toru',
      'Andoni',
      'Bonny',
      'Degema',
      'Emohua',
      'Eleme',
      'Gokana',
      'Ikwerre',
      'Khana',
      'Obio-Akpor',
      'Ogu/Bolo',
      'Ogba/Egbema/Ndoni',
      'Onelga',
      'Port Harcourt',
      'Tai'
    ],
    'Sokoto': [
      'Binji',
      'Bodinga',
      'Dange/Shuni',
      'Gada',
      'Goronyo',
      'Gudu',
      'Illela',
      'Kebbe',
      'Kware',
      'Rabah',
      'Sabon Birni',
      'Shagari',
      'Silame',
      'Sokoto North',
      'Sokoto South',
      'Tambuwal',
      'Tangaza',
      'Tureta'
    ],
    'Taraba': [
      'Ardo-Kola',
      'Bali',
      'Donga',
      'Gashaka',
      'Gassol',
      'Ibi',
      'Jalingo',
      'Karim Lamido',
      'Kassina-Ala',
      'Kurmi',
      'Lau',
      'Sardauna',
      'Takum',
      'Ussa',
      'Wukari'
    ],
    'Yobe': [
      'Bade',
      'Bursari',
      'Damaturu',
      'Fika',
      'Fune',
      'Geidam',
      'Gujba',
      'Gulani',
      'Jakusko',
      'Karasuwa',
      'Nangere',
      'Nguru',
      'Potiskum',
      'Tarmuwa',
      'Yunusari'
    ],
    'Zamfara': [
      'Anka',
      'Bakura',
      'Birnin Magaji',
      'Bukkuyum',
      'Maradun',
      'Maru',
      'Shinkafi',
      'Talata Mafara',
      'Tsafe',
      'Zamfara'
    ],

//Sierra Léonne
    'Bo': [
      'Bagbo',
      'Bagbwe(Bagbe)',
      'Boama',
      'Bumpe Ngao',
      'Gbo',
      'Jaiama Bongor',
      'Kakua',
      'Komboya',
      'Lugbu',
      'Niawa Lenga',
      'Selenga',
      'Tikonko',
      'Valunia',
      'Wonde',
      'Bo Town'
    ],
    'Bombali': [
      'Biriwa',
      'Bombali Sebora',
      'Gbanti Kamarank',
      'Gbendembu Ngowa',
      'Magbaimba Ndorh',
      'Makari Gbanti',
      'Paki Masabong',
      'Safroko Limba',
      'Makeni Town'
    ],
    'Bonthe': [
      'Bendu-Cha',
      'Bum',
      'Dema',
      'Imperri',
      'Jong',
      'Kpanda Kemo',
      'Kwamebai Krim',
      'Nongoba Bullom',
      'Sittia',
      'Sogbeni',
      'Yawbeko',
      'Bonthe Urban'
    ],
    'Fabala': ['Dembelia - Sink', 'Folosaba Dembel', 'Mongo', 'Neya', 'Sulima'],
    'Kenema': [
      'Dama',
      'Dodo',
      'Gaura',
      'Gorama Mende',
      'Kandu Leppiama',
      'Koya',
      'Langrama',
      'Lower Bambara',
      'Malegohun',
      'Niawa',
      'Nomo',
      'Nongowa',
      'Simbaru',
      'Small Bo',
      'Tunkia',
      'Wandor',
      'Kenema Town'
    ],
    'Koinadugu': [
      'Diang',
      'Kasunko',
      'Nieni',
      'Sengbe',
      'Wara Wara Bafod',
      'Wara Wara Yagal'
    ],
    'Kono': [
      'Fiama',
      'Gbane',
      'Gbane Kandor',
      'Gbense',
      'Gorama Kono',
      'Kamara',
      'Lei',
      'Mafindor',
      'Nimikoro',
      'Nimiyama',
      'Sandor',
      'Soa',
      'Tankoro',
      'Toli',
      'Koidu Town'
    ],
    'Karene': [
      'Buya Romende',
      'Dibia',
      'Sanda Magbolont',
      'Libeisaygahun',
      'Sanda Loko',
      'Sanda Tendaran',
      'Sella Limba',
      'Tambakha'
    ],
    'Kambia': [
      'Bramaia',
      'Gbinle Dixing',
      'Magbema',
      'Mambolo',
      'Masungbala',
      'Samu',
      'Tonko Limba'
    ],
    'Kailahun': [
      'Dea',
      'Jawie',
      'Kissi Kama',
      'Kissi Teng',
      'Kissi Tongi',
      'Kpeje Bongre',
      'Kpeje West',
      'Luawa',
      'Malema',
      'Mandu',
      'Njaluahun',
      'Penguia',
      'Upper Bambara',
      'Yawei'
    ],
    'Moyamba': [
      'Bagruwa',
      'Bumpeh',
      'Dasse',
      'Fakunya',
      'Kagboro',
      'Kaiyamba',
      'Kamajei',
      'Kongbora',
      'Kori',
      'Kowa',
      'Lower Banta',
      'Ribbi',
      'Timdale',
      'Upper Banta'
    ],
    'Port Loko': [
      'Bureh Kasseh Ma',
      'Kaffu Bullom',
      'Koya',
      'Lokomasama',
      'Maforki',
      'Marampa',
      'Masimera',
      'TMS'
    ],
    'Pujehun': [
      'Barri',
      'Galliness Perri',
      'Kpaka',
      'Panga Kabonde',
      'Makpele',
      'Malen',
      'Mono Sakrim',
      'Panga krim',
      'Pejeh(Futa peje',
      'Soro Gbema',
      'Sowa',
      'Yakemu Kpukumu'
    ],
    'Tonkolili': [
      'Gbonkolenken',
      'Kafe Simiria',
      'Kalansogoia',
      'Kholifa Mabang',
      'Kholifa Rowala',
      'Kunike Barina',
      'Kunike',
      'Malal Mara',
      'Sambaya',
      'Tane',
      'Yoni'
    ],
    'Western Area Urban': [
      'Central I',
      'Central II',
      'East I',
      'East II',
      'East III',
      'West I',
      'West II',
      'West III',
      'Tasso Island'
    ],
    'Western Area Rural': ['Mountain Rural', 'Waterloo Rural', 'York Rural'],

//TOGO
    'Centrale': ['Blitta', 'Plaine du Mo', 'Sotouboua', 'Tchamba', 'Tchaoudjo'],
    'Kara': [
      'Assoli',
      'Bassar',
      'Binah',
      'Dankpen',
      'Doufelgou',
      'Keran',
      'Kozah'
    ],
    'Maritime': [
      'Agoe-Nyive',
      'Ave',
      'Bas-Mono',
      'Golfe',
      'Lacs',
      'Lome Commune',
      'Vo',
      'Yoto',
      'Zio'
    ],
    'Plateaux_Togo': [
      'Agou',
      'Akebou',
      'Amou',
      'Anie',
      'Danyi',
      'Est-Mono',
      'Haho',
      'Kloto',
      'Kpele',
      'Moyen-Mono',
      'Ogou',
      'Wawa'
    ],
    'Savanes': [
      'Cinkasse',
      'Kpendjal',
      'Naki-Ouest',
      'Oti',
      'Oti-Sud',
      'Tandjoare',
      'Tone'
    ]
  };

  // Méthode pour réinitialiser la Région
  // void resetInstitutionCountries() {
  //   selectedCountry.value = '';
  //   selectedInstitution.value = '';
  // }

  // Méthode pour réinitialiser la Région
  void resetRegionDistrict() {
    selectedRegion.value = '';
    selectedDistrict.value = '';
  }

  // Méthode pour réinitialiser le district
  void resetDistrict() {
    selectedDistrict.value = '';
  }

  var isLoading = false.obs;

  void selectAgroZone(int choice) {
    agroZone.value = choice;
  }

  void selectManagedUnmanaged(int choice) {
    managedUnmanaged.value = choice;
  }

  void selectWeediness(int choice) {
    weediness.value = choice;
  }

  void selectProductionType(String choice) {
    productionType.value = choice;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final userName = prefs.getString('user_name') ?? '';
    final surname = prefs.getString('surname') ?? '';
    final userId = prefs.getInt('user_id')?.toString() ?? '';
    lfssController.text = userName;
    lfsfController.text = surname;
    userIdController.text = userId;
    print('Text: ${userIdController.text} et value: ${userIdController.value}');
  }

  // Page 1
  // Variable observable pour stocker la date sélectionnée
  var selectedDatePage1 = DateTime.now().obs;
  // Méthode pour mettre à jour la date sélectionnée
  void updateDatePage1(DateTime date) {
    selectedDatePage1.value = date;
  }

  // Formater la date pour l'affichage
  String get formattedDatePage1 =>
      DateFormat('dd/MM/yyyy').format(selectedDatePage1.value);

  var number = ''.obs;
  // Méthode pour mettre à jour le nombre saisi
  void updateNumber(String value) {
    number.value = value;
  }

  // Variable observable pour stocker l'heure sélectionnée
  var selectedTimePage1 = TimeOfDay.now().obs;
  // Méthode pour mettre à jour l'heure sélectionnée
  void updateTime(TimeOfDay time) {
    selectedTimePage1.value = time;
  }

  // Formater l'heure pour l'affichage
  String get formattedTime => selectedTimePage1.value.format(Get.context!);

  // Méthode pour changer la valeur sélectionnée
  void selectOptionNorthSouth(String value) {
    selectedOptionNorthSouth.value = value;
  }

  void selectOptionEastWest(String value) {
    selectedOptionEastWest.value = value;
  }

  void selectFieldAreaUnit(String unit) {
    selectedFieldAreaUnit.value = unit;
  }

  Future<void> getPlacemarks(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        spaGPSAutoController.value =
            '${place.street}, ${place.locality}, ${place.country}';
      } else {
        spaGPSAutoController.value = 'Adresse non trouvée';
      }
    } catch (e) {
      spaGPSAutoController.value = 'Erreur lors de la localisation';
    }
  }

  // Méthode pour gérer les permissions et récupérer la localisation
  Future<void> getCurrentLocation() async {
    isLoading.value = true;

    try {
      // Vérifie si les services de localisation sont activés
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar(
          'Service GPS désactivé',
          'Veuillez activer le GPS sur votre appareil.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Vérifie la permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar(
              'Permission refusée', 'Localisation refusée par l\'utilisateur.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          'Permission bloquée',
          'Accès à la localisation refusé de façon permanente.',
        );
        return;
      }

      // Récupération avec timeout
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(const Duration(seconds: 15), onTimeout: () {
        throw TimeoutException("Le GPS met trop de temps à répondre.");
      });

      latGPSAutoController.value = "${position.latitude.toStringAsFixed(6)} °";
      longGPSAutoController.value =
          "${position.longitude.toStringAsFixed(6)} °";
      altGPSAutoController.value = "${position.altitude.toStringAsFixed(2)} m";
      accGPSAutoController.value = "${position.accuracy.toStringAsFixed(2)} m";
      await getPlacemarks(position.latitude, position.longitude);
    } on TimeoutException catch (_) {
      Get.snackbar("Timeout", "Le GPS met trop de temps à répondre.");
    } catch (e) {
      Get.snackbar("Erreur", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadTmController() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final savedValue = prefs.getString('tmController');

    if (savedValue != null && savedValue.isNotEmpty) {
      tmController.text =
          savedValue; // Remplit automatiquement si déjà existant
    }
  }

  Future<void> saveTmController() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('tmController', tmController.text);
  }
}
