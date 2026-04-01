import 'package:flutter/material.dart';
import '../../../data/models/domain_model.dart';
import '../../../core/utils/domain_status_helper.dart';
import 'status_badge.dart';

class DomainResultCard extends StatelessWidget {
  final DomainModel domain;

  const DomainResultCard({super.key, required this.domain});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = DomainStatusHelper.getColor(domain.statusCode);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.language_rounded,
                    color: statusColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        domain.fqdn,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      StatusBadge(statusCode: domain.statusCode),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Divider(height: 1),
            const SizedBox(height: 16),

            // Info fields
            if (domain.status != null)
              _InfoRow(
                icon: Icons.info_outline_rounded,
                label: 'Status',
                value: domain.status!,
              ),

            if (domain.statusCode != null)
              _InfoRow(
                icon: Icons.tag_rounded,
                label: 'Código',
                value: domain.statusCode.toString(),
              ),

            if (domain.expiresAt != null)
              _InfoRow(
                icon: Icons.event_rounded,
                label: 'Expira em',
                value: _formatDate(domain.expiresAt!),
              ),

            if (domain.publicationStatus != null)
              _InfoRow(
                icon: Icons.public_rounded,
                label: 'Publicação',
                value: domain.publicationStatus!,
              ),

            if (domain.hosts.isNotEmpty) ...[
              const SizedBox(height: 8),
              _SectionHeader(icon: Icons.dns_rounded, label: 'Hosts'),
              const SizedBox(height: 8),
              ...domain.hosts.map(
                (host) => _ChipItem(label: host, color: Colors.blue),
              ),
            ],

            if (domain.suggestions.isNotEmpty) ...[
              const SizedBox(height: 12),
              _SectionHeader(
                icon: Icons.lightbulb_outline_rounded,
                label: 'Sugestões de domínios',
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: domain.suggestions
                    .map((s) => _ChipItem(label: s, color: Colors.green))
                    .toList(),
              ),
            ],

            if (domain.reasons.isNotEmpty) ...[
              const SizedBox(height: 12),
              _SectionHeader(
                icon: Icons.block_rounded,
                label: 'Motivos de indisponibilidade',
              ),
              const SizedBox(height: 8),
              ...domain.reasons.map(
                (r) => _ChipItem(label: r, color: Colors.red),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(String raw) {
    try {
      final dt = DateTime.parse(raw);
      return '${dt.day.toString().padLeft(2, '0')}/'
          '${dt.month.toString().padLeft(2, '0')}/'
          '${dt.year}';
    } catch (_) {
      return raw;
    }
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          SizedBox(
            width: 90,
            child: Text(
              '$label:',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SectionHeader({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 16, color: theme.colorScheme.primary),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class _ChipItem extends StatelessWidget {
  final String label;
  final Color color;

  const _ChipItem({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: color.withOpacity(0.85),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}