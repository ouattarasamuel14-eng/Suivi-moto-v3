import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:webview_flutter/webview_flutter.dart';

const beige = Color(0xFFF0E4CF);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: beige,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: beige,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  runApp(const SuiviMoto());
}

class SuiviMoto extends StatelessWidget {
  const SuiviMoto({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Suivi Moto',
      debugShowCheckedModeBanner: false,
      home: Accueil(),
    );
  }
}

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(beige)
      ..addJavaScriptChannel(
        'Sauvegarde',
        onMessageReceived: (m) => _sauvegarder(m.message),
      )
      ..loadFlutterAsset('index.html');
  }

  Future<void> _repondre(String etat) {
    return controller
        .runJavaScript("window.onBackup && window.onBackup('$etat')");
  }

  String _deux(int n) => n.toString().padLeft(2, '0');

  // Partage le fichier de sauvegarde, uniquement si le téléphone est en Wi-Fi.
  Future<void> _sauvegarder(String json) async {
    try {
      final reseau = await Connectivity().checkConnectivity();
      final wifi = reseau.contains(ConnectivityResult.wifi) ||
          reseau.contains(ConnectivityResult.ethernet);
      if (!wifi) {
        await _repondre('nowifi');
        return;
      }
      final dossier = await getTemporaryDirectory();
      final d = DateTime.now();
      final nom =
          'sauvegarde-suivi-moto-${d.year}-${_deux(d.month)}-${_deux(d.day)}.json';
      final fichier = File('${dossier.path}/$nom');
      await fichier.writeAsString(json);
      final res = await Share.shareXFiles(
        [XFile(fichier.path, mimeType: 'application/json')],
        subject: 'Sauvegarde Suivi Moto',
      );
      await _repondre(
          res.status == ShareResultStatus.dismissed ? 'cancel' : 'done');
    } catch (_) {
      await _repondre('error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: beige,
      body: SafeArea(child: WebViewWidget(controller: controller)),
    );
  }
}
