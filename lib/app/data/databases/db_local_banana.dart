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
