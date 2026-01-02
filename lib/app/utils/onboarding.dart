import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/modules/login/views/login_view.dart';
import 'package:get/get.dart';
// class Onboarding extends StatefulWidget {
//   const Onboarding({super.key});

//   @override
//   State<Onboarding> createState() => _OnboardingState();
// }

// class _OnboardingState extends State<Onboarding> {
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       body: PageView.builder(
//         itemCount: 3,
//         itemBuilder: (context, index){
//             return Padding(padding: const EdgeInsets.all(40));
//         },
//       ),
//     );
//   }
// }

// class OnboardingScreen extends StatelessWidget {
//   // Liste des étapes de l'onboarding
//   final List<Slide> slides = [
//     Slide(
//       title: "Bienvenue dans [Nom de l'App]",
//       description:
//           "Prenez soin de vos plantes facilement grâce à des rappels et des conseils personnalisés.",
//       // pathImage: "assets/images/intro1.png", // Remplacez par votre propre image
//       backgroundColor: Colors.lightGreen[50]!,
//     ),
//     Slide(
//       title: "Ajoutez vos Plantes",
//       description:
//           "Scannez les étiquettes ou entrez les détails de vos plantes pour suivre leur santé.",
//       // pathImage: "assets/images/intro2.png",
//       backgroundColor: Colors.lightGreen[100]!,
//     ),
//     Slide(
//       title: "Recevez des Notifications",
//       description:
//           "Recevez des alertes pour l’arrosage, les besoins en lumière et les traitements.",
//       // pathImage: "assets/images/intro3.png",
//       backgroundColor: Colors.lightGreen[200]!,
//     ),
//     Slide(
//       title: "Diagnostiquez les Problèmes",
//       description:
//           "Prenez une photo et identifiez les maladies pour trouver les meilleurs traitements.",
//       // pathImage: "assets/images/intro4.png",
//       backgroundColor: Colors.lightGreen[300]!,
//     ),
//     Slide(
//       title: "Suivi et Historique",
//       description:
//           "Gardez un historique des soins que vous apportez à chaque plante.",
//       // pathImage: "assets/images/intro5.png",
//       backgroundColor: Colors.lightGreen[400]!,
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IntroSlider(
//         slides: slides,
//         onDonePress: () {
//           // Action à effectuer lorsqu'on termine l'onboarding
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => HomeView()),
//           );
//         },
//         onSkipPress: () {
//           // Action à effectuer lorsqu'on saute l'onboarding
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => HomeView()),
//           );
//         },
//         renderDoneBtn:Text("Commencer", style: TextStyle(color: Colors.white)),
//         renderSkipBtn:Text("Skip", style: TextStyle(color: Colors.white)),
//         renderNextBtn: Text("Next", style: TextStyle(color: Colors.white)),
//         showNextBtn: true,
//         showSkipBtn: true,
//         showDoneBtn: true,
//       ),
//     );
//   }
// }

// class HomeView extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Accueil - Santé des Plantes')),
//       body: Center(
//         child: Text(
//           'Bienvenue dans l\'app de santé des plantes !',
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }

class OnboardingScreen extends StatelessWidget {
  // Liste des étapes de l'onboarding
  final List<Slide> slides = [
    Slide(
      pathImage: 'assets/images/logo_wave.png',
      backgroundOpacity: 0.2,
      widthImage: 250,
      heightImage: 400,
      title: "WAVE CENTER APPS",
      description: "onBoarding_desc1".tr,
      backgroundColor: AppColors.waveGreenColor,
    ),
    Slide(
      pathImage: 'assets/images/serre.jpg',
      widthImage: 250,
      heightImage: 400,
      title: "onBoarding_title2".tr,
      styleTitle: TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      description: "onBoarding_desc2".tr,
      backgroundColor: AppColors.waveGreenColor,
    ),
    Slide(
      widthImage: 250,
      heightImage: 400,
      pathImage: 'assets/images/suivi_historique.jpg',
      title: "onBoarding_title3".tr,
      styleTitle: TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      description: "onBoarding_desc3".tr,
      backgroundColor: AppColors.waveGreenColor,
    ),
    Slide(
      widthImage: 250,
      heightImage: 400,
      pathImage: 'assets/images/wave_semences.jpg',
      title: "onBoarding_title4".tr,
      styleTitle: TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      description: "onBoarding_desc4".tr,
      backgroundColor: AppColors.waveGreenColor,
    ),
    Slide(
      styleTitle: TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      widthImage: 250,
      heightImage: 400,
      pathImage: 'assets/images/mosaique-du-manioc.jpg',
      title: "onBoarding_title5".tr,
      description: "onBoarding_desc5".tr,
      backgroundColor: Colors.lightGreen[400]!,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroSlider(
        slides: slides,
        // Bouton "Précédent" (Previous)
        renderPrevBtn: Text(
          "previous".tr,
          style: TextStyle(color: Colors.white),
        ),
        prevButtonStyle: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(Colors.green),
        ),
        showPrevBtn: true, // Afficher le bouton "Précédent"

        // Bouton "Passer" (Skip)
        renderSkipBtn: Text(
          "pass".tr,
          style: TextStyle(color: Colors.white),
        ),
        skipButtonStyle: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(Colors.red),
        ),
        // onSkipPress: () {
        //   // Action au clic sur "Passer" (redirige vers l'écran principal)
        //   Navigator.pushReplacement(
        //     context,
        //     MaterialPageRoute(builder: (context) => HomeView()),
        //   );
        // },
        showSkipBtn: true, // Afficher le bouton "Passer"

        // Bouton "Suivant" (Next)
        renderNextBtn: Text(
          "next".tr,
          style: TextStyle(color: Colors.white),
        ),
        nextButtonStyle: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(Colors.blue),
        ),
        showNextBtn: true, // Afficher le bouton "Suivant"

        // Bouton "Terminer" (Done)
        renderDoneBtn: Text(
          "TERMINER".tr,
          style: TextStyle(color: Colors.white),
        ),
        doneButtonStyle: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(Colors.green),
        ),
        onDonePress: () {
          // Action au clic sur "Terminer" (redirige vers l'écran principal)
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginView()),
          );
        },
        showDoneBtn: true, // Afficher le bouton "Terminer"
      ),
    );
  }
}
