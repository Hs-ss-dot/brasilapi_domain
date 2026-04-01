import 'package:flutter/material.dart';
import '../../../core/utils/domain_status_helper.dart';

class StatusBadge extends StatelessWidget {
  final int? statusCode;

  const StatusBadge({super.key, this.statusCode});

  @override
  Widget build(BuildContext context) {
    final color = DomainStatusHelper.getColor(statusCode);
    final label = DomainStatusHelper.getLabel(statusCode);
    final icon = DomainStatusHelper.getIcon(statusCode);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}