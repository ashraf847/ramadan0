class Adiah {
  List<Dua> adiah;

  Adiah({required this.adiah});

  factory Adiah.fromJson(Map<String, dynamic> json) {
    var list = json['أدعية'] as List;
    List<Dua> adiahList = list.map((i) => Dua.fromJson(i)).toList();
    return Adiah(adiah: adiahList);
  }
}

class Dua {
  String title;
  String text;

  Dua({
    required this.title,
    required this.text,
  });

  factory Dua.fromJson(Map<String, dynamic> json) {
    return Dua(
      title: json['الدعاء'],
      text: json['النص'],
    );
  }
}