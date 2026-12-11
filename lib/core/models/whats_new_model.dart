import 'package:flutter/material.dart';
import '../services/app_version_service.dart';
import '../theme/app_colors.dart';

/// Categories for release notes highlights and changes.
enum WhatsNewCategory {
  feature(
    label: 'NEW',
    icon: Icons.stars_rounded,
    color: AppColors.primary,
    bgColor: AppColors.sand,
    textColor: AppColors.primary,
  ),
  improvement(
    label: 'IMPROVED',
    icon: Icons.bolt_rounded,
    color: AppColors.amber,
    bgColor: AppColors.amberLight,
    textColor: AppColors.amberText,
  ),
  security(
    label: 'PRIVACY & SECURITY',
    icon: Icons.shield_rounded,
    color: AppColors.green,
    bgColor: AppColors.greenBg,
    textColor: AppColors.green,
  ),
  fix(
    label: 'REFINED',
    icon: Icons.handyman_rounded,
    color: AppColors.blue,
    bgColor: AppColors.blueLight,
    textColor: AppColors.blue,
  );

  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final Color textColor;

  const WhatsNewCategory({
    required this.label,
    required this.icon,
    required this.color,
    required this.bgColor,
    required this.textColor,
  });
}

/// A distinct highlight item within a release update.
class WhatsNewItem {
  final String title;
  final String description;
  final WhatsNewCategory category;
  final String? highlightTag;
  final IconData? iconOverride;

  const WhatsNewItem({
    required this.title,
    required this.description,
    this.category = WhatsNewCategory.feature,
    this.highlightTag,
    this.iconOverride,
  });

  IconData get effectiveIcon => iconOverride ?? category.icon;
}

/// Fully parsed release notes representation for presentation in UI.
class ReleaseNotesData {
  final SemanticVersion version;
  final DateTime? releaseDate;
  final String tagline;
  final List<WhatsNewItem> items;

  const ReleaseNotesData({
    required this.version,
    this.releaseDate,
    required this.tagline,
    required this.items,
  });

  /// Dynamically parses raw release notes text (e.g. from Supabase remote config)
  /// into structured [WhatsNewItem] entries with a generic fallback when empty.
  factory ReleaseNotesData.parse({
    required SemanticVersion version,
    String? rawNotes,
    DateTime? releaseDate,
  }) {
    if (rawNotes == null || rawNotes.trim().isEmpty) {
      return ReleaseNotesData(
        version: version,
        releaseDate: releaseDate,
        tagline: 'Release v${version.displayVersion}',
        items: const [],
      );
    }

    final lines = rawNotes
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();

    final parsedItems = <WhatsNewItem>[];

    for (final line in lines) {
      // Remove leading bullet characters
      final cleanLine = line.replaceFirst(RegExp(r'^[-*•]\s*'), '').trim();
      if (cleanLine.isEmpty) continue;

      WhatsNewCategory cat = WhatsNewCategory.feature;
      String? tag;
      String content = cleanLine;

      // Check category tags like [NEW], [FEAT], [IMPROVE], [PERF], [SEC], [FIX]
      final tagMatch = RegExp(r'^\[([A-Za-z0-9_-]+)\]\s*(.*)$').firstMatch(cleanLine);
      if (tagMatch != null) {
        final rawTag = tagMatch.group(1)!.toUpperCase();
        content = tagMatch.group(2)!.trim();
        tag = rawTag;

        if (rawTag.contains('NEW') || rawTag.contains('FEAT')) {
          cat = WhatsNewCategory.feature;
        } else if (rawTag.contains('IMP') || rawTag.contains('PERF')) {
          cat = WhatsNewCategory.improvement;
        } else if (rawTag.contains('SEC') || rawTag.contains('PRIV')) {
          cat = WhatsNewCategory.security;
        } else if (rawTag.contains('FIX') || rawTag.contains('BUG')) {
          cat = WhatsNewCategory.fix;
        }
      } else {
        // Keyword heuristics if no bracket tag is present
        final lower = cleanLine.toLowerCase();
        if (lower.contains('fix') || lower.contains('resolved') || lower.contains('crash')) {
          cat = WhatsNewCategory.fix;
          tag = 'FIX';
        } else if (lower.contains('optim') || lower.contains('faster') || lower.contains('improve')) {
          cat = WhatsNewCategory.improvement;
          tag = 'PERFORMANCE';
        } else if (lower.contains('security') || lower.contains('privacy') || lower.contains('encrypt')) {
          cat = WhatsNewCategory.security;
          tag = 'SECURITY';
        } else {
          cat = WhatsNewCategory.feature;
        }
      }

      // Split title and description if contains ':'
      String title = content;
      String description = '';

      if (content.contains(':')) {
        final parts = content.split(':');
        title = parts[0].trim();
        description = parts.sublist(1).join(':').trim();
      } else if (content.contains(' - ')) {
        final parts = content.split(' - ');
        title = parts[0].trim();
        description = parts.sublist(1).join(' - ').trim();
      }

      parsedItems.add(WhatsNewItem(
        title: title,
        description: description,
        category: cat,
        highlightTag: tag,
      ));
    }

    if (parsedItems.isEmpty) {
      return ReleaseNotesData(
        version: version,
        releaseDate: releaseDate,
        tagline: 'Release v${version.displayVersion}',
        items: const [],
      );
    }

    return ReleaseNotesData(
      version: version,
      releaseDate: releaseDate,
      tagline: 'Discover what is new in version ${version.displayVersion}',
      items: parsedItems,
    );
  }
}
