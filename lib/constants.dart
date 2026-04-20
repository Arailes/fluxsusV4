/// Constantes de cores do Fluxsus
class AppColors {
  // Cores primárias (Azul e Verde do SUS)
  static const int primaryBlue = 0xFF005b9f;
  static const int secondaryGreen = 0xFF00a650;

  // Cores de status
  static const int statusHealthy = 0xFF4CAF50; // Verde
  static const int statusWarning = 0xFFFFC107; // Amarelo
  static const int statusCritical = 0xFFF44336; // Vermelho

  // Cores por estágio renal
  static const int stageG1 = 0xFF4CAF50; // Verde
  static const int stageG2 = 0xFF8BC34A; // Verde claro
  static const int stageG3a = 0xFFFFCA28; // Amarelo
  static const int stageG3b = 0xFFFFA726; // Laranja
  static const int stageG4 = 0xFFEF5350; // Vermelho claro
  static const int stageG5 = 0xFFC62828; // Vermelho escuro
}

/// Constantes de dimensões e espaçamento
class AppDimensions {
  // Padding
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;

  // Tamanhos de ícone
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;

  // Tamanhos de altura/largura comum
  static const double buttonHeight = 48.0;
  static const double cardHeight = 100.0;
}

/// Constantes de tipografia
class AppTypography {
  // Tamanhos de fonte
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;

  // Heights de linha
  static const double lineHeightSmall = 1.2;
  static const double lineHeightMedium = 1.5;
  static const double lineHeightLarge = 1.8;
}

/// Constantes de duração de animações
class AppDurations {
  static const Duration short = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration long = Duration(milliseconds: 500);
}

/// Constantes de limites e valores
class AppLimits {
  // Limites de TFG (mL/min/1.73m²)
  static const double gfrLimitG1 = 90.0;
  static const double gfrLimitG2 = 60.0;
  static const double gfrLimitG3a = 45.0;
  static const double gfrLimitG3b = 30.0;
  static const double gfrLimitG4 = 15.0;
  // G5 é < 15

  // Limites de creatinina (mg/dL)
  static const double creatinineMax = 25.0;
  static const double creatinineMin = 0.1;

  // Limites de idade (anos)
  static const int ageMin = 1;
  static const int ageMax = 150;

  // Limite de dias monitorados
  static const int daysMonitoredMax = 365;
}

/// Constantes de custos (em reais)
class AppCosts {
  // Custo médio diário por estágio renal
  static const double costPerDayG1 = 15.0;
  static const double costPerDayG2 = 25.0;
  static const double costPerDayG3 = 45.0;
  static const double costPerDayG4 = 120.0;
  static const double costPerDayG5 = 300.0;

  // Percentual de economia estimado
  static const double savingsPercentage = 0.40; // 40%
}

/// Constantes de strings e mensagens
class AppStrings {
  // Títulos
  static const String appTitle = 'Fluxsus';
  static const String appSubtitle = 'Gestor Clínico Inteligente';

  // Telas
  static const String screenDashboard = 'Dashboard';
  static const String screenCalculator = 'Calculadora';
  static const String screenPatients = 'Pacientes';
  static const String screenSettings = 'Configurações';

  // Rótulos de formário
  static const String labelCreatinine = 'Creatinina Sérica (mg/dL)';
  static const String labelAge = 'Idade (anos)';
  static const String labelIsFemale = 'Mulher';
  static const String labelIsBlack = 'Raça Negra';

  // Botões
  static const String buttonCalculate = 'Calcular TFG';
  static const String buttonSave = 'Salvar';
  static const String buttonCancel = 'Cancelar';
  static const String buttonDelete = 'Deletar';

  // Resultados
  static const String resultGFR = 'TFG (mL/min/1.73m²)';
  static const String resultClassification = 'Classificação';
  static const String resultSavings = 'Economia Estimada (30 dias)';

  // Classificações
  static const String classG1 = 'G1 - Normal/Aumentado';
  static const String classG2 = 'G2 - Levemente Diminuído';
  static const String classG3a = 'G3a - Leve a Moderado';
  static const String classG3b = 'G3b - Moderado a Severo';
  static const String classG4 = 'G4 - Severamente Diminuído';
  static const String classG5 = 'G5 - Falência Renal';

  // Mensagens de erro
  static const String errorInvalidInput = 'Por favor, preencha todos os campos corretamente';
  static const String errorCreatinineRange = 'Creatinina deve estar entre 0.1 e 25.0 mg/dL';
  static const String errorAgeRange = 'Idade deve estar entre 1 e 150 anos';

  // Mensagens de sucesso
  static const String successCalculated = 'TFG calculada com sucesso';
  static const String successSaved = 'Dados salvos com sucesso';
}

/// Constantes de chaves de storage
class StorageKeys {
  static const String boxSettings = 'settings';
  static const String boxPatients = 'patients';
  static const String keyFirstLaunch = 'first_launch';
  static const String keyLastSync = 'last_sync';
}

/// Constantes de API
class AppAPI {
  static const String baseUrl = 'https://api.fluxsus.saude.gov.br';
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
