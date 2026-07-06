import 'dart:math';

class IdGeneratorHelper {
  static String _generateBaseId(String prefix) {
    final DateTime now = DateTime.now();

    final String year = now.year.toString().substring(2);
    final String month = now.month.toString().padLeft(2, '0');
    final String day = now.day.toString().padLeft(2, '0');

    final int randomNum = Random().nextInt(1000);
    final String threeDigitRandom = randomNum.toString().padLeft(3, '0');

    return "$prefix$year$month$day-$threeDigitRandom";
  }

  static String generateBarangTemuanId() {
    return _generateBaseId("KAI-LPR-");
  }

  static String generateKlaimId() {
    return _generateBaseId("KAI-KLM-");
  }

  static String generateKehilanganId() {
    return _generateBaseId("KAI-KHN-");
  }
}
