class FoodChain {
  List<String> animals = [
    'fly',
    'spider',
    'bird',
    'cat',
    'dog',
    'goat',
    'cow',
    'horse'
  ];
  List<String> uniqueVerses = [
    "",
    "It wriggled and jiggled and tickled inside her.",
    "How absurd to swallow a bird!",
    "Imagine that, to swallow a cat!",
    "What a hog, to swallow a dog!",
    "Just opened her throat and swallowed a goat!",
    "I don't know how she swallowed a cow!"
  ];
  List<String> chunk(int number)
  {
    if (number == 8)
    {
      return ["I know an old lady who swallowed a horse.", "She's dead, of course!"];
    }
    List<String> result = [];
    result.add("I know an old lady who swallowed a ${animals[number-1]}.");
    if (number != 1)
    {
      result.add(uniqueVerses[number-1]);
    }
    for (int i = number-1; i > 0; i--)
    {
      String sentence = "She swallowed the ${animals[i]} to catch the ${animals[i-1]}";
      if (i != 2)
      {
        result.add(sentence+".");
      }
      else
      {
        result.add(sentence+" that wriggled and jiggled and tickled inside her.");
      }
    }
    result.add("I don't know why she swallowed the fly. Perhaps she'll die.");
    return result;
  }
  List<String> recite(int start, int stop)
  {
    List<String> result = [];
    for(int i = start; i <= stop; i++)
    {
      result.addAll(chunk(i));
      if (i != stop)
      {
        result.add("");
      }
    }
    return result;
  }
}
