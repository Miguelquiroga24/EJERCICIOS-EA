# AI_LOG · Ejercicio Seminario Flutter (chat sencillo)

Herramienta: Claude Code (Anthropic). Modelo: Claude Opus 5.5.

Ejercicio: hacer un chat sencillo sin websockets en el backoffice de Flutter del Seminari 9: modelo `Message` con `fromJson` y `toJson`, un `ChatProvider` con `send` que llama a `notifyListeners()`, una `ChatScreen` con `ListView.builder` y caja de texto con botón Enviar, la ruta `/chat` con `Get.toNamed` y un controlador GetX que desactiva Enviar si no hay texto. Sin `setState`.

## 1. Modelo Message

- **Pregunta:** crear el modelo del mensaje con texto, emisor y fecha.
- **Prompt:** "necesito que hagas los ejercicios de flutter y de docker porfa. los enunciados o estan en la propia entrega o en el repositorio del proyecto que hizo el seminario"
- **Incoherencias:** `DateTime` no se puede meter tal cual en un JSON, si se pasa directo el `toJson` no sirve para mandarlo a ningun sitio.
- **Solución:** `lib/models/message.dart` igual que `Author` y `Book`: en `toJson` la fecha va con `toIso8601String()` y en `fromJson` se lee con `DateTime.parse`.

## 2. ChatProvider

- **Pregunta:** guardar la lista de mensajes y avisar a la pantalla al enviar uno.
- **Prompt:** (el mismo de arriba)
- **Incoherencias:** con la lista vacia no se podia ver que los mensajes de otros salen a la izquierda, porque sin login todos los mensajes son mios.
- **Solución:** `lib/providers/chat_provider.dart` extiende `ChangeNotifier` como `BooksProvider`. Empieza con un mensaje de "admin", `send` quita espacios, ignora el texto vacio y llama a `notifyListeners()`. Se registra en el `MultiProvider` de `main.dart`.

## 3. Pantalla del chat

- **Pregunta:** hacer la `ChatScreen` con la lista de mensajes y la caja de texto.
- **Prompt:** (el mismo de arriba)
- **Incoherencias:** al probarlo en Chrome, despues de pulsar Enviar la caja perdia el foco y lo siguiente que escribias no entraba en ningun sitio.
- **Solución:** `lib/screens/chat_screen.dart` con `Scaffold`, `ListView.builder` y una burbuja que se alinea a la derecha si el emisor soy yo. El `TextField` lleva un `FocusNode` del controlador y al vaciar la caja se le vuelve a pedir el foco. Tambien se envia con Enter.

## 4. Ruta /chat

- **Pregunta:** llegar al chat con `Get.toNamed('/chat')`.
- **Prompt:** (el mismo de arriba)
- **Incoherencias:** la app no tiene ningun menu donde meter el chat, la `HomeScreen` solo tiene las pestañas de abajo.
- **Solución:** `GetPage(name: '/chat')` en `main.dart` y un `IconButton` en la cabecera de `books_screen.dart`, al lado de Nuevo, que hace `Get.toNamed('/chat')`.

## 5. Controlador GetX

- **Pregunta:** guardar lo que se escribe con `.obs` y desactivar Enviar si esta vacio.
- **Prompt:** (el mismo de arriba)
- **Incoherencias:** si solo se miraba que el texto no fuera `''`, con espacios el boton se activaba igualmente.
- **Solución:** `lib/controllers/chat_controller.dart` con `text = ''.obs` y `canSend` que hace `trim()`. El boton va dentro de un `Obx` y su `onPressed` es `null` cuando no se puede enviar. Comprobado con `flutter analyze` (sin errores nuevos), `flutter test` y probando en Chrome. No hay ningun `setState`.
