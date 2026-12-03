typedef Entry = (String name, int grade);
class GradeSchool {
  Map<int, Set<String>> students = {1:{}, 2:{}, 3:{}, 4:{}, 5:{}};
  List<String> roster()
  {
      List<String> result = [];
      for (var mapEntry in this.students.entries)
      {
        result.addAll(mapEntry.value.toList()..sort());
      }
      return result;
  }
  List<String> grade(int number)
  {
    List<String> result = [];
    result.addAll((students[number] ?? <String>{}).toList()..sort());
    return result;
  }
  List<bool> add(List<Entry> entries)
  {
    List<bool> result = [];
    for (Entry entry in entries)
    {
      bool other = false;
      for (var mapEntry in this.students.entries)
      {
        if (mapEntry.value.contains(entry.$1))
        {
          result.add(false);
          other = true;
          continue;
        }
      }
      if (!other)
      {
        result.add(this.students.putIfAbsent(entry.$2, () => <String>{}).add(entry.$1));
      }
    }
    return result;
  }
}
