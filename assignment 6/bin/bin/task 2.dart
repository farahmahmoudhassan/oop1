/*Implement the class called Holiday like the code below. An object of class Holiday
represents a holiday during the year
 */
class Holiday {
  String name;
  int day;
  String month;

  // Constructor
  Holiday(this.name, this.day, this.month);

  // Compare the month of two Holiday objects
  bool inSameMonth(Holiday holiday1, Holiday holiday2) {
    return holiday1.month == holiday2.month;
  }

  // Calculate the average of day
  double avgDate(List<Holiday> holidays) {
    int sum = 0;

    for (int i = 0; i < holidays.length; i++) {
      sum += holidays[i].day;
    }

    return sum / holidays.length;
  }
}

void main() {
  // Create Holiday object
  Holiday independenceDay = Holiday(
    "Independence Day",
    4,
    "July",
  );

  // Another Holiday object for testing
  Holiday holiday2 = Holiday(
    "Another Holiday",
    10,
    "July",
  );

  // Test inSameMonth
  print(independenceDay.inSameMonth(independenceDay, holiday2));

  // Create a list of Holiday objects
  List<Holiday> holidays = [
    independenceDay,
    holiday2,
    Holiday("Christmas", 25, "December"),
  ];

  // Test avgDate
  print(independenceDay.avgDate(holidays));
}