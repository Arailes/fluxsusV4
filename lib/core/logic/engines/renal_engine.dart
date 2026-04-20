import 'dart:math';

/// Motor de cálculo para a função renal usando CKD-EPI
class RenalEngine {
  /// Calcula a Taxa de Filtração Glomerular (TFG/GFR) usando a fórmula CKD-EPI
  ///
  /// Parâmetros:
  /// - [creatinine]: Creatinina sérica em mg/dL
  /// - [age]: Idade do paciente em anos
  /// - [isFemale]: Verdadeiro se o paciente é mulher
  /// - [isBlack]: Verdadeiro se o paciente é de raça/etnia negra (fator incluído para completude, frequentemente omitido nas novas diretrizes)
  ///
  /// Retorna:
  /// - A TFG em mL/min/1.73m²
  static double calculateGFR(
    double creatinine,
    int age,
    bool isFemale,
    bool isBlack,
  ) {
    // Determinação de kappa baseada no sexo
    double kappa = isFemale ? 0.7 : 0.9;

    // Determinação de alfa baseada no sexo
    double alpha = isFemale ? -0.329 : -0.411;

    // Fator de gênero
    double genderFactor = isFemale ? 1.018 : 1.0;

    // Fator de raça (frequentemente omitido nas novas diretrizes, mas mantido para completude)
    double raceFactor = isBlack ? 1.159 : 1.0;

    // Razão creatinina/kappa
    double sCrKappa = creatinine / kappa;

    // Fórmula CKD-EPI: 141 × min(Scr/κ,1)^α × max(Scr/κ,1)^-1.209 × 0.993^age × (female factor) × (race factor)
    double gfr = 141 *
        pow(min(sCrKappa, 1), alpha) *
        pow(max(sCrKappa, 1), -1.209) *
        pow(0.993, age) *
        genderFactor *
        raceFactor;

    return gfr;
  }

  /// Classifica o estágio da doença renal crônica (DRC) baseado na TFG
  ///
  /// Estágios segundo KDIGO:
  /// - G1: >= 90 mL/min/1.73m² (Normal ou elevado)
  /// - G2: 60-89 mL/min/1.73m² (Levemente diminuído)
  /// - G3a: 45-59 mL/min/1.73m² (Levemente a moderadamente diminuído)
  /// - G3b: 30-44 mL/min/1.73m² (Moderadamente a severamente diminuído)
  /// - G4: 15-29 mL/min/1.73m² (Severamente diminuído)
  /// - G5: < 15 mL/min/1.73m² (Falência renal)
  static String classifyKidneyFunction(double gfr) {
    if (gfr >= 90) {
      return 'G1 - Normal/Aumentado';
    } else if (gfr >= 60) {
      return 'G2 - Levemente Diminuído';
    } else if (gfr >= 45) {
      return 'G3a - Leve a Moderado';
    } else if (gfr >= 30) {
      return 'G3b - Moderado a Severo';
    } else if (gfr >= 15) {
      return 'G4 - Severamente Diminuído';
    } else {
      return 'G5 - Falência Renal';
    }
  }

  /// Calcula o valor de economia para o SUS baseado no estágio renal
  /// Modelo simplificado de custo-benefício para otimização de recursos
  static double calculateSUSSavings(double gfr, int daysMonitored) {
    // Custo médio diário de monitoramento evitado por estágio renal
    // Valores em reais (R$) - baseado em análise de custos do SUS
    const double costPerDayG1 = 15.0;
    const double costPerDayG2 = 25.0;
    const double costPerDayG3 = 45.0;
    const double costPerDayG4 = 120.0;
    const double costPerDayG5 = 300.0;

    double costPerDay = costPerDayG1;

    if (gfr >= 90) {
      costPerDay = costPerDayG1;
    } else if (gfr >= 60) {
      costPerDay = costPerDayG2;
    } else if (gfr >= 45) {
      costPerDay = costPerDayG3;
    } else if (gfr >= 15) {
      costPerDay = costPerDayG4;
    } else {
      costPerDay = costPerDayG5;
    }

    // Pressuposição: detecção precoce economiza 40% dos custos potenciais
    double totalCost = costPerDay * daysMonitored;
    double savings = totalCost * 0.40;

    return savings;
  }
}
