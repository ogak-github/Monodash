import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monodash/monodash.dart';

void main() {
  runApp(const MonodashDemoApp());
}

class MonodashDemoApp extends StatefulWidget {
  const MonodashDemoApp({super.key});

  @override
  State<MonodashDemoApp> createState() => _MonodashDemoAppState();
}

class _MonodashDemoAppState extends State<MonodashDemoApp> {
  bool _isDark = true;

  @override
  Widget build(BuildContext context) {
    final data = _isDark ? MonodashThemeData.dark() : MonodashThemeData.light();
    final overlayStyle = _isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    SystemChrome.setSystemUIOverlayStyle(overlayStyle);

    return MonodashTheme(
      data: data,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(useMaterial3: true),
          home: MonodashHome(
            isDark: _isDark,
            onToggleTheme: () => setState(() => _isDark = !_isDark),
          ),
        ),
      ),
    );
  }
}

class MonodashHome extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const MonodashHome({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<MonodashHome> createState() => _MonodashHomeState();
}

class _MonodashHomeState extends State<MonodashHome> {
  final _controller = TextEditingController();
  String _radioValue = 'A';
  bool _chipSelected = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);

    return Scaffold(
      backgroundColor: theme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(theme),
              const SizedBox(height: 16),
              _sectionTitle('Card', theme),
              const SizedBox(height: 8),
              const MonodashCard(
                child: Text('Ini contoh card dengan dashed border.'),
              ),
              const SizedBox(height: 16),
              _sectionTitle('Buttons', theme),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  MonodashButton(label: 'Primary', onPressed: () {}),
                  MonodashButton(label: 'Inverted', inverted: true, onPressed: () {}),
                  MonodashButton(
                    label: 'Tertiary',
                    variant: MonodashButtonVariant.tertiary,
                    onPressed: () {},
                  ),
                  MonodashButton(
                    label: 'Warning',
                    variant: MonodashButtonVariant.warning,
                    onPressed: () {},
                  ),
                  MonodashButton(
                    label: 'Error',
                    variant: MonodashButtonVariant.error,
                    onPressed: () {},
                  ),
                  const MonodashButton(label: 'Disabled'),
                ],
              ),
              const SizedBox(height: 16),
              _sectionTitle('Chips', theme),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  MonodashChip(
                    label: 'Selectable',
                    selected: _chipSelected,
                    onSelected: (value) => setState(() => _chipSelected = value),
                  ),
                  const MonodashChip(label: 'Static'),
                ],
              ),
              const SizedBox(height: 16),
              _sectionTitle('Radio', theme),
              const SizedBox(height: 8),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  MonodashRadio<String>(
                    value: 'A',
                    groupValue: _radioValue,
                    label: 'Option A',
                    onChanged: (value) => setState(() => _radioValue = value),
                  ),
                  MonodashRadio<String>(
                    value: 'B',
                    groupValue: _radioValue,
                    label: 'Option B',
                    onChanged: (value) => setState(() => _radioValue = value),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _sectionTitle('Text Field', theme),
              const SizedBox(height: 8),
              MonodashTextField(
                controller: _controller,
                hintText: 'Ketik sesuatu',
              ),
              const SizedBox(height: 16),
              _sectionTitle('Dialog', theme),
              const SizedBox(height: 8),
              MonodashButton(
                label: 'Show Dialog',
                onPressed: () => _showSampleDialog(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(MonodashThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Monodash UI Kit',
            style: theme.textStyle.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        MonodashButton(
          label: widget.isDark ? 'Light' : 'Dark',
          inverted: true,
          onPressed: widget.onToggleTheme,
        ),
      ],
    );
  }

  Widget _sectionTitle(String text, MonodashThemeData theme) {
    return Text(
      text,
      style: theme.textStyle.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  void _showSampleDialog(BuildContext context) {
    showMonodashDialog<void>(
      context: context,
      title: const Text('Konfirmasi'),
      content: const Text('Yakin mau lanjut?'),
      actions: [
        MonodashButton(
          label: 'Batal',
          onPressed: () => Navigator.of(context).pop(),
        ),
        MonodashButton(
          label: 'Lanjut',
          inverted: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
