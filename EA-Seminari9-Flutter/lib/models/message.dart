// Modelo de un mensaje del chat: el texto, quién lo envía y cuándo
class Message {
  final String text;
  final String sender;
  final DateTime date;

  Message({
    required this.text,
    required this.sender,
    required this.date,
  });

  // Igual que en Author y Book: de JSON a objeto
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      text: json['text'] as String? ?? '',
      sender: json['sender'] as String? ?? '',
      date: DateTime.parse(json['date'] as String),
    );
  }

  // Y al revés. La fecha la guardo como texto ISO para que sea JSON válido
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'sender': sender,
      'date': date.toIso8601String(),
    };
  }
}
