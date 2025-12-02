import 'package:flutter/material.dart';

void main() {
  runApp(const PreviewApp());
}

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});

  static const Color headerLight = Color(0xFFF0E7FF);
  static const Color accentPurple = Color(0xFF6F3FA8);
  static const Color pageBg = Color(0xFFF9F5FB);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text previewer',
      theme: ThemeData(
        primaryColor: accentPurple,
        colorScheme: ColorScheme.fromSeed(seedColor: accentPurple),
        useMaterial3: false,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _textController = TextEditingController(text: '');
  double _fontSize = 32;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _openPreview() async {
    final text = _textController.text;
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => PreviewScreen(text: text, fontSize: _fontSize),
      ),
    );

    // Handle returned result
    if (result == 'ok') {
      _showMessage('Cool!', showRobot: true);
    } else if (result == 'cancel') {
      _showMessage('Let’s try something else', showRobot: true);
    } else {
      // result == null => user navigated back without pressing Ok/Cancel
      _showMessage("Don't know what to say", showRobot: true);
    }
  }

  void _showMessage(String message, {bool showRobot = false}) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showRobot) ...[
                  Image.network(
                    'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090',
                    height: 64,
                    errorBuilder: (_, __, ___) => const Icon(Icons.android, size: 64),
                  ),
                  const SizedBox(height: 12),
                ],
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('OK'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PreviewApp.headerLight,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
      ),
      padding: const EdgeInsets.only(top: 18, bottom: 18),
      child: const Center(
        child: Text(
          'Text previewer',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Layout similar to provided screenshots: light background, purple header, centered form
    return Scaffold(
      backgroundColor: PreviewApp.pageBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
                  child: Column(
                    children: [
                      const SizedBox(height: 18),
                      // Input card
                      Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Text', style: TextStyle(fontSize: 12, color: Colors.black54)),
                              const SizedBox(height: 8),
                              TextField(
                                controller: _textController,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                ),
                                minLines: 1,
                                maxLines: 3,
                              ),
                              const SizedBox(height: 12),
                              Text('Enter some text', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Text('Font size:', style: TextStyle(fontSize: 14)),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Slider(
                                      value: _fontSize,
                                      min: 12,
                                      max: 96,
                                      divisions: 84,
                                      activeColor: PreviewApp.accentPurple,
                                      label: _fontSize.round().toString(),
                                      onChanged: (v) => setState(() => _fontSize = v),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text('${_fontSize.round()}'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Center(
                                child: ElevatedButton(
                                  onPressed: _openPreview,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: PreviewApp.accentPurple,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
                                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                                  ),
                                  child: const Text('Preview', style: TextStyle(fontSize: 16)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // small spacer to match visual balance
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PreviewScreen extends StatelessWidget {
  final String text;
  final double fontSize;

  const PreviewScreen({super.key, required this.text, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final displayText = text.isEmpty ? '' : text;

    return Scaffold(
      backgroundColor: PreviewApp.pageBg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: PreviewApp.headerLight,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Preview', style: TextStyle(color: Colors.black87)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
          child: Column(
            children: [
              // empty top area like screenshots
              const SizedBox(height: 18),
              Expanded(
                child: Center(
                  child: Text(
                    displayText,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: fontSize, color: Colors.black87),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Buttons centered and styled like screenshots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop('cancel'),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: PreviewApp.accentPurple, width: 1.4),
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                      foregroundColor: PreviewApp.accentPurple,
                    ),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 18),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop('ok'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PreviewApp.accentPurple,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    child: const Text('OK', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
              const SizedBox(height: 26),
            ],
          ),
        ),
      ),
    );
  }
}