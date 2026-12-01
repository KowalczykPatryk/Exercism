
// In Constraint satisfaction problems we have:
// variables, domains, constrains
// feature is possible value from domain
// One way to look at the problem:
//             house0 | house1 | house2 | house3 | house4
// color
// nationality         feature
// pet
// drink
// hobby
//
// variable above would be for example tuple (color, house0)
//
// But better to assume that each feature corespond to house number
// so features are variables and house numbers are domains
//
// for colors in permutations(colors):
//    for nationalities in permutations(nationalities):
//       for drinks in permutations(drinks):
//            for pets in permutations(pets):
//                for hobbies in permutations(hobbies):
//                    if satisfiesAllConstraints():
//                        return solution

extension StringCapitalization on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

enum Color {
  red, green, ivory, yellow, blue
}

enum Nationality {
  englishman, spaniard, ukrainian, norwegian, japanese
}

enum Pet {
  dog, snails, fox, horse, zebra
}

enum Beverage {
  coffee, tea, milk, orangeJuice, water
}

enum Hobby {
  dancing, painting, reading, football, chess
}

Iterable<List<T>> permutations<T>(List<T> values) sync* {
  if (values.isEmpty) {
    yield <T>[];
    return;
  }

  for (int i = 0; i < values.length; i++) {
    final remaining = [...values];
    final selected = remaining.removeAt(i);

    for (final permutation in permutations(remaining)) {
      yield [selected, ...permutation];
    }
  }
}

class ZebraPuzzle {
  late String drinksWater;
  late String ownsZebra;
  bool satisfiesConstraints(
    List<Nationality> nationalities,
    List<Color> colors,
    List<Beverage> beverages,
    List<Hobby> hobbies,
    List<Pet> pets
  )
  {
    bool s2 = nationalities.indexOf(Nationality.englishman) == colors.indexOf(Color.red);
    bool s3 = nationalities.indexOf(Nationality.spaniard) == pets.indexOf(Pet.dog);
    bool s4 = colors.indexOf(Color.green) == beverages.indexOf(Beverage.coffee);
    bool s5 = nationalities.indexOf(Nationality.ukrainian) == beverages.indexOf(Beverage.tea);
    bool s6 = colors.indexOf(Color.green) - 1 == colors.indexOf(Color.ivory);
    bool s7 = pets.indexOf(Pet.snails) == hobbies.indexOf(Hobby.dancing);
    bool s8 = colors.indexOf(Color.yellow) == hobbies.indexOf(Hobby.painting);
    bool s9 = 2 == beverages.indexOf(Beverage.milk);
    bool s10 = 0 == nationalities.indexOf(Nationality.norwegian);
    bool s11 = (hobbies.indexOf(Hobby.reading) - pets.indexOf(Pet.fox)).abs() == 1;
    bool s12 = (hobbies.indexOf(Hobby.painting) - pets.indexOf(Pet.horse)).abs() == 1;
    bool s13 = hobbies.indexOf(Hobby.football) == beverages.indexOf(Beverage.orangeJuice);
    bool s14 = nationalities.indexOf(Nationality.japanese) == hobbies.indexOf(Hobby.chess);
    bool s15 = (nationalities.indexOf(Nationality.norwegian) - colors.indexOf(Color.blue)).abs() == 1;
    return s2 && s3 && s4 && s5 && s5 && s6 && s7 && s8 && s9 && s10 && s11 && s12 && s13 && s14 && s15;
  }
  void solve()
  {
    final colorPermutations = permutations(Color.values).toList();
    final nationalityPermutations = permutations(Nationality.values).toList();
    final petPermutations = permutations(Pet.values).toList();
    final beveragePermutations = permutations(Beverage.values).toList();
    final hobbyPermutations = permutations(Hobby.values).toList();

    for (final nationalities in nationalityPermutations) {
      if (0 != nationalities.indexOf(Nationality.norwegian))
      {
        continue;
      }
      for (final colors in colorPermutations) {
        if (nationalities.indexOf(Nationality.englishman) != colors.indexOf(Color.red) || colors.indexOf(Color.green) - 1 != colors.indexOf(Color.ivory) || (nationalities.indexOf(Nationality.norwegian) - colors.indexOf(Color.blue)).abs() != 1)
        {
          continue;
        }
        for (final beverages in beveragePermutations) {
          if (colors.indexOf(Color.green) != beverages.indexOf(Beverage.coffee) || nationalities.indexOf(Nationality.ukrainian) != beverages.indexOf(Beverage.tea) || 2 != beverages.indexOf(Beverage.milk))
          {
            continue;
          }
          for (final hobbies in hobbyPermutations) {
            if (colors.indexOf(Color.yellow) != hobbies.indexOf(Hobby.painting) || hobbies.indexOf(Hobby.football) != beverages.indexOf(Beverage.orangeJuice) || nationalities.indexOf(Nationality.japanese) != hobbies.indexOf(Hobby.chess))
            {
              continue;
            }
            for (final pets in petPermutations) {
              if (satisfiesConstraints(
                nationalities,
                colors,
                beverages,
                hobbies,
                pets,
              )) {
                final waterHouse = beverages.indexOf(Beverage.water);
                final waterDrinker = nationalities[waterHouse];
                this.drinksWater = waterDrinker.name.capitalize();

                final zebraHouse = pets.indexOf(Pet.zebra);
                final zebraOwner = nationalities[zebraHouse];
                this.ownsZebra = zebraOwner.name.capitalize();
                return;
              }
            }
          }
        }
      }
    }
  }
}
