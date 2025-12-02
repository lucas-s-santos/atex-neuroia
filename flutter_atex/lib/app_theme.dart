// lib/app_theme.dart

import 'package:flutter/material.dart';

// ===========================================================================
// CLASSE DE CORES (Traduzido do Guia de Estilo)
// ===========================================================================
class AppColors {
  // Cores Primárias
  static const Color azulPrincipal = Color(0xFF006FFF);
  static const Color roxoPrincipal = Color(0xFF370199);

  // COR DE AÇÃO - MUDANÇA PRINCIPAL AQUI!
  // Agora, a cor de ação principal do app será o azul.
  static const Color corDeAcao = azulPrincipal;

  // Mantemos a cor roxa antiga caso seja necessária em outro lugar
  static const Color roxoAntigo = Color(0xFF5A3B8A);

  // Cores Neutras
  static const Color neutro700 = Color(0xFF0C0C12); // Texto principal escuro
  static const Color neutro600 = Color(0xFF4C4B67);
  static const Color neutro500 = Color(0xFF7A7A99); // Textos de apoio
  static const Color neutro400 = Color(0xFFADADCC);
  static const Color neutro300 = Color(0xFFC3C3D9);
  static const Color neutro200 = Color(0xFFE4E4F2); // Bordas, divisores
  static const Color neutro100 = Color(0xFFF8F8FC); // Fundo/Base claro
  static const Color neutro000 = Color(0xFFFEFEFF); // Fundo/Base branco
}

// ===========================================================================
// CLASSE DE ESTILOS DE TEXTO (Traduzido do Guia de Estilo)
// ===========================================================================
class AppTextStyles {
  // Headings (Títulos)
  static const TextStyle heading32 = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w600, // SemiBold
    fontSize: 32,
    height: 1.2,
    color: AppColors.neutro700,
  );

  // Body (Textos de Leitura)
  static const TextStyle body18 = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500, // Medium
    fontSize: 18,
    height: 1.4,
    color: AppColors.neutro600,
  );

  static const TextStyle body16 = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500, // Medium
    fontSize: 16,
    height: 1.6,
    color: AppColors.neutro500,
  );

  // Outros
  static const TextStyle button = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w600, // SemiBold
    fontSize: 16,
    color: Colors.white, // Geralmente branco em botões coloridos
  );
}
