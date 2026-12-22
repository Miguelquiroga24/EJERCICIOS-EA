import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../controllers/chat_controller.dart';
import '../models/message.dart';
import '../providers/chat_provider.dart';
import '../theme/app_colors.dart';

// Pantalla del chat. Los mensajes vienen del ChatProvider y
// el texto que se está escribiendo del ChatController (GetX)
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();
    final c = Get.put(ChatController());

    void sendMessage() {
      if (!c.canSend) return;
      provider.send(c.text.value);
      c.clear();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Chat', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.messages.length,
              itemBuilder: (_, i) => _MessageBubble(message: provider.messages[i]),
            ),
          ),

          // Caja de texto y botón Enviar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: c.textCtrl,
                      focusNode: c.focus,
                      onChanged: (value) => c.text.value = value,
                      onSubmitted: (_) => sendMessage(),
                      decoration: const InputDecoration(
                        hintText: 'Escribe un mensaje...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  // Obx: solo se repinta el botón cuando cambia el texto.
                  // onPressed a null deja el botón desactivado
                  Obx(
                    () => TextButton(
                      onPressed: c.canSend ? sendMessage : null,
                      child: const Text('Enviar', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Burbuja de un mensaje: los míos a la derecha y en azul, los demás a la izquierda
class _MessageBubble extends StatelessWidget {
  final Message message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final mine = message.sender == myName;
    final hour =
        '${message.date.hour.toString().padLeft(2, '0')}:${message.date.minute.toString().padLeft(2, '0')}';

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        constraints: const BoxConstraints(maxWidth: 280),
        decoration: BoxDecoration(
          color: mine ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: mine ? null : Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (!mine)
              Text(
                message.sender,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.indigo,
                ),
              ),
            Text(
              message.text,
              style: TextStyle(color: mine ? Colors.white : AppColors.text),
            ),
            const SizedBox(height: 2),
            Text(
              hour,
              style: TextStyle(
                fontSize: 11,
                color: mine ? Colors.white70 : AppColors.textSoft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
