import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const KarenApp());
}

class KarenApp extends StatelessWidget {
  const KarenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Karen Fen Bilimleri Asistanı',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const KarenHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class KarenHomePage extends StatefulWidget {
  const KarenHomePage({super.key});

  @override
  State<KarenHomePage> createState() => _KarenHomePageState();
}

class _KarenHomePageState extends State<KarenHomePage> {
  // İstersen GitHub Secrets üzerinden --dart-define ile de verilebilir
  String apiAnahtari = const String.fromEnvironment('GEMINI_API_KEY');

  final TextEditingController _soruController = TextEditingController();
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  String aktifMod = "Normal Mod";
  String durumMesaji = "Merhaba! Fen Bilimleri hakkında soru sorabilir veya mikrofona dokunabilirsin.";
  bool suHatirlaticisiAktif = true;
  bool sesliYanitAktif = true;
  bool dinliyorMu = false;
  bool yukleniyorMu = false;

  Timer? _suZamanlayici;

  final 
    
