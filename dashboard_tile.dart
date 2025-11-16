import 'package:flutter/material.dart';

class DashboardTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final int? badgeCount;
  final VoidCallback? onTap;

  const DashboardTile({
    Key? key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.badgeCount,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        cs.primary.withOpacity(0.98),
        cs.primaryContainer.withOpacity(0.9)
      ],
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: cs.onPrimary.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, size: 26, color: cs.onPrimary),
                  ),
                  const Spacer(),
                  if (badgeCount != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: cs.secondaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        badgeCount.toString(),
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: cs.onSecondary),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(title,
                  style: theme.textTheme.titleLarge
                      ?.copyWith(color: cs.onPrimary)),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(subtitle!,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: cs.onPrimary.withOpacity(0.9))),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
