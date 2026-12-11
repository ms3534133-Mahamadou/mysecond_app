import 'package:flutter/material.dart';
import 'dart:math';
import 'verification.dart';

class Connexion extends StatefulWidget {
  const Connexion({super.key});

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion> {
  final TextEditingController numeroController = TextEditingController();

  void envoyerOTP() {
    String numero = numeroController.text.trim();

    if (numero.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez entrer votre numéro"),
        ),
      );
      return;
    }

    int codeOTP = 100000 + Random().nextInt(900000);

    print("Votre code OTP est : $codeOTP");

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Verification(
          codeOTP: codeOTP,
          numero: numero,
        ),
      ),
    );
  }

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                const SizedBox(height: 50),

                // Logo
                Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2457C5),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.verified_user,
                    color: Colors.white,
                    size: 65,
                  ),
                ),

                const SizedBox(height: 35),

                // Titre
                const Text(
                  "Bienvenue !",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF183B75),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Connectez-vous pour continuer",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 55),

                // Texte numéro
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Numéro de téléphone",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF183B75),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Champ téléphone
                TextField(
                  controller: numeroController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "Entrez votre numéro",
                    prefixIcon: const Icon(
                      Icons.phone,
                      color: Color(0xFF2457C5),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(
                        color: Color(0xFFDCE5F5),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(
                        color: Color(0xFF2457C5),
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Bouton Envoyer
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: envoyerOTP,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2457C5),
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Envoyer",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Votre sécurité est notre priorité.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}