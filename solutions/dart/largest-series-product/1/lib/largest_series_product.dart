import 'dart:math';

class LargestSeriesProduct {
  int largestProduct(String input, int span)
  {
    if (span > input.length)
    {
      throw ArgumentError("span must not exceed string length");
    }
    if (input.contains(RegExp(r"\D")))
    {
      throw ArgumentError("digits input must only contain digits");
    }
    if (span < 0)
    {
      throw ArgumentError("span must not be negative");
    }
    int largest = -1;
    // stop is not inclusive
    for (int start = 0, stop = start + span; stop <= input.length; start++, stop++)
    {
      int product = 1;
      String series = input.substring(start, stop);
      for (int i = 0; i < series.length; i++)
      {
        product *= int.parse(series[i]);
      }
      if (product > largest)
      {
        largest = product;
        product = 1;
      }
    }
    return largest;
  }
  
}
