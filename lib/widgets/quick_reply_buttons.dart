import 'package:flutter/material.dart';

class QuickReplyButtons extends StatelessWidget {
  final List<String> options;
  final Function(String) onSelected;

  const QuickReplyButtons({
    super.key,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      alignment: WrapAlignment.end,
      children: options.map((option) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: ActionChip(
            label: Text(
              option,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: const Color(0xFF9B87F0),
            onPressed: () => onSelected(option),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
              side: BorderSide.none,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          ),
        );
      }).toList(),
    );
  }
}
