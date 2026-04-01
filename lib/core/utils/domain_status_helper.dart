import 'package:flutter/material.dart';

class DomainStatusHelper {
  DomainStatusHelper._();

  static const Map<int, String> _statusLabels = {
    0: 'Disponível',
    1: 'Disponível com tickets concorrentes',
    2: 'Já registrado',
    3: 'Indisponível',
    4: 'Inválido',
    5: 'Aguardando processo de liberação',
    6: 'Em processo de liberação',
    7: 'Em processo de liberação com tickets concorrentes',
    8: 'Erro',
    9: 'Processo competitivo de liberação',
    10: 'Desconhecido',
  };

  static const Map<int, Color> _statusColors = {
    0: Color(0xFF2E7D32),  // verde escuro - disponível
    1: Color(0xFF558B2F),  // verde oliva - disponível com ressalvas
    2: Color(0xFFC62828),  // vermelho - registrado
    3: Color(0xFFB71C1C),  // vermelho escuro - indisponível
    4: Color(0xFF6A1B9A),  // roxo - inválido
    5: Color(0xFFE65100),  // laranja escuro
    6: Color(0xFFF57C00),  // laranja
    7: Color(0xFFFF8F00),  // âmbar
    8: Color(0xFF37474F),  // cinza escuro - erro
    9: Color(0xFF1565C0),  // azul - competitivo
    10: Color(0xFF546E7A), // cinza azulado - desconhecido
  };

  static const Map<int, IconData> _statusIcons = {
    0: Icons.check_circle_rounded,
    1: Icons.check_circle_outline_rounded,
    2: Icons.lock_rounded,
    3: Icons.block_rounded,
    4: Icons.error_rounded,
    5: Icons.hourglass_top_rounded,
    6: Icons.hourglass_bottom_rounded,
    7: Icons.hourglass_full_rounded,
    8: Icons.warning_rounded,
    9: Icons.compare_arrows_rounded,
    10: Icons.help_rounded,
  };

  static String getLabel(int? statusCode) {
    if (statusCode == null) return 'Desconhecido';
    return _statusLabels[statusCode] ?? 'Desconhecido';
  }

  static Color getColor(int? statusCode) {
    if (statusCode == null) return _statusColors[10]!;
    return _statusColors[statusCode] ?? _statusColors[10]!;
  }

  static IconData getIcon(int? statusCode) {
    if (statusCode == null) return _statusIcons[10]!;
    return _statusIcons[statusCode] ?? _statusIcons[10]!;
  }

  static bool isAvailable(int? statusCode) =>
      statusCode == 0 || statusCode == 1;
}