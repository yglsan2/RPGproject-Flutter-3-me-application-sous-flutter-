import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Titre de section style manuscrit (sans icône Material) + ligne décorative optionnelle.
class ManuscriptSectionHeader extends StatelessWidget {
  final String title;
  final bool showDivider;

  const ManuscriptSectionHeader({
    super.key,
    required this.title,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTheme.manuscriptSectionTitle(context),
        ),
        if (showDivider) ...[
          const SizedBox(height: 8),
          _ManuscriptDivider(),
        ],
      ],
    );
  }
}

/// Ligne décorative double trait style manuscrit.
class _ManuscriptDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 2,
          width: 24,
          color: AppTheme.medievalBronze.withValues(alpha: 0.5),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 1,
            color: AppTheme.medievalGold.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          height: 2,
          width: 24,
          color: AppTheme.medievalBronze.withValues(alpha: 0.5),
        ),
      ],
    );
  }
}
