class TempData {
  static String sessionName = '';
  static String sessionDate = '';
  static List<String> people = [];
  static List<Map<String, dynamic>> items = [];
  static double tax = 0.0;

  static void clear() {
    sessionName = '';
    sessionDate = '';
    people = [];
    items = [];
    tax = 0.0;
  }
}
