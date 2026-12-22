import 'package:flutter/foundation.dart';

import '../models/message.dart';

// Nombre con el que salen mis mensajes (no hay login, así que es fijo)
const String myName = 'yo';

// PROVIDER: guarda los mensajes del chat. Como no hay websockets
// todo vive en memoria y se pierde al cerrar la app
class ChatProvider extends ChangeNotifier {
  // Empiezo con un mensaje de otro usuario para que se vea la diferencia
  // entre los mensajes propios (derecha) y los de los demás (izquierda)
  final List<Message> messages = [
    Message(
      text: 'Hola! Este es el chat del backoffice',
      sender: 'admin',
      date: DateTime.now(),
    ),
  ];

  // Añade un mensaje mío y avisa a las pantallas que lo están mirando
  void send(String text) {
    final clean = text.trim();
    if (clean.isEmpty) return;

    messages.add(Message(text: clean, sender: myName, date: DateTime.now()));
    notifyListeners();
  }
}
