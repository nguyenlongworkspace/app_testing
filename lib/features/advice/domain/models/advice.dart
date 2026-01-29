class Advice {
  final int id;
  final String advice;

  Advice({required this.id, required this.advice});

  factory Advice.fromJson(Map<String, dynamic> json) {
    final slip = json['slip'] as Map<String, dynamic>;
    return Advice(id: slip['id'] as int, advice: slip['advice'] as String);
  }
}
