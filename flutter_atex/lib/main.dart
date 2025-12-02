import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'chat_screen.dart';
import 'app_theme.dart';

void main() {
  runApp(const ChatBioApp());
}

class ChatBioApp extends StatelessWidget {
  const ChatBioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NEUROia', // Título atualizado
      theme: ThemeData(fontFamily: 'Inter'),
      home: const HomePage(),
    );
  }
}

// =======================================================================
//  PÁGINA PRINCIPAL (HOME)
// =======================================================================
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usando um AppBar para a barra de navegação superior
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.neutro000,
        elevation: 1,
        toolbarHeight: 80,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ==================================================
              //  MUDANÇA: Usando o novo widget de logo "NEUROia"
              // ==================================================
              const NeuroIaLogo(),
              
              // Botão para o site da Unifenas
              ElevatedButton(
                onPressed: () async {
                  final Uri url = Uri.parse('https://www.unifenas.br/' );
                  if (!await launchUrl(url)) {
                    // Tratar erro se não conseguir abrir a URL
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.corDeAcao,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Conheça a Unifenas'),
              ),
            ],
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 900) {
            return const WebLayout();
          } else {
            return const MobileLayout();
          }
        },
      ),
    );
  }
}

// =======================================================================
//  LAYOUTS WEB E MOBILE
// =======================================================================

class WebLayout extends StatelessWidget {
  const WebLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.neutro100, AppColors.neutro000],
        ),
      ),
      child: const Row(
        children: [
          Expanded(flex: 55, child: BiomedWelcomeContent()),
          Expanded(flex: 45, child: RightColumnImage()),
        ],
      ),
    );
  }
}

class MobileLayout extends StatelessWidget {
  const MobileLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.neutro100, AppColors.neutro000],
        ),
      ),
      child: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Column(
            children: [
              BiomedWelcomeContent(),
              SizedBox(height: 40),
              RightColumnImage(),
            ],
          ),
        ),
      ),
    );
  }
}

// =======================================================================
//  WIDGETS DE CONTEÚDO
// =======================================================================

class BiomedWelcomeContent extends StatelessWidget {
  const BiomedWelcomeContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60.0, vertical: 60.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Seu Assistente Pessoal para\nEstudos de Biomedicina',
            style: AppTextStyles.heading32.copyWith(fontSize: 40, height: 1.3),
          ),
          const SizedBox(height: 24),
          Text(
            'Fui criado para ajudar você a entender tudo sobre o sistema nervoso de forma simples e direta.',
            style: AppTextStyles.body18.copyWith(color: AppColors.neutro600, fontSize: 20),
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.corDeAcao,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              elevation: 5,
              shadowColor: AppColors.corDeAcao.withOpacity(0.4),
            ),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Iniciar Chat', style: AppTextStyles.button),
          ),
        ],
      ),
    );
  }
}

class RightColumnImage extends StatefulWidget {
  const RightColumnImage({Key? key}) : super(key: key);

  @override
  _RightColumnImageState createState() => _RightColumnImageState();
}

class _RightColumnImageState extends State<RightColumnImage> with SingleTickerProviderStateMixin {
  late final AnimationController _rotationController;
  int _imageIndex = 0;
  final List<String> _images = ['assets/imagemulher.png', 'assets/imagemhomem.png'];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      setState(() {
        _imageIndex = (_imageIndex + 1) % _images.length;
      });
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 1500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: Image.asset(
            _images[_imageIndex],
            key: ValueKey<int>(_imageIndex),
            fit: BoxFit.contain,
          ),
        ),
        Positioned(
          bottom: 40,
          right: 40,
          child: RotationTransition(
            turns: _rotationController,
            child: Image.asset('assets/logo_unifenas.png', width: 120),
          ),
        ),
      ],
    );
  }
}

// =======================================================================
//  NOVO WIDGET DO LOGO "NEUROia"
// =======================================================================
class NeuroIaLogo extends StatelessWidget {
  const NeuroIaLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Parte "NEURO"
        const Text(
          'NEURO',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700, // Bold
            fontSize: 28,
            color: AppColors.neutro700,
            height: 1,
          ),
        ),
        const SizedBox(width: 4),
        // Parte "ia"
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.corDeAcao, // Azul principal
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'ia',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700, // Bold
              fontSize: 24,
              color: Colors.white,
              height: 1.1,
            ),
          ),
        ),
      ],
    );
  }
}
