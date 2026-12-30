import 'package:material_ui/material_ui.dart';

import '../constants/ig_palette.dart';

class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IgPalette.background,
      appBar: AppBar(
        backgroundColor: IgPalette.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            color: IgPalette.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.hourglass_empty_rounded,
              size: 42,
              color: IgPalette.textMuted,
            ),
            const SizedBox(height: 12),
            Text(
              '$title — Coming Soon',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: IgPalette.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'This tab is scheduled after auth verification.',
              style: TextStyle(fontSize: 13, color: IgPalette.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
