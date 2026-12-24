import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/speech_outline.dart';
import '../state/app_state.dart';

class OutlineBuilderScreen extends StatefulWidget {
  const OutlineBuilderScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<OutlineBuilderScreen> createState() => _OutlineBuilderScreenState();
}

class _OutlineBuilderScreenState extends State<OutlineBuilderScreen> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _hookCtrl;
  late final TextEditingController _p1Ctrl;
  late final TextEditingController _p2Ctrl;
  late final TextEditingController _p3Ctrl;
  late final TextEditingController _closeCtrl;

  @override
  void initState() {
    super.initState();
    final outline = widget.appState.speechOutline;
    _titleCtrl = TextEditingController(text: outline.title);
    _hookCtrl = TextEditingController(text: outline.hook);
    _p1Ctrl = TextEditingController(text: outline.point1);
    _p2Ctrl = TextEditingController(text: outline.point2);
    _p3Ctrl = TextEditingController(text: outline.point3);
    _closeCtrl = TextEditingController(text: outline.close);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _hookCtrl.dispose();
    _p1Ctrl.dispose();
    _p2Ctrl.dispose();
    _p3Ctrl.dispose();
    _closeCtrl.dispose();
    super.dispose();
  }

  SpeechOutline _buildOutline() => SpeechOutline(
        title: _titleCtrl.text,
        hook: _hookCtrl.text,
        point1: _p1Ctrl.text,
        point2: _p2Ctrl.text,
        point3: _p3Ctrl.text,
        close: _closeCtrl.text,
      );

  Future<void> _saveOutline() async {
    await widget.appState.saveSpeechOutline(_buildOutline());
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Speech outline saved offline'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _copyOutline() async {
    final text = _buildOutline().toFormattedText();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one field before copying')),
      );
      return;
    }
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Copied speech outline to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _clearOutline() async {
    _titleCtrl.clear();
    _hookCtrl.clear();
    _p1Ctrl.clear();
    _p2Ctrl.clear();
    _p3Ctrl.clear();
    _closeCtrl.clear();
    await widget.appState.clearSpeechOutline();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Outline cleared'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Speech Outline Builder'),
        actions: [
          IconButton(
            tooltip: 'Copy outline',
            icon: const Icon(Icons.copy_rounded),
            onPressed: _copyOutline,
          ),
          IconButton(
            tooltip: 'Clear outline',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: _clearOutline,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          Text(
            'Draft a clear 3-part talk structure (Hook, 3 Key Points, Close). Saved automatically on this device when you tap Save.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(
              labelText: 'Talk Title / Topic',
              hintText: 'e.g., Why Small Daily Habits Stick',
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _hookCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Opening Hook',
              hintText: 'Question, surprising fact, or vivid moment...',
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Key Points (Rule of Three)',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _p1Ctrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Point 1',
              hintText: 'Main idea + short example',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _p2Ctrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Point 2',
              hintText: 'Supporting idea + short example',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _p3Ctrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Point 3',
              hintText: 'Practical takeaway + short example',
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _closeCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Closing Call-to-Action',
              hintText: 'Echo your hook and state one clear next step...',
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: _saveOutline,
            icon: const Icon(Icons.save_rounded),
            label: const Text('Save Outline Offline'),
          ),
        ),
      ),
    );
  }
}
