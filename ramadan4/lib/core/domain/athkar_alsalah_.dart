
class Adhkar {
  List<AdhkarItem> adhkarPrayer;

  Adhkar({required this.adhkarPrayer});

  factory Adhkar.fromJson(Map<String, dynamic> json) {
    var list = json['اذكار_الصلاة'] as List;
    List<AdhkarItem> adhkarList = list.map((i) => AdhkarItem.fromJson(i)).toList();
    return Adhkar(adhkarPrayer: adhkarList);
  }

}

class AdhkarItem {
  String title;
  String text;
  String repetition;
  String explanation;

  AdhkarItem({
    required this.title,
    required this.text,
    required this.repetition,
    required this.explanation,
  });

  factory AdhkarItem.fromJson(Map<String, dynamic> json) {
    return AdhkarItem(
      title: json['الذكر'],
      text: json['النص'],
      repetition: json['التكرار'],
      explanation: json['الشرح'],
    );
  }


}


