import 'package:flutter/material.dart';
import 'package:get/get.dart';

// GETX: estado de la pantalla del chat (lo que hay escrito en la caja de texto)
class ChatController extends GetxController {
  final text = ''.obs;
  final textCtrl = TextEditingController();
  // Para devolver el cursor a la caja después de pulsar Enviar
  final focus = FocusNode();

  // El botón Enviar solo se activa si hay algo escrito (sin contar espacios)
  bool get canSend => text.value.trim().isNotEmpty;

  // Después de enviar vacío la caja y el observable
  void clear() {
    textCtrl.clear();
    text.value = '';
    focus.requestFocus();
  }

  @override
  void onClose() {
    textCtrl.dispose();
    focus.dispose();
    super.onClose();
  }
}
