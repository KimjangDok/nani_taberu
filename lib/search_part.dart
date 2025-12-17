import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MenuSearchScreen extends StatefulWidget {
  final String menuName;

  const MenuSearchScreen({super.key, required this.menuName});

  @override
  State<MenuSearchScreen> createState() => _MenuSearchScreenState();
}

class _MenuSearchScreenState extends State<MenuSearchScreen> {
  @override
  void initState() {
    super.initState();
    _launchMaps();
  }

  //  グーグルマップ実行
  Future<void> _launchMaps() async {
    // Wait for the animation to complete roughly before launching
    await Future.delayed(const Duration(milliseconds: 600));
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${widget.menuName}',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not launch map for ${widget.menuName}'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("検索中...")),
      body: Center(
        child: Hero(
          tag: widget.menuName,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 200,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.menuName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const CircularProgressIndicator(),
                  const SizedBox(height: 10),
                  const Text(
                    "Google Maps 実行中...",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
