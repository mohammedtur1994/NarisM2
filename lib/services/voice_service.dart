
import 'dart:async';
class VoiceService {
  bool transmitting = false;
  Future<void> startTransmit(int channel) async { transmitting = true; }
  Future<void> stopTransmit() async { transmitting = false; }
}
