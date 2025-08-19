
import 'package:flutter/material.dart';
import '../services/voice_service.dart';
import '../services/chat_service.dart';
import '../utils/l10n.dart';

class ChannelScreen extends StatefulWidget {
  final String username;
  final String langCode;
  const ChannelScreen({super.key, required this.username, required this.langCode});

  @override State<ChannelScreen> createState() => _ChannelScreenState();
}

class _ChannelScreenState extends State<ChannelScreen> {
  final _channelCtrl = TextEditingController(text: '1');
  final _chatCtrl = TextEditingController();
  final _chat = ChatService();
  final _voice = VoiceService();
  final _messages = <String>[];
  bool _isFav = false;

  @override void initState() {
    super.initState();
    _chat.messages.listen((m){ setState(()=> _messages.add(m)); });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<L10n>(
      future: L10n.load(widget.langCode),
      builder: (context, snap) {
        final t = snap.data;
        final rtl = widget.langCode == 'ar' || widget.langCode == 'ku' || widget.langCode == 'tr';
        return Directionality(
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(title: Text(t?.t('channel') ?? 'Channel'), actions: [
              IconButton(
                icon: Icon(_isFav ? Icons.star : Icons.star_border),
                onPressed: () => setState(()=> _isFav = !_isFav),
                tooltip: _isFav ? (t?.t('remove_fav') ?? 'Remove favorite') : (t?.t('add_fav') ?? 'Add favorite'),
              )
            ]),
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _channelCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(labelText: t?.t('enter_channel') ?? 'Enter channel'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(onPressed: () => setState((){}), child: const Text('Join'))
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Align(alignment: Alignment.centerLeft, child: Text(t?.t('connect_wifi') ?? 'Ensure same Wi‑Fi')),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      reverse: true,
                      itemCount: _messages.length,
                      itemBuilder: (_, i){
                        final msg = _messages[_messages.length - 1 - i];
                        return ListTile(title: Text(msg));
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _chatCtrl,
                            decoration: InputDecoration(hintText: t?.t('chat_placeholder') ?? 'Type a message…'),
                            onSubmitted: (_) => _send(t),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(icon: const Icon(Icons.send), onPressed: () => _send(t)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
            floatingActionButton: GestureDetector(
              onLongPressStart: (_) async { await _voice.startTransmit(int.tryParse(_channelCtrl.text) ?? 1); setState((){}); },
              onLongPressEnd: (_) async { await _voice.stopTransmit(); setState((){}); },
              child: FloatingActionButton.extended(
                onPressed: (){},
                icon: Icon(_voice.transmitting ? Icons.mic : Icons.mic_none),
                label: Text(t?.t('push_to_talk') ?? 'Push to Talk'),
              ),
            ),
          ),
        );
      },
    );
  }

  void _send(L10n? t){
    if(_chatCtrl.text.trim().isEmpty) return;
    final ch = _channelCtrl.text.trim();
    _chat.send("[CH $ch] ${widget.username}: ${_chatCtrl.text.trim()}");
    _chatCtrl.clear();
  }
}
