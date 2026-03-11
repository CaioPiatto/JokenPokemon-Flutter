import 'package:flutter/material.dart';
import 'dart:math';

class Pokemon {
  final String name;
  final String imagePath;

  Pokemon({required this.name, required this.imagePath});
}

void main() => runApp(const MaterialApp(home: JokenPokemonScreen(), debugShowCheckedModeBanner: false));

class JokenPokemonScreen extends StatefulWidget {
  const JokenPokemonScreen({super.key});

  @override
  State<JokenPokemonScreen> createState() => _JokenPokemonScreenState();
}

class _JokenPokemonScreenState extends State<JokenPokemonScreen> {
  final List<Pokemon> starters = [
    Pokemon(name: "Bulbasaur", imagePath: "images/bulbassaur.png"),
    Pokemon(name: "Charmander", imagePath: "images/charmander.png"),
    Pokemon(name: "Squirtle", imagePath: "images/squirtle.png"),
  ];

  Pokemon? userChoice;
  Pokemon? appChoice;
  String resultMessage = "Faça sua jogada de mestre";
  Color textColor = Colors.black;

  void play(Pokemon selected) {
    final random = Random();
    final computerPokemon = starters[random.nextInt(3)];

    setState(() {
      userChoice = selected;
      appChoice = computerPokemon;

      if (userChoice!.name == appChoice!.name) {
        resultMessage = "Empate!";
        textColor = Colors.black;
      } else if (
        (userChoice!.name == "Charmander" && appChoice!.name == "Bulbasaur") ||
        (userChoice!.name == "Bulbasaur" && appChoice!.name == "Squirtle") ||
        (userChoice!.name == "Squirtle" && appChoice!.name == "Charmander")
      ) {
        resultMessage = "Você venceu!";
        textColor = Colors.green;
      } else {
        resultMessage = "Você perdeu!";
        textColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset("images/logo_pokemon.png", height: 80),
            ),
            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                PokemonCard(label: "Você", pokemon: userChoice),
                PokemonCard(label: "Computador", pokemon: appChoice),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Text(resultMessage, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)), // 6. Exibir resultado [cite: 41]
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: starters.map((p) => PokemonOption(
                  pokemon: p,
                  isSelected: userChoice?.name == p.name,
                  onTap: () => play(p),
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PokemonCard extends StatelessWidget {
  final String label;
  final Pokemon? pokemon;

  const PokemonCard({super.key, required this.label, this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Container(
          width: 150,
          height: 150,
          margin: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300)),
          child: pokemon != null ? Image.asset(pokemon!.imagePath) : Image.asset("images/pokeball_unselected.png"),
        ),
      ],
    );
  }
}

class PokemonOption extends StatelessWidget {
  final Pokemon pokemon;
  final bool isSelected;
  final VoidCallback onTap;

  const PokemonOption({super.key, required this.pokemon, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Image.asset(isSelected ? "images/pokeball_selected.png" : "images/pokeball_unselected.png", width: 60),
          const SizedBox(height: 4),
          Text(pokemon.name, style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.blue : Colors.black,
          )),
        ],
      ),
    );
  }
}