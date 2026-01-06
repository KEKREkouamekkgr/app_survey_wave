import 'package:get/get.dart';

class LanguageTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'fr_FR': {
          // Enquête de Manioc
          'onBoarding_desc1':
              'Faites rapidement vos enquêtes grâce aux outils de collecte de données.',
          'onBoarding_title2': 'Suivi intelligent de vos plantes.',
          'onBoarding_desc2':
              'Scannez les étiquettes ou entrez les détails de vos plantes pour suivre leur santé.',
          'onBoarding_title3': 'Gardez un œil sur la santé de vos cultures',
          'onBoarding_desc3':
              """Suivez l’évolution de vos cultures en temps réel grâce au scan d’étiquettes ou à la saisie des informations.
          Anticipez les problèmes, optimisez vos soins et assurez une meilleure productivité.""",
          'onBoarding_title4':
              """Diagnostic précis des maladies et anomalies""",
          'onBoarding_desc4':
              """ Prenez une photo ou scannez et identifiez les maladies pour trouver les meilleurs traitements. """,
          'onBoarding_title5':
              'Éradiquer les maladies pour des cultures saines',
          'onBoarding_desc5':
              """ Protégez vos plantes contre les maladies comme la mosaïque du manioc grâce à un suivi précoce, un diagnostic précis et des solutions adaptées.
           Détectez les symptômes rapidement, appliquez de bonnes pratiques agricoles et améliorez la résilience de vos cultures. """,
          'sign_in': 'Se connecter',
          'fill_all_fields': 'Veuillez remplir tous les champs.',
          'enter_valid_email': 'Veuillez entrer un email valide.',
          'least_mdp': 'Le mot de passe doit contenir au moins 6 caractères.',
          'logged_in': 'Vous êtes connecté avec succès 🙌',
          'read_pro': 'Lire le protocole',
          'language': 'Français',
          'previous': 'Précédent',
          'next': 'Suivant',
          'pass': 'Passer',
          'send': 'Soumettre',
          'logout': 'Se déconnecter',
          'mpd': 'Mot de passe',
          'survey_guinee_page1': 'Information Générale du champ',
          'tm': 'Titre de l\'enquête',
          'field_empty': 'Le champ ne peut pas être vide',
          'field_invalid': 'Entrez un valide sans @, ., [ ou ]',
          'field_surname': 'Nom du responsable du champ',
          'lead_field_surname_hint':
              'Nom de la personne remplissant le formulaire',
          'lead_field_forename': 'Prénom du responsable du champ',
          'lead_field_forename_hint':
              'Prénom de la personne remplissant le formulaire',
          'field_number': 'Numéro du champ',
          'field_number_hint': 'Saisissez le même ID de champ que dans iForm',
          'date_of_survey': 'Date de l\'enquête',
          'date_of_survey_hint': 'Sélectionnez une date',
          'time_of_survey': 'Heure de l\'enquête',
          'time_of_survey_hint': 'Sélectionnez une heure',
          'surveyor_comments_hint':
              'Commentaires de l\'enquêteur (ex. : pluie récente, densité de plantation)',
          'surveyor_comments': 'Commentaires sur l\'enquête',
          'gps_coordinates_title': 'Coordonnées GPS automatiques',
          'gps_coordinates_desc':
              'Collectez les coordonnées GPS avec votre appareil',
          'get_current_location': 'Obtenir la position actuelle',
          'place_or_address': 'Lieu ou adresse',
          'search_for_place_or_address':
              'Recherche d\'un lieu ou d\'une adresse',
          'fp': "Mot de passe oublié ?",
          'enroll': 'Créer un nouveau compte',
          'latitude': 'Latitude (x.y °)',
          'longitude': 'Longitude (x.y °)',
          'manual_coordinates': 'Coordonnées manuelles',
          'latitude_hemisphere': 'Hémisphère de latitude',
          'north': 'Nord (N)',
          'south': 'Sud (S)',
          'degrees_latitude': 'Degrés - latitude',
          'degrees_latitude_hint': 'Degrés décimaux',
          'longitude_hemisphere': 'Hémisphère de longitude',
          'west': 'Ouest (O)',
          'east': 'Est (E)',
          'degrees_longitude': 'Degrés - longitude',
          'degrees_longitude_hint': 'Degrés décimaux',
          'automatic_gps_coordinates': 'Coordonnées GPS automatiques',
          'automatic_gps_collect':
              'Collectez les coordonnées GPS avec votre appareil',
          'manual_gps_coordinates': 'Coordonnées GPS manuelles',
          'field_level_data_collection':
              'Collecte de données au niveau du champ',
          'sui': 'Sélectionnez une Institution',
          'sup': 'Sélectionnez un pays',
          'state_zone_province': 'État / Zone / Province',
          'district': 'District',
          'location_village_name': 'Localisation / Nom du village',
          'field_altitude': 'Altitude du champ (m)',
          'distance_traveled':
              'Distance parcourue depuis la dernière enquête de champ (km)',
          'number_of_cassava_fields':
              'Nombre de champs de manioc traversés depuis la dernière enquête',
          'crop_information': 'Informations sur la culture',
          'crop_age_months': 'Âge de la culture (mois)',
          'number_of_months': 'Nombre de mois',
          'list_up_to_three_of_most_dominant_cultivars':
              'Énumérez jusqu\'à trois des cultivars les plus dominants par ordre du plus commun au moins commun. S\'il y a moins de trois cultivars ou si vous ne connaissez pas les noms, laissez les cases vides.',
          'dominant_cultivar': 'Cultivar dominant',
          'second_cultivar': 'Deuxième cultivar',
          'third_cultivar': 'Troisième cultivar',
          'number_of_varieties': 'Nombre de variétés',
          'approximate_field_size': 'Taille approximative du champ',
          'field_area_unit': 'Unité de surface du champ',
          'hectares': 'Hectares',
          'acres': 'Acres',
          'square_meters': 'Mètres carrés',
          'field_planting_type': 'Type de plantation du champ',
          'monoculture': 'Monoculture',
          'intercropped': 'Intercalé',
          'name_of_intercrop': 'Nom de l’interculture dans le champ',
          'plant1_page2': 'Plante 1 ',
          'plant2_page3': 'Plante 2 ',
          'plant3_page4': 'Plante 3',
          'plant4_page5': 'Plante 4 ',
          'plant5_page6': 'Plante 5 ',
          'plant6_page7': 'Plante 6 ',
          'plant7_page8': 'Plante 7 ',
          'plant8_page9': 'Plante 8 ',
          'plant9_page10': 'Plante 9 ',
          'plant10_page11': 'Plante 10 ',
          'plant11_page12': 'Plante 11 ',
          'plant12_page13': 'Plante 12 ',
          'plant13_page14': 'Plante 13 ',
          'plant14_page15': 'Plante 14 ',
          'plant15_page16': 'Plante 15 ',
          'plant16_page17': 'Plante 16 ',
          'plant17_page18': 'Plante 17 ',
          'plant18_page19': 'Plante 18 ',
          'plant19_page20': 'Plante 19 ',
          'plant20_page21': 'Plante 20 ',
          'plant21_page22': 'Plante 21 ',
          'plant22_page23': 'Plante 22 ',
          'plant23_page24': 'Plante 23 ',
          'plant24_page25': 'Plante 24 ',
          'plant25_page26': 'Plante 25 ',
          'plant26_page27': 'Plante 26 ',
          'plant27_page28': 'Plante 27 ',
          'plant28_page29': 'Plante 28 ',
          'plant29_page30': 'Plante 29 ',
          'plant30_page31': 'Plante 30 ',
          'cultivar_info': 'Informations sur le cultivar',
          'plant_cultivar': 'Cultivar de la plante',
          'most_dominant': 'Le plus dominant',
          'second_most_dominant': 'Le deuxième plus dominant',
          'third_most_dominant': 'Le troisième plus dominant',
          'other_cultivar': 'Autre cultivar',
          'whitefly_survey': 'Enquête sur les mouches blanches',
          'whitefly_counted': 'Mouches blanches comptées sur cette plante',
          'yes': 'Oui',
          'no': 'Non',
          'whitefly_leaf1':
              'Nombre total de mouches blanches adultes sur la feuille #1',
          'whitefly_leaf2':
              'Nombre total de mouches blanches adultes sur la feuille #2',
          'whitefly_leaf3':
              'Nombre total de mouches blanches adultes sur la feuille #3',
          'whitefly_leaf4':
              'Nombre total de mouches blanches adultes sur la feuille #4',
          'whitefly_leaf5':
              'Nombre total de mouches blanches adultes sur la feuille #5',
          'cmd_survey': 'Enquête sur la maladie de la mosaïque du manioc',
          'cmd_symptom_severity': 'Gravité des symptômes CMD',
          'cmd_infection_source': 'Source d’infection CMD',
          'cmd_leaf_symptom_location':
              'Localisation des symptômes foliaires CMD',
          'cmd_systemicity_infected_shoots':
              'Systémicité CMD : Nombre de pousses infectées',
          'cmd_systemicity_total_shoots':
              'Systémicité CMD : Nombre total de pousses',
          'cmd_symptoms_description':
              'Description des symptômes CMD (sélectionnez plusieurs ou tous les éléments applicables)',
          'mosaic': 'Mosaïque',
          'leaf_distortion': 'Distorsion des feuilles',
          'vein_clearing': 'Éclaircissement des nervures',
          'chlorotic_blotch': 'Tache chlorotique',
          'filiforms': 'Filiformes',
          'dieback': 'Dépérissement',
          'cmd_additional_notes': 'Notes supplémentaires CMD',
          'cassava_brown_streak_disease_survey':
              'Enquête sur la maladie des stries brunes du manioc',
          'cbsd_leaf_symptom_severity': 'Gravité des symptômes foliaires CBSD',
          'healthy': '1 (Sain)',
          'severity_2': '2',
          'severity_3': '3',
          'severity_4': '4',
          'severity_5': '5',
          'cutting': 'Découpage',
          'whitefly': 'Mouche blanche',
          'leaf_symptom_location':
              'Localisation des symptômes des feuilles CBSD',
          'lower_leaves': 'Seulement sur les feuilles inférieures',
          'upper_leaves': 'Seulement sur les feuilles supérieures',
          'upper_lower_leaves': 'Feuilles supérieures et inférieures',
          'stem_severity': 'Gravité des symptômes sur la tige CBSD',
          'root_severity': 'Gravité des symptômes sur les racines CBSD',
          'not_tested': '(0) Non testé',
          'additional_notes': 'Notes supplémentaires CBSD',
          'sample_barcode': 'Numéro de code-barres de l’échantillon',
          'manual_sample_id': 'ID d’échantillon manuel',
          'notes_hint': 'Notes supplémentaires CBSD',
          'barcode_hint': 'Utilisez la caméra pour scanner le code-barres',
          'manual_sample_hint': 'ID d’échantillon manuel',
          // Tableau de Bord
          'dash': 'Tableau de bord',
          'stat_gen': 'Statistiques générales',
          'nds': 'Nombre d\'enquêtes',
          'bs': 'Brouillons d\'enquêtes',
          'cdc': 'Catalogue des cultures',
          'ee': 'Enquêtes envoyées',
          'edp': 'État des plantes',
          'nav': 'Navigation',
          'survs': 'Enquêtes',
          'brl': 'Brouillons',
          'survs_vd': 'Enquêtes Validées',
          'health': 'Saines',
          'disease': 'Malades',
          // Listes des Plantes
          'cass': 'Manioc',
          'bana': 'Banane',
          'pota': 'Patate',
          'ym': 'Igname',
          'rc': 'Riz',
          'mang': 'Mangue',
          'lists_plants': 'Listes des plantes',
          'protocole_cmd_cbsd':
              """   PROTOCOLE DE PROSPECTION SUR LES VIRUS DU MANIOC
             
                Avant de débuter la prospection, il est conseillé à l’équipe désignée d'obtenir un document à en-tête de l'autorité compétente précisant les objectifs de la prospection. Les membres de l'équipe de prospection doivent avoir leur badge d'institution à portée de main. Ces éléments peuvent être nécessaires pour rassurer les agriculteurs et faciliter l'accès aux champs.
                Une personne désignée sera responsable de la check-list de la prospection. Il (elle) vérifie et confirme que les outils nécessaires au bon déroulement de la prospection, sont chargés dans le véhicule avant le départ de l'institut et avant chaque départ ultérieur (chaque matin) pendant la prospection.
                Il est convenu que le virologue des plantes avec le plus d’ancienneté est le chef de l'équipe de prospection et la personne responsable.
                Ce protocole de prospection sera modifié chaque année (si nécessaire) suivant l’évolution des connaissances sur les maladies virales du manioc dans les pays membres de WAVE.  

                Les échantillons à collecter comprennent :
                1.	Mouches blanches
                2.	Feuille de manioc 
                3.	Tige de manioc
                4.	Feuille d'une potentielle plante hôte alternatif (assurez-vous de prendre des photos de toutes les potentielles plantes hôtes alternatifs et qu’elles soient étiquetées de manière appropriée).
                
                Itinéraire de la prospection : L'itinéraire de la prospection sera le long de la route. Lorsqu'un village est rencontré, les champs à l'intérieur du village doivent être échantillonnés. Les villages situés le long des frontières du pays doivent être échantillonnés.
                
                Distance entre les sites de prospection : Les distances entre les sites de prospection varieront en fonction de la disponibilité des champs de manioc dans une zone donnée. La distance maximale dans les zones à faible densité de manioc dépendra de la disponibilité d'un champ de manioc, tandis que la distance minimale devrait être de 10 km en général. Les situations particulières peuvent faire l'objet d'une attention spéciale.
                
                Collecte des données et des échantillons : Nombre d'échantillons à évaluer : 15 plantes choisies au hasard le long de chaque diagonale (15 x 2 = 30 plantes par champ). La distance entre les plantes évaluées variera en fonction de la taille du champ. Des échantillons de feuilles et des boutures seront prélevés sur quatre (4) plantes le long de la diagonale et qui présentent les symptômes suivants :
                1.	Des symptômes très sévères
                2.	Des symptômes sévères
                3.	Des symptômes légers
                4.	Aucun symptôme
                
                À des fins de référence, les plantes spécifiques sur lesquelles ces échantillons sont prélevés doivent être clairement indiquées dans le I-form sur la tablette. Lorsque les symptômes de la CMD et/ou de la CBSD ne sont pas présents dans un champ, quatre échantillons représentatifs doivent être prélevés dans la diagonale pour l’analyse en laboratoire. 
                
                En dehors de la diagonale, l'équipe doit examiner le champ à la recherche de tout symptôme foliaire particulier qui pourrait être présent mais qui n'a pas été rencontré le long de la diagonale. Des échantillons de feuilles supplémentaires doivent également être prélevés sur toute plante présentant des symptômes foliaires particuliers, différents des symptômes observés sur les quatre échantillons indiqués ci-dessus. Étant donné que le I-form ne permet que l’évaluation de 30 échantillons par champ, les informations concernant ces plantes présentant des symptômes foliaires particuliers doivent être consignées sur les formulaires d'enquête à des fins de référence. Il est important de s'assurer que toutes les informations pertinentes pour l'identification de chaque échantillon sont incluses, en particulier le numéro du champ.
                
                Des échantillons d’hôtes alternatifs présentant des symptômes similaires à ceux d'une infection virale doivent être prélevés et pour chaque échantillon d’hôte alternatif prélevé, un échantillon non infecté du même hôte alternatif doit également être prélevé. Une photo de chaque hôte alternatif doit également être prise à des fins d'identification.
                
                Stockage des échantillons : Les échantillons seront stockés dans des presses à plantes. Pour chaque échantillon collecté pour l'analyse en laboratoire, des échantillons de feuilles de la même plante doivent être collectés dans deux enveloppes pour les études phylogénétiques et phylogéographiques (deux enveloppes avec au moins deux feuilles entières chacune). Des boutures de tiges de chaque plante de manioc échantillonnée (à partir de laquelle l'échantillon de feuille est collecté) seront collectées et doivent être étiquetées de manière appropriée avant le stockage. Les tiges entières doivent être collectées dans le but d'obtenir et d'établir trois boutures par plante. Les boutures de tiges doivent être prélevées à l'aide de sécateurs. 
                
                Collecte des mouches blanches : Les mouches blanches doivent être collectées mais les mouches blanches collectées sur les plants de manioc doivent être conservées séparément de celles collectées sur les hôtes alternatifs. Deux tubes doivent être utilisés pour la collecte des mouches blanches dans chaque champ où elles sont collectées à partir d’hôtes alternatifs. Les mouches blanches collectées sur tous les plants de manioc d'un champ doivent être conservées dans un tube et celles collectées sur les hôtes alternatifs dans un autre tube séparé. Les mouches blanches collectées doivent être placées dans de l'éthanol absolu (99%) dans des tubes Eppendorf à bouchon à vis si possible et chaque tube doit être scellé avec un morceau de parafilm.
                
                Composition de l'équipe de prospection : L'équipe de prospection doit comprendre :
                1.	Virologue (chef d'équipe)
                2.	Un sélectionneur (si possible) (puisque des boutures de tiges seront collectées, les sélectionneurs peuvent identifier les variétés sur site).
                3.	Personnel chargé de la collecte des mouches blanches (pas nécessairement un entomologiste)
                4.	Techniciens ou étudiants
                5.	Chauffeur 
                
                L'équipe de prospection sera composée d'un conducteur et de trois sous-groupes. Le nombre de membres par sous-groupe dépend principalement du nombre de places disponibles dans le(s) véhicule(s) de prospection et du budget de la prospection. Cependant, le nombre minimum de personnes nécessaires par sous-groupe est le suivant :
                
                -	Sous-groupe chargé de la collecte des mouches blanches : Au moins une personne
                -	Sous-groupe d'évaluation du champ : Au moins deux personnes
                -	Sous-groupe de collecte de boutures, feuilles et hôtes alternatifs : Au moins une personne
                
                
                Rôles et procédures
                a) Conducteur
                Le conducteur n'est pas autorisé à entrer dans le champ. Son rôle se limite à conduire la voiture et à informer l'équipe de prospection de la distance parcourue entre les champs. Il avertit l'équipe de prospection lorsque cette distance approche les 10 km. Dans la mesure du possible, l'équipe de prospection essaiera d'échantillonner des champs distants de 10 km.
                
                b) Sous-groupe de collecte des mouches blanches (SCMB)
                Lorsqu'un champ est identifié (de préférence âgé de trois à six mois), le ou les membres du SCMB sont chargés d'obtenir la permission d'y entrer. Pour cela, le SCMB trouve le propriétaire du champ (ou une personne ayant des informations sur le champ) et lui demande la permission d'entrer dans le champ. Le SCMB informe le cultivateur du but de la prospection en mettant l'accent sur les maladies virales du manioc et leur importance pour le rendement et la sécurité alimentaire. Lorsque la permission d'entrer dans le champ est accordée, le SCMB informe immédiatement les autres sous-groupes afin qu'ils puissent procéder à l’évaluation du champ. Ensuite, le SCMB commence à collecter des mouches blanches au hasard dans le champ sans perturber les activités du sous-groupe d'évaluation du champ. Une fois à l'intérieur du véhicule, le SCMB ajoute l’éthanol absolu (99%) aux mouches blanches qui viennent d'être collectées sur le terrain et les transfère dans un tube Eppendorf contenant le numéro de l'échantillon et le nom du lieu de collecte imprimé avec le code-barres. L'appareil de collecte des mouches blanches est ensuite rincé à l'eau et prêt pour le prochain champ.
                
                c) Sous-groupe d'évaluation du champ (SEC)
                Le SEC est le premier sous-groupe à entrer dans le champ. Les membres du SEC procèdent à l'évaluation du champ à l'aide d'une tablette dans le cadre d'un dialogue entre le membre SEC-1 et le membre SEC-2. SEC-1 tient la tablette et pose les questions (informations à renseigner pour chaque colonne de données de la prospection sur la CMD/CBSD) et écrit les réponses convenues tandis que SEC-2 évalue la plante en répondant aux questions (Exemple : CMD ou pas ? oui/non ; Score ? 3 ; nombre de mouches blanches ? 25). Ensuite, SEC-1 collecte des informations supplémentaires comme le nom de la localité, le nom des variétés de manioc cultivées dans le champ (nombre de cultivars et cultivars dominants), l'âge du champ et la position GPS, la date et l'heure de l'échantillonnage du champ. SEC-1 écrit les informations collectées sur la tablette. La méthode d'échantillonnage en diagonale (X) est celle utilisée par WAVE pour l'évaluation d’un champ. Un total de 30 plantes sont évaluées par champ (15 plantes choisies au hasard sur chaque diagonale). Le nombre total de mouches blanches est compté sur les cinq feuilles les plus jeunes de chaque plante. En cas de désaccord sur l'évaluation d'une plante donnée, le SEC demande l'avis du chef d'équipe de la prospection. Lorsque l'évaluation des 30 plantes est terminée, le SEC rejoint le SBFHA pour le prélèvement de boutures et d'échantillons de feuilles.
                Les membres désignés du SEC s'asseyent aux fenêtres du véhicule pendant la prospection et compte le nombre de champs de manioc (sur les côtés droit et gauche de la route) entre les champs prospectés. Le nombre de champs comptés est enregistré dans la tablette.
                
                d) Sous-groupe Boutures/Feuilles/Hôtes alternatifs (SBFHA)
                Pendant que le SCMB et le SEC travaillent sur le terrain, le SBFHA collecte des potentielles plantes hôtes alternatifs présentant des symptômes de maladie virale à la périphérie du champ et dans le champ. Une photographie incluant le numéro d'accession des échantillons collectés est prise et l'hôte végétal différent du manioc est enregistré dans la tablette. Les mouches blanches trouvées sur l'hôte alternatif sont collectées et stockées séparément des mouches blanches se nourrissant du manioc et les feuilles du potentiel hôte végétal alternatif sont collectées dans un sac en papier/enveloppes.
                
                Lorsque le SEC a terminé l'évaluation du champ, il aide le SBFHA à collecter les boutures de manioc et les échantillons de feuilles. Un maximum de six échantillons, y compris un échantillon d'une plante sans symptôme (au moins un échantillon), est collecté par champ. La collecte des boutures doit être la moins destructive possible et la coupe doit toujours être prise à partir de la tige centrale. Si un sécateur ou une machette sont utilisés pour couper les boutures, il est essentiel de les nettoyer avec du NaOH 0,1N avant de les utiliser pour la plante suivante. Le SBFHA devrait emporter un pulvérisateur et quelques mouchoirs à cette fin. Les boutures doivent être étiquetées doublement en écrivant le numéro d'accession avec un "marqueur" sur les boutures (directement) en utilisant le code barre et/ou sur une bande de papier à coller sur la bouture. Les échantillons de feuilles de manioc sont collectés sur un herbier ou dans des sacs en papier et étiquetés correctement. L'étiquette comprend le numéro d'accession, le numéro de champ et le score de sévérité des symptômes de la maladie.
                
                Événements par ordre chronologique
                1.	Identification du premier champ
                2.	Diplomatie du SCMB
                3.	Autorisation accordée d'entrer dans le champ
                4.	SCMB donne le feu vert aux autres sous-groupes pour entrer dans le champ.
                5.	SEC entre dans le champ et commence les évaluations.
                6.	SEC collecte des informations du champ auprès des agriculteurs et des relevés GPS.
                7.	SBFHA collecte les potentielles plantes hôtes alternatifs à la périphérie puis à l'intérieur du champ. 
                8.	SCMB collecte les mouches blanches de manière aléatoire à la périphérie puis dans le champ.
                9.	SEC se joint à SBFHA pour collecter des échantillons de feuilles et de boutures.
                10.	Les informations de localisation sont enregistrées sur la tablette avant d'entrer dans la voiture.
                11.	Les équipes de prospection montent dans le véhicule de prospection.
                12.	Le conducteur démarre la voiture et enregistre le compteur kilométrique.
                13.	SCMB transfère les mouches blanches dans un tube Eppendorf contenant de l'éthanol absolu (99%) et insère l'étiquette de l'échantillon dans le tube. 
                14.	Les membres du SEC comptent le nombre de champs de manioc jusqu'au prochain champ sélectionné.
                15.	Le chauffeur alerte l'équipe de prospection lorsque la distance entre les champs approche les 10 km.
                16.	Le deuxième champ et le(s) suivant(s) sont identifiés.
                
                
                Check-List de la prospection :
                
                1.	Document à en-tête d’autorisation de la prospection
                2.	Badges de l'institution
                3.	Cahiers contenant les données de prospection
                4.	Tablettes
                5.	Imprimante à code-barres
                6.	Appareil photo
                7.	GPS
                8.	Piles
                9.	Lampes flash
                10.	Appareil de collecte des mouches blanches
                11.	Rubans de papier
                12.	Marqueur, crayons, stylos, gommes à effacer
                13.	Sécateurs
                14.	Presses à plantes
                15.	Tubes Eppendorf
                16.	Parafilm
                17.	Pulvérisateur 
                18.	Éthanol absolu (99%)
                19.	NaOH 0,1 N et ou hypochlorite de sodium.
          """,
          'auf': 'Aller au formulaire',
          'adc': 'Avant de commencer',
          'list_diseases': 'Listes des Maladies liées aux Maniocs',
          'lists_surveys_drafts': 'Liste des enquêtes en brouillon',
          'lists_surveys_online': 'Liste des enquêtes en ligne',
          'one_surveys': 'Aucune enquête trouvée',
          //BBTD
          'Production_type': 'Type de production',
          'Agro_ecology_zone': 'zone agroécologique',
          'Smallholder_Farm_(intercropped)':
              'Petite exploitation agricole (cultures intercalaires)',
          'Smallholder_Farm_(monoculture)':
              'Petite exploitation agricole (monoculture)',
          'Home_Garden_(intercropped)':
              'Jardin potager (cultures intercalaires)',
          'Plantation/Commercial_Farm_(monoculture)':
              'Plantation/Exploitation agricole commerciale (monoculture)',
          'Select_image_from_Camera/Gallery':
              'Sélectionner une image depuis la caméra/la galerie',
          'Image_Size': 'Taille de l\'image',
          'gallery': 'galerie',
          'dataCi': 'Initiales du collecteur de données',
          'IntercropsWF': 'Cultures intercalaires au champ',
          'CropsAF': 'Cultures autour du champ',
          'ManagedOrUnmanaged': 'Géré ou non géré',
          'Managed': 'Géré = 1',
          'Unmanaged': 'non géré = 0',
          'Yes': 'Oui = 1',
          'No': 'Non = 0',
          'Weediness': 'Mauvaise herbe',
          't_Sucker_number': 'Nombre total de Rejets',
          's_sucker': 'Rejets enquêtés',
          'disease_state': 'État de la maladie',
          'asymptomatic': 'Asymptomatique',
          'symptomatic': 'Symptomatique',
          'symptoms':
              'Symptômes (choisissez un ou plusieurs éléments applicables)',
          'No_symptoms': 'Pas de symptômes',
          'Bunching': 'Regroupement',
          'Dot-dash_symptoms_on_leaves':
              'Symptômes de pointillés sur les feuilles',
          'Dot-dash_symptoms_on_petioles_or_pseudostem':
              'Symptômes de pointillés sur les pétioles ou le pseudotronc',
          'severity_score': 'Niveau de gravité',
          'variety': 'Variété',
          '1=no_symptoms': '1 = Aucun symptôme',
          '2=dark_green_streaks_on_leaf_lamina':
              '2 = taches vertes foncées sur la lamelle foliaire',
          '3=dark_green_streaks_on_the_petiole':
              '3 = taches vertes foncées sur le pétiole',
          '4=chlorosis_of_leaf_margin': '4 = chlorose du bord de la feuille',
          '5=reduction_in_leaf_size': '5 = réduction de la taille des feuilles',
          '6=bunchy_top_appearance': '6 = apparence de sommet en touffe',
          'sweet_bananas': 'sweet bananas',
          'banana_plantain': 'banana plantain',
          'Local_variety': 'Local variety',
          'other': 'Autre',
          'aphid_numbers': 'Nombre de pucerons',
          'aphid_numbers_emerging_leaf_sheath_plant':
              'Nombre de pucerons sur la gaine foliaire émergente de la plante',
          'number_of_Wingless_Colonies': 'Nombre de colonies sans ailes',
          'number_of_winged_colonies': 'Nombre de colonies ailées',
          'aphid_numbers_neck_plant':
              'Nombre de pucerons sur le collet de la plante',
          'aphid_numbers_base_of_pseudostem_plant':
              'Nombre de pucerons à la base du pseudotronc de la plante',
          'disease_monitoring': 'Surveillance des maladies',
          'collect_sample': 'Avez-vous collecté l\'échantillon ?'
        },
        'en_US': {
          // Surveys cassava
          'onBoarding_desc1':
              'Conduct your surveys quickly with data collection tools.',
          'onBoarding_title2': 'Smart tracking of your plants.',
          'onBoarding_desc2':
              'Scan tags or enter your plant details to track their health.',
          'onBoarding_title3': 'Keep an eye on crop health',
          'logout': 'Log Out',
          'mpd': 'Password',
          'ft': "Forgot password?",
          'onBoarding_desc3':
              """ Track the progress of your crops in real time by scanning labels or entering information.
Anticipate problems, optimise your care and ensure better productivity. """,
          'onBoarding_title4':
              """Accurate diagnosis of diseases and abnormalities""",
          'onBoarding_desc4':
              """ Take a photo or scan and identify diseases to find the best treatments.""",
          'onBoarding_title5': 'Eradicate diseases for healthy crops',
          'onBoarding_desc5':
              """ Protect your plants from diseases such as cassava mosaic virus through early monitoring, accurate diagnosis and appropriate solutions.
Detect symptoms quickly, apply good agricultural practices and improve the resilience of your crops. """,
          'sign_in': 'Sign In',
          'language': 'English',
          'previous': 'Previous',
          'next': 'Next',
          'pass': 'Pass',
          'send': 'Send',
          'enroll': 'Create a new Account',
          'fp': "Forgotten your password?",
          'fill_all_fields': 'Please fill in all fields',
          'survey_guinee_page1': 'General Information of the field',
          'least_mdp': 'The password must contain at least 6 characters.',
          'logged_in': 'You are logged in successfully 🙌',
          'tm': 'Title Survey',
          'field_empty': 'The field cannot be empty',
          'field_invalid': 'Enter a valid Lead without @, ., [ or ]',
          'field_surname': 'Field manager surname',
          'lead_field_surname_hint':
              'Surname of the person filling out the form',
          'lead_field_forename': 'Field manager forename',
          'lead_field_forename_hint':
              'Forename of the person filling out the form',
          'field_number': 'Field number',
          'field_number_hint': 'Enter the same field ID as in iForm',
          'date_of_survey': 'Survey date',
          'date_of_survey_hint': 'Select a date',
          'time_of_survey': 'Survey time',
          'time_of_survey_hint': 'Select a time',
          'surveyor_comments_hint':
              'Surveyor comments (e.g.: recent rain, planting density)',
          'surveyor_comments': 'Comments on the survey',
          'gps_coordinates_title': 'Automatic GPS Coordinates',
          'gps_coordinates_desc': 'Collect GPS coordinates with your device',
          'get_current_location': 'Get current location',
          'place_or_address': 'Place or address',
          'search_for_place_or_address': 'Search for place or address',
          'latitude': 'Latitude (x.y °)',
          'longitude': 'Longitude (x.y °)',
          'manual_coordinates': 'Manual coordinates',
          'latitude_hemisphere': 'Latitude hemisphere',
          'north': 'North (N)',
          'south': 'South (S)',
          'degrees_latitude': 'Degrees - latitude',
          'degrees_latitude_hint': 'Decimal degrees',
          'longitude_hemisphere': 'Longitude hemisphere',
          'enter_valid_email': 'Veuillez entrer une adresse e-mail valide.',
          'west': 'West (W)',
          'east': 'East (E)',
          'degrees_longitude': 'Degrees - longitude',
          'degrees_longitude_hint': 'Decimal degrees',
          'automatic_gps_coordinates': 'Automatic GPS coordinates',
          'automatic_gps_collect': 'Collect GPS coordinates with your device',
          'manual_gps_coordinates': 'Manual GPS coordinates',
          'field_level_data_collection': 'Field level data collection',
          'sui': 'Select an Institution',
          'sup': 'Select a country',
          'state_zone_province': 'State / Zone / Province',
          'district': 'District',
          'location_village_name': 'Location / Village name',
          'field_altitude': 'Field altitude (m)',
          'distance_traveled': 'Distance traveled since last field survey (km)',
          'number_of_cassava_fields':
              'Number of cassava fields passed since last field survey',
          'crop_information': 'Crop information',
          'crop_age_months': 'Crop age (months)',
          'list_up_to_three_of_most_dominant_cultivars':
              'list up to three of most dominant cultivars in order of most common to least common if there are less than three cultivars, or you do not know the names, leave the boxes blank.',
          'number_of_months': 'Numbers of months',
          'dominant_cultivar': 'Dominant cultivar',
          'second_cultivar': 'Second cultivar',
          'third_cultivar': 'Third cultivar',
          'number_of_varieties': 'Number of varieties',
          'approximate_field_size': 'Approximate field size',
          'field_area_unit': 'Field area unit',
          'hectares': 'Hectares',
          'acres': 'Acres',
          'square_meters': 'Square meters',
          'field_planting_type': 'Field planting type',
          'monoculture': 'Monoculture',
          'intercropped': 'Intercropped',
          'name_of_intercrop': 'Name of intercrop in field',
          'plant1_page2': 'Plant 1 ',
          'plant2_page3': 'Plant 2 ',
          'plant3_page4': 'Plant 3 ',
          'plant4_page5': 'Plant 4 ',
          'plant5_page6': 'Plant 5 ',
          'plant6_page7': 'Plant 6 ',
          'plant7_page8': 'Plant 7 ',
          'plant8_page9': 'Plant 8 ',
          'plant9_page10': 'Plant 9 ',
          'plant10_page11': 'Plant 10 ',
          'plant11_page12': 'Plant 11 ',
          'plant12_page13': 'Plant 12 ',
          'plant13_page14': 'Plant 13 ',
          'plant14_page15': 'Plant 14 ',
          'plant15_page16': 'Plant 15 ',
          'plant16_page17': 'Plant 16 ',
          'plant17_page18': 'Plant 17 ',
          'plant18_page19': 'Plant 18 ',
          'plant19_page20': 'Plant 19 ',
          'plant20_page21': 'Plant 20 ',
          'plant21_page22': 'Plant 21 ',
          'plant22_page23': 'Plant 22 ',
          'plant23_page24': 'Plant 23 ',
          'plant24_page25': 'Plant 24 ',
          'plant25_page26': 'Plant 25 ',
          'plant26_page27': 'Plant 26 ',
          'plant27_page28': 'Plant 27 ',
          'plant28_page29': 'Plant 28 ',
          'plant29_page30': 'Plant 29 ',
          'plant30_page31': 'Plant 30 ',
          'cultivar_info': 'Cultivar Information',
          'plant_cultivar': 'Plant cultivar',
          'most_dominant': 'Most dominant',
          'second_most_dominant': 'Second Most dominant',
          'third_most_dominant': 'Third Most dominant',
          'other_cultivar': 'Other cultivar',
          'whitefly_survey': 'Whitefly survey',
          'whitefly_counted': 'Whitefly counted on this plant',
          'yes': 'Yes',
          'no': 'No',
          'whitefly_leaf1': 'Total number of adult whitefly on leaf #1',
          'whitefly_leaf2': 'Total number of adult whitefly on leaf #2',
          'whitefly_leaf3': 'Total number of adult whitefly on leaf #3',
          'whitefly_leaf4': 'Total number of adult whitefly on leaf #4',
          'whitefly_leaf5': 'Total number of adult whitefly on leaf #5',
          'cmd_survey': 'Cassava Mosaic Disease Survey',
          'cmd_symptom': 'CMD Symptom Severity',
          'healthy': '1 (Healthy)',
          'cmd_infection_source': 'CMD Infection Source',
          'cmd_symptom_severity': 'CMD Symptom Severity',
          'cutting': 'Cutting',
          'whitefly': 'Whitefly',
          'cmd_leaf_symptom_location': 'CMD Leaf Symptom Location',
          'cmd_systemicity_infected_shoots':
              'CMD Systemicity: Number of infected shoots',
          'cmd_systemicity_total_shoots':
              'CMD Systemicity: Total number of shoots',
          'cmd_symptoms_description':
              'CMD Symptoms Description (Select multiple or all applicable)',
          'mosaic': 'Mosaic',
          'leaf_distortion': 'Leaf Distortion',
          'vein_clearing': 'Vein Clearing',
          'chlorotic_blotch': 'Chlorotic Blotch',
          'filiforms': 'Filiforms',
          'dieback': 'Dieback',
          'cmd_additional_notes': 'CMD Additional Notes',
          'cassava_brown_streak_disease_survey':
              'Cassava Brown Streak Disease Survey',
          'cbsd_leaf_symptom_severity': 'CBSD Leaf Symptom Severity',
          'severity_2': '2',
          'severity_3': '3',
          'severity_4': '4',
          'severity_5': '5',
          'leaf_symptom_location': 'CBSD Leaf Symptom Location',
          'lower_leaves': 'Only on lower leaves',
          'upper_leaves': 'Only on upper leaves',
          'upper_lower_leaves': 'Upper and lower leaves',
          'stem_severity': 'CBSD Stem Symptom Severity',
          'root_severity': 'CBSD Root Symptom Severity',
          'not_tested': '(0) Not tested',
          'additional_notes': 'CBSD Additional Notes',
          'sample_barcode': 'Sample barcode number',
          'manual_sample_id': 'Manual sample ID',
          'notes_hint': 'CBSD Additional Notes',
          'barcode_hint': 'Use the camera to scan the barcode',
          'manual_sample_hint': 'Manual sample ID',
          // Dashbord
          'dash': 'Dashboard',
          'stat_gen': 'General statistics',
          'nds': 'Number of surveys',
          'bs': 'Survey drafts',
          'cdc': 'Crop catalog',
          'ee': 'Surveys sent',
          'edp': 'Plant status',
          'nav': 'Navigation',
          'survs': 'Surveys',
          'brl': 'Drafts',
          'survs_vd': 'Validated surveys',
          'health': 'Healthy',
          'disease': 'Diseases',
          // Lists of plants
          'cass': 'Cassava',
          'bana': 'Banana',
          'pota': 'Patato',
          'ym': 'Yam',
          'rc': 'Rice',
          'mang': 'Mango',
          'auf': 'Go to form',
          'read_pro': 'Read the protocole',
          'adc': 'Before you start',
          'lists_plants': 'Lists of plants',
          'list_diseases': 'Lists of Cassava related Diseases',
          'lists_surveys_drafts': 'Lists of Surveys Drafts',
          'lists_surveys_online': 'Lists of Online Surveys',
          'one_surveys': 'No survey found',

          'protocole_cmd_cbsd': """   SURVEY PROTOCOL FOR CASSAVA VIRUSES

Before starting the survey, the survey crew is advised to obtain a letterhead document from the appropriate authority specifying the object of the survey. Survey team members should have also their Institution Badges readily available. These items may be necessary to reassure farmers and may facilitate access to the fields.
A designated person will be responsible for the survey check-list. He (she) verifies and confirms that the survey tools are loaded in the survey-vehicle before departure from the institute and before each subsequent departure (each morning) during the survey.
It is agreed that the most senior plant virologist of the survey crew is the survey team leader and is the person in charge.

This survey protocol will be amended each year (if necessary) in order to keep up with the improved knowledge of cassava viral diseases in WAVE partner countries.  

Samples to collect include
1.	Whitefly
2.	Cassava leaf 
3.	Cassava stem
4.	Leaf from putative alternative plant host (Ensure to take pictures of all putative alternative plant hosts and be sure to tag appropriately).

Survey route: The survey route will be along the road and when a village is encountered, fields within the village should be samples. Villages along country borders should be sampled.

Distance between survey sites: Distances between survey sites will vary depending on the availability of cassava farms in a given area. Maximum distance in areas with low cassava density will depend on the availability of a cassava field while minimum distance should be 10 km in general. Peculiar situations maybe given special consideration. 

Data and sample collection: Number of samples to be assessed: 15 plants chosen randomly along each diagonal (15 x 2 = 30 plants per site). Distance between plants assessed will vary depending on the size of the field. Samples will be collected from plants showing:
-	Very severe symptoms
-	Severe symptoms
-	Mild symptoms
-	No symptoms

Leaf samples should also be collected from plants showing peculiar leaf symptoms. Samples from weeds showing virus infection-like symptoms should be collected and for each weed sample collected, an uninfected sample of the same weed should also be collected. Picture of each weed must also be taken for identification purposes.

Sample storage: Samples will be stored in plant presses similar to the presses used by the East African team. Stem cuttings from every cassava plant sampled (from which leaf sample is collected) will be collected and must be appropriately labeled prior to storage. Whole stems should be collected with a view to obtaining and establishing three cuttings per plant. Stem cuttings should be taken using secateurs. 

Whitefly collection: Whiteflies should be collected but whiteflies collected from cassava plants must be kept separately from those collected from alternate hosts. Two tubes should be used for whitefly collection in each field where whiteflies are collected from the alternative hosts. Whiteflies collected from all cassava plants within a field should be stored in one tube while those from weeds should be in a separate tube. Collected whiteflies should be placed in 70% ethanol in screw cap Eppendorf tubes where possible and each tube should be sealed with a piece of parafilm.
Composition of the survey team: The survey team should include:
1.	Virologist
2.	Breeder (if possible) (since stem cuttings will be collected, breeders can identify on-station)
3.	Whitefly collection personnel (not necessarily an entomologist)
4.	Technicians or students
5.	Driver 

The Survey team will consist of a driver and three sub-teams. The number of members of the sub-teams depends mainly on the number of seats available in the survey-vehicle(s) and the budget of the survey. However the minimum number of persons needed per respective sub-team is:
-	Whitefly collection sub-team: Minimum of one person
-	Field assessment sub-team: Minimum of two persons
-	Cuttings/Leaves/Alternate-Hosts collection sub-team: Minimum of one person
Roles & procedure
a)	Driver
The driver is not allowed to enter the field. His role is restricted to driving the car and informing the survey crew of the distance driven between fields. He alerts the survey crew when this distance is nearing 10 km. As much as possible, the survey crew will try to sample fields that are 10 km apart.

b)	Whitefly collection sub-team (WCS)
When a field is identified (preferred age of three to six months old) the WCS member(s) are responsible to obtain permission to enter. For that purpose, the WCS finds the owner of the field (or someone with information pertaining to the field) and asks for permission to enter the field. The WCS informs the farmer about the purpose of the survey with emphasis on the cassava viral diseases and their importance on yield and food security. When permission to enter the field is granted the WCS informs the other sub-teams immediately in order for them to proceed. Then the WCS member(s) collect additional information including the location’s name, name of cassava varieties grown on the field (number of cultivars? dominant cultivars), age of the field and GPS reading, date and time by which the field is sampled. WCS member(s) write the information collected on the survey data sheet (hard copy or/and using the tablet). Then the WCS starts collecting whiteflies randomly thorough the field without disturbing the field assessment sub-team activities. Before getting back into the vehicle, the WCS reads the information collected (location, cultivar, GPS reading,…) to the rest of survey sub-teams who should record the information on their appropriate data sheets. Once inside the vehicle, the WCS adds 70% alcohol to the whiteflies that have just been collected on the field and transfers them in an Eppendorf tube containing the sample number and location name written with HB pencil on a piece of paper. The whitefly collection apparatus is then rinsed with water and ready for the next field.

c)	Field assessment sub-team (FAS)
The FAS is the first sub-team to enter the field. The FAS fills the Field Assessment Data Sheet as a dialog between FAS-member-1 and FAS-member-2. FAS-1 holds the field data sheet (or tablet) asks the questions (item to be filled for each column of the CMD/CBSD survey data sheet) and writes the agreed answers while FAS-2 assesses the plant by answering the questions (Example: CMD or not? yes/no; Score? 3; number of whiteflies? 25). The along diagonal (X) sampling method is used for WAVE field assessment. A total of 30 plants are assessed per field (15 plants chosen randomly on each diagonal). The total number of whiteflies are recorded on the top five youngest leaves of each plant. In case of a disagreement on the assessment of a given plant, the FAS seeks for the survey team leader’s opinion. When the assessment of the 30 plants is finished, the FAS joins the CLAHS for cuttings and leaf sample collection.
The designated FAS member seat at the window seats during the survey and count the number of cassava fields (on the right and left sides of the road) between surveyed fields. The number of field counted is recorded on the survey data sheets.

d)	Cuttings/Leaves/Alternative Hosts sub-team (CLAHS)
While the FAS and the WCS are working within the field, the CLAHS collects putative alternative plant hosts showing viral disease symptoms around the outskirt of the field and within the field. A photograph including the accession number of the collected samples is taken and the Non-Cassava plant host survey data sheet is filled. Whiteflies found on the alternative host are collected and store separately from the cassava feeding whiteflies and leaves of the putative alternate plant host are collected inside a paper bag/envelopes.
When the FAS is done with the field assessment, it assists the CLAHS in collecting cassava cuttings and leaf samples. A maximum of six samples including sample from a symptomless plant (at least one sample) shall be collected per field. Cuttings collection should be the less destructive possible and cutting should always be taken from the middle stem. If secateurs or a machete is used to cut the cuttings, it is critical to clean them with 0.1N NaOH before use for the next plant. The CLAHS should carry a sprayer and some tissues for that purpose. The cuttings should be labeled doubly by writing the accession number with a “sharpie” on the cuttings (directly) and on a paper-tape to be taped on the cutting. The cassava leaves samples are collected on herbarium or inside paper bags and labeled properly. The label shall include the accession number, the field number and the severity score of the disease symptoms.

Events chronological order
1-	Identification of the first field
2-	Diplomacy by WCS
3-	Permission to enter the field granted
4-	WCS gives the go ahead to the other Sub-teams to enter the field
5-	FAS enters the field and begins field assessments
6-	WCS collects field information from farmer and GPS reading
7-	CLAHS collects putative alternative plant hosts at the outskirt then within the field 
8-	WCS collects whiteflies randomly at the outskirt then within the field
9-	FAS joins CLAHS to collect leaf and cutting samples
10-	Location’s information recorded on all survey data sheets before entering the car
11-	Survey teams board the survey vehicle
12-	Driver starts the car and records the odometer
13-	WCS transfers whiteflies in Eppendorf tube containing 70% ethanol and insert sample-label in the tube. 
14-	 FAS members count number of cassava fields to the next selected field
15-	Driver alerts the survey crew when distance between survey fields is nearing 10 km
16-	The second and subsequent field(s) is/are identified
Survey check-list:
1-	Letterhead survey document
2-	Institution badges
3-	Survey data sheet books
4-	Tablets
5-	Camera
6-	GPS
7-	Batteries
8-	Flash lights
9-	Whiteflies collection apparatus
10-	 Paper tapes
11-	 Sharpies, pencils, pens, erasers
12-	Secateurs
13-	 Herbarium presses
14-	 Eppendorf tubes
15-	 Parafilm
16-	 Sprayer 
17-	70% ethanol
18-	 0.1 N NaOH and or sodium hypochlorite 
    """,
          //BBTD
          'Agro_ecology_zone': 'Agro-ecology zone',
          'Production_type': 'Production type',
          'Smallholder_Farm_(intercropped)': 'Smallholder Farm(intercropped)',
          'Smallholder_Farm_(monoculture)': 'Smallholder Farm(monoculture)',
          'Home_Garden_(intercropped)': 'Home Garden(intercropped)',
          'Plantation/Commercial_Farm_(monoculture)':
              'Plantation/Commercial Farm(monoculture)',
          'Select_image_from_Camera/Gallery':
              'Select image from Camera/Gallery',
          'Image_Size': 'Image Size',
          'gallery': 'galerie',
          'dataCi': 'Data Collector\'s initials',
          'IntercropsWF': 'Intercrops within the field',
          'CropsAF': 'Crops around the field',
          'ManagedOrUnmanaged': 'Managed Or Unmanaged',
          'Managed': 'Managed = 1',
          'Unmanaged': 'Unmanaged = 0',
          'Yes': 'Yes = 1',
          'No': 'No = 0',
          'Weediness': 'Weediness',
          't_Sucker_number': 'Total Sucker Number',
          's_sucker': 'Surveyed Sucker',
          'disease_state': 'Disease State',
          'asymptomatic': 'Asymptomatic',
          'symptomatic': 'Symptomatic',
          'symptoms': 'Symptoms (Select multiple or all applicable)',
          'No_symptoms': 'No symptoms',
          'Bunching': 'Bunching',
          'Dot-dash_symptoms_on_leaves': 'Dot-dash symptoms on leaves',
          'Dot-dash_symptoms_on_petioles_or_pseudostem':
              'Dot-dash symptoms on petioles or pseudostem',
          'severity_score': 'Severity Score',
          '1=no_symptoms': '1 = no symptoms',
          '2=dark_green_streaks_on_leaf_lamina':
              '2 = dark green streaks on leaf lamina',
          '3=dark_green_streaks_on_the_petiole':
              '3 = dark green streaks on the petiole',
          '4=chlorosis_of_leaf_margin': '4 = chlorosis of leaf margin',
          '5=reduction_in_leaf_size': '5 = reduction in leaf size',
          '6=bunchy_top_appearance': '6 = bunchy top appearance',
          'variety': 'Variety',
          'sweet_bananas': 'sweet bananas',
          'banana_plantain': 'banana plantain',
          'Local_variety': 'Local variety',
          'other': 'Other',
          'aphid_numbers': 'Aphid numbers',
          'aphid_numbers_emerging_leaf_sheath_plant':
              'Aphid numbers Emerging leaf sheath plant',
          'number_of_Wingless_Colonies': 'Number of Wingless Colonies',
          'number_of_winged_colonies': 'Number of Winged Colonies',
          'aphid_numbers_neck_plant': 'Aphid numbers Neck plant',
          'aphid_numbers_base_of_pseudostem_plant':
              'Aphid numbers base of pseudostem plant',
          'disease_monitoring': 'Disease Monitoring',
          'collect_sample': 'Did you collect the sample ?'
        }
      };
}
