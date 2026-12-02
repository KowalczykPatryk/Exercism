import 'dart:math';

class DndCharacter {
  late int strength;
  late int dexterity;
  late int constitution;
  late int intelligence;
  late int wisdom;
  late int charisma;
  late int hitpoints;
  static int modifier(int score)
  {
    return ((score - 10) / 2).floor();
  }
  static int ability()
  {
    int minimum = 1;
    int maximum = 6;
    var random = Random();
    List<int> numbers = [for (int i = 0; i < 4; i++) minimum+random.nextInt(maximum-minimum+1)];
    int smallest = numbers.reduce(min);
    numbers.remove(smallest);
    return numbers.reduce((a,b) => a+b);
  }
  DndCharacter.create()
  { 
    this.strength = ability();
    this.dexterity = ability();
    this.constitution = ability();
    this.intelligence = ability();
    this.wisdom = ability();
    this.charisma = ability();

    this.hitpoints = 10 + modifier(this.constitution);
  }
}
