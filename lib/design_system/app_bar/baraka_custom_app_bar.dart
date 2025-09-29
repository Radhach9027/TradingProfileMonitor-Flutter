import 'package:flutter/material.dart';

class BarakaCustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const BarakaCustomAppBar({
    super.key,
    required this.userName,
    required this.netValueDisplay,
    required this.pnlDisplay,
    required this.pnlPercentDisplay,
    required this.pnlColor,
    this.avatar,
    this.isArabic = false,
    this.onLanguageToggle,
    this.backgroundGradient,
    this.bottomBorderColor,
  });

  final String userName;
  final String netValueDisplay;
  final String pnlDisplay;
  final String pnlPercentDisplay;
  final Color pnlColor;
  final ImageProvider? avatar;
  final bool isArabic;
  final VoidCallback? onLanguageToggle;
  final Gradient? backgroundGradient;
  final Color? bottomBorderColor;

  @override
  Size get preferredSize => const Size.fromHeight(140);

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0,
      color: Colors.transparent,
      child: Container(
        height: preferredSize.height,
        decoration: BoxDecoration(
          gradient:
              backgroundGradient ??
              const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE3F2FD), Color(0xFFFFFFFF)],
              ),
          border: Border(
            bottom: BorderSide(
              color: bottomBorderColor ?? Colors.black12,
              width: 0.5,
            ),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: avatar,
                  child: avatar == null
                      ? const Icon(Icons.person, size: 18)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    userName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onLanguageToggle, // 👈 fires outside callback
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isArabic ? 'AR' : 'EN',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _Metric(
                    value: netValueDisplay,
                    label: 'Net Value',
                    valueStyle: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                    labelStyle: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _Metric(
                    alignEnd: true,
                    value: pnlDisplay,
                    trailing: Text(
                      '  ($pnlPercentDisplay)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: pnlColor,
                      ),
                    ),
                    label: 'PnL (PnL %)',
                    valueStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: pnlColor,
                    ),
                    labelStyle: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.value,
    required this.label,
    this.valueStyle,
    this.labelStyle,
    this.trailing,
    this.alignEnd = false,
  });

  final String value;
  final String label;
  final TextStyle? valueStyle;
  final TextStyle? labelStyle;
  final Widget? trailing;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: alignEnd
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(value, style: valueStyle),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 4),
        Text(label, style: labelStyle),
      ],
    );
  }
}
