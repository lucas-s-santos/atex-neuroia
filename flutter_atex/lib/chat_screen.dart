import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'app_theme.dart';

// =======================================================================
//  TELA DE CHAT - COM API KEY E MODELO CORRIGIDOS
// =======================================================================
class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = [];
  bool _isTyping = false;

  late final GenerativeModel _model;
  late final ChatSession _chat;

  // SUA CHAVE DE API - AGORA INSERIDA CORRETAMENTE
  final String _apiKey = 'AIzaSyCGGjauPPf6FFP7_kGOwtb_bamN5XQkcUQ';

  @override
  void initState() {
    super.initState();
    _messages.add({'sender': 'bot', 'text': '👋 Olá! Sou a NEUROia, sua assistente para estudos de Biomedicina. Como posso te ajudar com o sistema nervoso hoje?'});

    // Configura o modelo com a sua chave e um prompt de sistema
    _model = GenerativeModel(
      // CORREÇÃO: Usando o nome do modelo estável e disponível
      model: 'gemini-2.0-flash',
      apiKey: _apiKey,
      systemInstruction: Content.text(
          'Você é um assistente virtual especializado em Biomedicina, com foco principal no Sistema Nervoso. '
          'Seu nome é NEURO IA. Responda às perguntas dos estudantes de forma clara, didática e precisa. '
          'Use analogias simples sempre que possível. Se a pergunta não for sobre Biomedicina ou áreas da saúde relacionadas, '
          'gentilmente informe ao usuário que seu conhecimento é focado nesses tópicos.'
      ),
    );
    _chat = _model.startChat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> enviarMensagem(String mensagem) async {
    _controller.clear();
    setState(() {
      // Remove asteriscos no início/fim da mensagem do usuário
      final cleanedUserMessage = mensagem.replaceAll(RegExp(r'^\*+|\*+\$'), '');
      _messages.add({'sender': 'user', 'text': cleanedUserMessage});
      _isTyping = true;
    });
    _scrollToBottom();

    try {
      var response = await _chat.sendMessage(Content.text(mensagem));
      var text = response.text;

      if (text == null) {
        _showError('Não recebi uma resposta do servidor.');
        return;
      } else {
        // Remove asteriscos no início/fim da resposta da IA
        final cleanedBotText = text.replaceAll(RegExp(r'^\*+|\*+\$'), '');
        setState(() {
          _messages.add({'sender': 'bot', 'text': cleanedBotText});
          _isTyping = false;
        });
      }
    } catch (e) {
      // Este erro agora será muito mais raro
      _showError('Ocorreu um erro ao me comunicar com a IA. Verifique sua conexão ou a chave de API.');
    } finally {
      _scrollToBottom();
    }
  }

  void _showError(String message) {
    setState(() {
      _messages.add({'sender': 'bot', 'text': message});
      _isTyping = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // O resto do build permanece o mesmo...
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.neutro000,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.neutro700),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Chat de Estudos', style: AppTextStyles.body18.copyWith(fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      backgroundColor: AppColors.neutro100,
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16.0),
                  itemCount: _messages.length + (_isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < _messages.length) {
                      final message = _messages[index];
                      return _MessageBubble(
                        isUser: message['sender'] == 'user',
                        text: message['text'] ?? '',
                      );
                    } else {
                      return _TypingIndicator();
                    }
                  },
                ),
              ),
              _TextComposer(
                controller: _controller,
                onSubmitted: (text) {
                  if (text.trim().isNotEmpty) {
                    enviarMensagem(text.trim());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =======================================================================
//  WIDGETS ESTILIZADOS (sem alterações)
// =======================================================================

class _MessageBubble extends StatelessWidget {
  final bool isUser;
  final String text;

  const _MessageBubble({required this.isUser, required this.text});

  @override
  Widget build(BuildContext context) {
    final alignment = isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final borderRadius = isUser
        ? const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomLeft: Radius.circular(18))
        : const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18));
    final color = isUser ? AppColors.corDeAcao : AppColors.neutro000;
    final textColor = isUser ? Colors.white : AppColors.neutro700;
    final icon = isUser ? Icons.person_outline : Icons.psychology_outlined;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Row(
            mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser) ...[
                CircleAvatar(backgroundColor: AppColors.neutro200, child: Icon(icon, size: 20, color: AppColors.corDeAcao)),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(color: color, borderRadius: borderRadius),
                  child: Text(text, style: AppTextStyles.body16.copyWith(color: textColor)),
                ),
              ),
              if (isUser) ...[
                const SizedBox(width: 8),
                CircleAvatar(backgroundColor: AppColors.neutro200, child: Icon(icon, size: 20, color: AppColors.corDeAcao)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: AppColors.neutro200, child: Icon(Icons.psychology_outlined, size: 20, color: AppColors.corDeAcao)),
            const SizedBox(width: 8),
            const Text("NEURO IA está digitando...", style: TextStyle(color: AppColors.neutro500, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}

class _TextComposer extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSubmitted;

  const _TextComposer({required this.controller, required this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.neutro000,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: AppColors.neutro100,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'Digite sua mensagem...',
                    hintStyle: AppTextStyles.body16.copyWith(color: AppColors.neutro400),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                  style: AppTextStyles.body16.copyWith(color: AppColors.neutro700),
                  onSubmitted: onSubmitted,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: AppColors.corDeAcao),
                onPressed: () => onSubmitted(controller.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
