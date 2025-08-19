
import 'dart:async';
class ChatService {
  final _controller = StreamController<String>.broadcast();
  Stream<String> get messages => _controller.stream;
  void send(String text) { _controller.add(text); }
}
