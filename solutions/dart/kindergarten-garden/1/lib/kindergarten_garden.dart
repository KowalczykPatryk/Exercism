enum Plant {
  radishes,
  clover,
  violets,
  grass,
}

enum Student {
  Alice,
  Bob,
  Charlie,
  David,
  Eve,
  Fred,
  Ginny,
  Harriet,
  Ileana,
  Joseph,
  Kincaid,
  Larry,
}

Plant letterToPlant(String letter)
{
  if (letter == "R")
  {
    return Plant.radishes;
  }
  if (letter == "C")
  {
    return Plant.clover;
  }
  if (letter == "V")
  {
    return Plant.violets;
  }
  if (letter == "G")
  {
    return Plant.grass;
  }
  return Plant.grass;
}

class KindergartenGarden {
  String cups;
  KindergartenGarden(this.cups);
  List<Plant> plants(Student student)
  {
    List<Plant> result = [];
    List<String> rows = cups.split("\n");
    int idx = student.index;
    int start = idx*2;
    for (final row in rows)
    {
      for (int i = start; i <= start+1; i++)
      {
        String letter = row[i];
        Plant plant = letterToPlant(letter);
        result.add(plant);
      }
    }
    return result;
  }
}
