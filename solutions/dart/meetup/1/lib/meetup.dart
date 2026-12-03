class Meetup {
  Map<String, int> weekV = {"first":1, "second":8, "third":15, "fourth":22, "teenth": 13};
  Map<String, int> weekdays =
  {
    "Monday": DateTime.monday,
    "Tuesday": DateTime.tuesday,
    "Wednesday": DateTime.wednesday,
    "Thursday": DateTime.thursday,
    "Friday": DateTime.friday,
    "Saturday": DateTime.saturday,
    "Sunday": DateTime.sunday
  };
  String meetup({required int year, required int month, required String week, required String dayofweek})
  {
    int daysInMonth = DateTime(year, month + 1, 0).day;
    weekV["last"] = daysInMonth - 6;
    String result = "";
    result += "${year}-";
    result += "${month}".padLeft(2, "0");
    result += "-";

    int? weekStart = weekV[week];
    if (weekStart == null)
    {
      throw ArgumentError("unrecognised week");
    }

    int startWeekday = DateTime(year, month, weekStart).weekday;

    int? dayofweekNumber = weekdays[dayofweek];
    if (dayofweekNumber == null)
    {
      throw ArgumentError("unrecognised day of the week");
    }
    int offset = (dayofweekNumber - startWeekday + 7) % 7;
    int resultDay = weekStart + offset;

    result += "${resultDay}".padLeft(2, "0");
    return result;
  }
}
