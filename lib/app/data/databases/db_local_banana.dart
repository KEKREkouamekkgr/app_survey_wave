import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/banana/survey_banana_model.dart';

class DatabaseLocalBanana {
  static final DatabaseLocalBanana _instance = DatabaseLocalBanana._internal();
  static Database? _database;

  factory DatabaseLocalBanana() => _instance;

  DatabaseLocalBanana._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'wave_center_banana.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );
  }

  void _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE crops(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cropName TEXT NOT NULL
      )
     ''');
    await db.execute('''
      CREATE TABLE diseases(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        diseaseName TEXT NOT NULL,
        crop_id INTEGER,
        FOREIGN KEY (crop_id) REFERENCES crops (id) ON DELETE SET NULL
      )
     ''');
    // Pré-remplir crops
    await db.insert('crops', {'cropName': 'CASSAVA'});
    await db.insert('crops', {'cropName': 'BANANA'});
    // Pré-remplir diseases
    await db.insert('diseases', {'diseaseName': 'CMD/CBSD', 'crop_id': 1});
    await db.insert('diseases', {'diseaseName': 'BBTD', 'crop_id': 2});

    await db.execute('''
    CREATE TABLE banana_surveys(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      isSynced INTEGER DEFAULT 0,
      tmController TEXT,
      lfssController TEXT,
      lfsfController TEXT,
      dciController TEXT,
      fnController TEXT,
      formattedDatePage1 TEXT,
      formattedTime TEXT,
      spaGPSAutoController TEXT,
      latGPSAutoController TEXT,
      longGPSAutoController TEXT,
      altGPSAutoController TEXT,
      accGPSAutoController TEXT,
      selectedOptionNorthSouth TEXT,
      dlaController TEXT,
      selectedOptionEastWest TEXT,
      dloController TEXT,
      selectedInstitution TEXT,
      selectedCountry TEXT,
      selectedRegion TEXT,
      selectedDistrict TEXT,
      locationVillageController TEXT,
      agroZone INTEGER,
      falGPSController TEXT,
      dtslfsController TEXT,
      ncfpslfsController TEXT,
      cropAgeController TEXT,
      interWithinFieldController TEXT,
      cropAroundFieldController TEXT,
      managedUnmanaged INTEGER,
      weediness INTEGER,
      productionType TEXT,
      otherProductionTypeController TEXT,
      afsController TEXT,
      selectedFieldAreaUnit TEXT,
      -- Correction booléens en INTEGER (1 = true, 0 = false)
      isLoading INTEGER,
      imageFarmPath TEXT,
      imageFarmSize TEXT,
      -- Plant1
      totalSuckerNumberPlant1Controller INTEGER,
      surveyedSuckerPlant1Controller INTEGER,
      selectedOptionDiseaseStatePlant1 TEXT,
      no_symptomsPlant1 TEXT,
      bunchingPlant1 TEXT,
      dotDashSymptomsOnLeavesPlant1 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked TEXT,
      selectedOptionSeverityScorePlant1 TEXT,
      selectedOptionVarietyPlant1 TEXT,
      localVarietyOtherPlant1Controller TEXT,
      selectedImagePlant1Path TEXT,
      selectedImagePlant1Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant1 INTEGER,
      numberOfWingedColoniesLeafSheathPlant1 INTEGER,
      numberOfWinglessColoniesNeckPlant1 INTEGER,
      numberOfWingedColoniesNeckPlant1 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant1 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant1 INTEGER,
      selectedOptionCMVPlant1 TEXT,
      selectedOptionBSVPlant1 TEXT,
      selectedOptionBXWPlant1 TEXT,
      selectedOptionSigatokaPlant1 TEXT,
      selectedOptionFusariumWiltPlant1 TEXT,
      sampleCollectedPlant1Controller TEXT,
       -- Plant2
      totalSuckerNumberPlant2Controller INTEGER,
      surveyedSuckerPlant2Controller INTEGER,
      selectedOptionDiseaseStatePlant2 TEXT,
      no_symptomsPlant2 TEXT,
      bunchingPlant2 TEXT,
      dotDashSymptomsOnLeavesPlant2 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked TEXT,
      selectedOptionSeverityScorePlant2 TEXT,
      selectedOptionVarietyPlant2 TEXT,
      localVarietyOtherPlant2Controller TEXT,
      selectedImagePlant2Path TEXT,
      selectedImagePlant2Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant2 INTEGER,
      numberOfWingedColoniesLeafSheathPlant2 INTEGER,
      numberOfWinglessColoniesNeckPlant2 INTEGER,
      numberOfWingedColoniesNeckPlant2 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant2 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant2 INTEGER,
      selectedOptionCMVPlant2 TEXT,
      selectedOptionBSVPlant2 TEXT,
      selectedOptionBXWPlant2 TEXT,
      selectedOptionSigatokaPlant2 TEXT,
      selectedOptionFusariumWiltPlant2 TEXT,
      sampleCollectedPlant2Controller TEXT,
      -- Plant3
      totalSuckerNumberPlant3Controller INTEGER,
      surveyedSuckerPlant3Controller INTEGER,
      selectedOptionDiseaseStatePlant3 TEXT,
      no_symptomsPlant3 TEXT,
      bunchingPlant3 TEXT,
      dotDashSymptomsOnLeavesPlant3 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked TEXT,
      selectedOptionSeverityScorePlant3 TEXT,
      selectedOptionVarietyPlant3 TEXT,
      localVarietyOtherPlant3Controller TEXT,
      selectedImagePlant3Path TEXT,
      selectedImagePlant3Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant3 INTEGER,
      numberOfWingedColoniesLeafSheathPlant3 INTEGER,
      numberOfWinglessColoniesNeckPlant3 INTEGER,
      numberOfWingedColoniesNeckPlant3 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant3 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant3 INTEGER,
      selectedOptionCMVPlant3 TEXT,
      selectedOptionBSVPlant3 TEXT,
      selectedOptionBXWPlant3 TEXT,
      selectedOptionSigatokaPlant3 TEXT,
      selectedOptionFusariumWiltPlant3 TEXT,
      sampleCollectedPlant3Controller TEXT,
      -- Plant4
      totalSuckerNumberPlant4Controller INTEGER,
      surveyedSuckerPlant4Controller INTEGER,
      selectedOptionDiseaseStatePlant4 TEXT,
      no_symptomsPlant4 TEXT,
      bunchingPlant4 TEXT,
      dotDashSymptomsOnLeavesPlant4 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked TEXT,
      selectedOptionSeverityScorePlant4 TEXT,
      selectedOptionVarietyPlant4 TEXT,
      localVarietyOtherPlant4Controller TEXT,
      selectedImagePlant4Path TEXT,
      selectedImagePlant4Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant4 INTEGER,
      numberOfWingedColoniesLeafSheathPlant4 INTEGER,
      numberOfWinglessColoniesNeckPlant4 INTEGER,
      numberOfWingedColoniesNeckPlant4 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant4 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant4 INTEGER,
      selectedOptionCMVPlant4 TEXT,
      selectedOptionBSVPlant4 TEXT,
      selectedOptionBXWPlant4 TEXT,
      selectedOptionSigatokaPlant4 TEXT,
      selectedOptionFusariumWiltPlant4 TEXT,
      sampleCollectedPlant4Controller TEXT,
      -- Plant5
      totalSuckerNumberPlant5Controller INTEGER,
      surveyedSuckerPlant5Controller INTEGER,
      selectedOptionDiseaseStatePlant5 TEXT,
      no_symptomsPlant5 TEXT,
      bunchingPlant5 TEXT,
      dotDashSymptomsOnLeavesPlant5 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked TEXT,
      selectedOptionSeverityScorePlant5 TEXT,
      selectedOptionVarietyPlant5 TEXT,
      localVarietyOtherPlant5Controller TEXT,
      selectedImagePlant5Path TEXT,
      selectedImagePlant5Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant5 INTEGER,
      numberOfWingedColoniesLeafSheathPlant5 INTEGER,
      numberOfWinglessColoniesNeckPlant5 INTEGER,
      numberOfWingedColoniesNeckPlant5 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant5 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant5 INTEGER,
      selectedOptionCMVPlant5 TEXT,
      selectedOptionBSVPlant5 TEXT,
      selectedOptionBXWPlant5 TEXT,
      selectedOptionSigatokaPlant5 TEXT,
      selectedOptionFusariumWiltPlant5 TEXT,
      sampleCollectedPlant5Controller TEXT,

      -- Plant6
      totalSuckerNumberPlant6Controller INTEGER,
      surveyedSuckerPlant6Controller INTEGER,
      selectedOptionDiseaseStatePlant6 TEXT,
      no_symptomsPlant6 TEXT,
      bunchingPlant6 TEXT,
      dotDashSymptomsOnLeavesPlant6 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked TEXT,
      selectedOptionSeverityScorePlant6 TEXT,
      selectedOptionVarietyPlant6 TEXT,
      localVarietyOtherPlant6Controller TEXT,
      selectedImagePlant6Path TEXT,
      selectedImagePlant6Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant6 INTEGER,
      numberOfWingedColoniesLeafSheathPlant6 INTEGER,
      numberOfWinglessColoniesNeckPlant6 INTEGER,
      numberOfWingedColoniesNeckPlant6 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant6 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant6 INTEGER,
      selectedOptionCMVPlant6 TEXT,
      selectedOptionBSVPlant6 TEXT,
      selectedOptionBXWPlant6 TEXT,
      selectedOptionSigatokaPlant6 TEXT,
      selectedOptionFusariumWiltPlant6 TEXT,
      sampleCollectedPlant6Controller TEXT,

      -- Plant7
      totalSuckerNumberPlant7Controller INTEGER,
      surveyedSuckerPlant7Controller INTEGER,
      selectedOptionDiseaseStatePlant7 TEXT,
      no_symptomsPlant7 TEXT,
      bunchingPlant7 TEXT,
      dotDashSymptomsOnLeavesPlant7 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked TEXT,
      selectedOptionSeverityScorePlant7 TEXT,
      selectedOptionVarietyPlant7 TEXT,
      localVarietyOtherPlant7Controller TEXT,
      selectedImagePlant7Path TEXT,
      selectedImagePlant7Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant7 INTEGER,
      numberOfWingedColoniesLeafSheathPlant7 INTEGER,
      numberOfWinglessColoniesNeckPlant7 INTEGER,
      numberOfWingedColoniesNeckPlant7 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant7 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant7 INTEGER,
      selectedOptionCMVPlant7 TEXT,
      selectedOptionBSVPlant7 TEXT,
      selectedOptionBXWPlant7 TEXT,
      selectedOptionSigatokaPlant7 TEXT,
      selectedOptionFusariumWiltPlant7 TEXT,
      sampleCollectedPlant7Controller TEXT,

      -- Plant8
      totalSuckerNumberPlant8Controller INTEGER,
      surveyedSuckerPlant8Controller INTEGER,
      selectedOptionDiseaseStatePlant8 TEXT,
      no_symptomsPlant8 TEXT,
      bunchingPlant8 TEXT,
      dotDashSymptomsOnLeavesPlant8 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked TEXT,
      selectedOptionSeverityScorePlant8 TEXT,
      selectedOptionVarietyPlant8 TEXT,
      localVarietyOtherPlant8Controller TEXT,
      selectedImagePlant8Path TEXT,
      selectedImagePlant8Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant8 INTEGER,
      numberOfWingedColoniesLeafSheathPlant8 INTEGER,
      numberOfWinglessColoniesNeckPlant8 INTEGER,
      numberOfWingedColoniesNeckPlant8 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant8 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant8 INTEGER,
      selectedOptionCMVPlant8 TEXT,
      selectedOptionBSVPlant8 TEXT,
      selectedOptionBXWPlant8 TEXT,
      selectedOptionSigatokaPlant8 TEXT,
      selectedOptionFusariumWiltPlant8 TEXT,
      sampleCollectedPlant8Controller TEXT,

      -- Plant9
      totalSuckerNumberPlant9Controller INTEGER,
      surveyedSuckerPlant9Controller INTEGER,
      selectedOptionDiseaseStatePlant9 TEXT,
      no_symptomsPlant9 TEXT,
      bunchingPlant9 TEXT,
      dotDashSymptomsOnLeavesPlant9 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked TEXT,
      selectedOptionSeverityScorePlant9 TEXT,
      selectedOptionVarietyPlant9 TEXT,
      localVarietyOtherPlant9Controller TEXT,
      selectedImagePlant9Path TEXT,
      selectedImagePlant9Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant9 INTEGER,
      numberOfWingedColoniesLeafSheathPlant9 INTEGER,
      numberOfWinglessColoniesNeckPlant9 INTEGER,
      numberOfWingedColoniesNeckPlant9 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant9 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant9 INTEGER,
      selectedOptionCMVPlant9 TEXT,
      selectedOptionBSVPlant9 TEXT,
      selectedOptionBXWPlant9 TEXT,
      selectedOptionSigatokaPlant9 TEXT,
      selectedOptionFusariumWiltPlant9 TEXT,
      sampleCollectedPlant9Controller TEXT,

      -- Plant10
      totalSuckerNumberPlant10Controller INTEGER,
      surveyedSuckerPlant10Controller INTEGER,
      selectedOptionDiseaseStatePlant10 TEXT,
      no_symptomsPlant10 TEXT,
      bunchingPlant10 TEXT,
      dotDashSymptomsOnLeavesPlant10 TEXT,
      dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked TEXT,
      selectedOptionSeverityScorePlant10 TEXT,
      selectedOptionVarietyPlant10 TEXT,
      localVarietyOtherPlant10Controller TEXT,
      selectedImagePlant10Path TEXT,
      selectedImagePlant10Size TEXT,
      numberOfWinglessColoniesLeafSheathPlant10 INTEGER,
      numberOfWingedColoniesLeafSheathPlant10 INTEGER,
      numberOfWinglessColoniesNeckPlant10 INTEGER,
      numberOfWingedColoniesNeckPlant10 INTEGER,
      numberOfWinglessColoniesBaseOfPseudostemPlant10 INTEGER,
      numberOfWingedColoniesBaseOfPseudostemPlant10 INTEGER,
      selectedOptionCMVPlant10 TEXT,
      selectedOptionBSVPlant10 TEXT,
      selectedOptionBXWPlant10 TEXT,
      selectedOptionSigatokaPlant10 TEXT,
      selectedOptionFusariumWiltPlant10 TEXT,
      sampleCollectedPlant10Controller TEXT,
      
      -- Foreign Keys
      user_id INTEGER,
      crop_id INTEGER,
      disease_id INTEGER, 
      FOREIGN KEY (crop_id) REFERENCES crops (id) ON DELETE SET NULL,
      FOREIGN KEY (disease_id) REFERENCES diseases (id) ON DELETE SET NULL
    )
  ''');
  }

  // Ajouter un survey
  Future<int> insertSurvey(SurveyBananaModel survey) async {
    final db = await database;
    return await db.insert(
      'banana_surveys',
      survey.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Lire tous les surveys
  Future<List<SurveyBananaModel>> getSurveys() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('banana_surveys', orderBy: 'id DESC');

    return List.generate(maps.length, (i) {
      return SurveyBananaModel.fromMap(maps[i]);
    });
  }

  // Récupérer un survey par son ID
  Future<SurveyBananaModel?> getSurveyById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'banana_surveys',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1, // On limite le résultat à 1 seul élément
    );

    if (maps.isNotEmpty) {
      return SurveyBananaModel.fromMap(
          maps.first); // Retourne le premier élément trouvé
    } else {
      return null; // Retourne null si aucun élément trouvé
    }
  }

  Future<int> updateSurvey(SurveyBananaModel survey) async {
    final db = await database;
    if (survey.id == null) {
      print("❌ Erreur : l'ID du survey est null !");
      return -1;
    }
    try {
      return await db.update(
        'banana_surveys',
        survey.toMap(),
        where: 'id = ?',
        whereArgs: [survey.id],
      );
    } catch (e) {
      print("❌ Erreur lors de la mise à jour du survey : $e");
      return -1; // Retourne -1 en cas d'erreur
    }
  }

// Modifier le status après envoi de l'objet.
  Future<int> updateSurveySyncStatus(int id, bool isSynced) async {
    final db = await database;
    try {
      print("✅ Je suis dans la fonction updateSurveySyncStatus");

      final updatedRows = await db.update(
        'banana_surveys',
        {
          'isSynced': isSynced ? 1 : 0,
        },
        where: 'id = ?',
        whereArgs: [id],
      );

      print("🆔 ID à mettre à jour : $id");
      print("🔁 Nouvelle valeur isSynced : ${isSynced ? 1 : 0}");
      // Ajout d'un SELECT pour confirmer la valeur
      final result =
          await db.query('banana_surveys', where: 'id = ?', whereArgs: [id]);
      print("📋 Résultat après update : $result");
      return updatedRows;
    } catch (e) {
      print("❌ Erreur lors de la mise à jour : $e");
      return -1;
    }
  }

  // Supprimer un survey
  Future<int> deleteSurvey(int id) async {
    final db = await database;
    return await db.delete(
      'banana_surveys',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
