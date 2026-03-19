import 'package:flutter/material.dart';
import '../models/app_models.dart';

class NavigationSidebar extends StatelessWidget {
  const NavigationSidebar({
    super.key,
    required this.selected,
    required this.expanded,
    required this.onToggleExpanded,
    required this.onSelect,
  });

  final AppSection selected;
  final bool expanded;
  final VoidCallback onToggleExpanded;
  final ValueChanged<AppSection> onSelect;

  @override
  Widget build(BuildContext context) {
    final items = <(AppSection, IconData, String)>[
      (AppSection.dashboard, Icons.dashboard_outlined, 'Dashboard'),
      (AppSection.transactions, Icons.format_list_bulleted, 'Transactions'),
      (AppSection.reports, Icons.pie_chart_outline, 'Reports'),
      (AppSection.categories, Icons.local_offer_outlined, 'Categories'),
      (AppSection.settings, Icons.settings_outlined, 'Settings'),
    ];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: expanded ? 236 : 88,
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        border: Border(right: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Column(
        crossAxisAlignment:
            expanded ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          _SidebarButton(
            icon: Icons.drag_handle_rounded,
            label: '',
            expanded: expanded,
            active: false,
            onTap: onToggleExpanded,
          ),
          const SizedBox(height: 18),
          for (final item in items) ...[
            _SidebarButton(
              icon: item.$2,
              label: item.$3,
              expanded: expanded,
              active: selected == item.$1,
              onTap: () => onSelect(item.$1),
            ),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _SidebarButton extends StatelessWidget {
  const _SidebarButton({
    required this.icon,
    required this.label,
    required this.expanded,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool expanded;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = active ? const Color(0xFFE7EFFD) : Colors.transparent;
    final fg = active ? const Color(0xFF2563EB) : const Color(0xFF64748B);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: expanded ? 12 : 0),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          width: expanded ? double.infinity : 56,
          height: 56,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: expanded && label.isNotEmpty
              ? Row(
                  children: [
                    const SizedBox(width: 16),
                    Icon(icon, color: fg),
                    const SizedBox(width: 12),
                    Text(
                      label,
                      style: TextStyle(
                        color: fg,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                )
              : Center(child: Icon(icon, color: fg)),
        ),
      ),
    );
  }
}
