DateTime stripTime(DateTime date) {
  return DateTime(date.year, date.month, date.day);
}

int compareDates(DateTime a, DateTime b) {
  final da = stripTime(a);
  final db = stripTime(b);
  if (da.isBefore(db)) return -1;
  if (da.isAfter(db)) return 1;
  return 0; // равны
}
