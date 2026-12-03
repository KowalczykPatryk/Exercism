class RunLengthEncoder {
  String encode(String raw)
  {
    String result = "";
    if (raw.length == 0)
    {
      return result;
    }
    String previous = raw[0];
    int count = 1;
    for (int i = 1; i<= raw.length; i++)
    {
      if (i == raw.length || raw[i] != previous)
      {
        if (count != 1)
        {
          result += "${count}${previous}";
        }
        else
        {
          result += previous;
        }
        count = 1;
        if (i != raw.length)
        previous = raw[i];
      }
      else
      {
        count++;
      }
    }
    return result;
  }
  String decode(String compressed)
  {
    String result = "";
    if (compressed.length == 0)
    {
      return result;
    }
    while (compressed.length != 0)
    {
      int digitIdx = compressed.indexOf(RegExp(r"[0-9]"));
      int ndigitIdx = compressed.indexOf(RegExp(r"[^0-9]"));
      if (digitIdx == -1)
      {
        return result + compressed;
      }
      if (digitIdx == 0)
      {
        int count = int.parse(compressed.substring(0, ndigitIdx));
        String char = compressed[ndigitIdx];
        for (int i = 0; i< count; i++)
        {
          result += char;
        }
        compressed = compressed.substring(ndigitIdx+1);
      }
      else
      {
        result += compressed.substring(0, digitIdx);
        compressed = compressed.substring(digitIdx);
      }
    }
    return result;
  }
}
