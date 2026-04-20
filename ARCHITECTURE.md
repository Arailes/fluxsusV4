# Arquitetura Técnica - Fluxsus

## Visão Geral

Fluxsus é um aplicativo Flutter com arquitetura em camadas que separa claramente concerns entre apresentação, lógica de negócio e dados.

## Arquitetura em Camadas

```
┌─────────────────────────────────────────────────────┐
│          Presentation Layer (UI)                    │
│  - Screens (Telas)                                  │
│  - Widgets (Componentes)                            │
│  - State Management                                 │
└─────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────┐
│          Business Logic Layer (Core)                │
│  - Engines (RenalEngine, etc)                       │
│  - Models (Estruturas de dados)                     │
│  - Services (Auth, DB, API)                         │
└─────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────┐
│          Data Layer (Storage)                       │
│  - Hive (Local)                                     │
│  - APIs (Remote)                                    │
└─────────────────────────────────────────────────────┘
```

## Estrutura de Diretórios

```
lib/
├── core/                          # Núcleo da aplicação
│   ├── logic/
│   │   └── engines/               # Motores de cálculo clínico
│   │       ├── renal_engine.dart
│   │       ├── diabetes_engine.dart (Future)
│   │       └── ...
│   ├── models/                    # Modelos de dados (Future)
│   │   ├── patient.dart
│   │   ├── evaluation.dart
│   │   └── ...
│   └── services/                  # Serviços (Future)
│       ├── storage_service.dart
│       ├── api_service.dart
│       └── ...
├── presentation/                  # Camada de apresentação
│   ├── screens/                   # Telas da aplicação
│   │   ├── dashboard_screen.dart
│   │   ├── patient_list_screen.dart (Future)
│   │   └── ...
│   ├── widgets/                   # Widgets reutilizáveis (Future)
│   │   ├── custom_button.dart
│   │   ├── result_card.dart
│   │   └── ...
│   └── state/                     # State management (Future)
│       ├── providers/
│       ├── bloc/
│       └── ...
├── constants.dart                 # Constantes globais
└── main.dart                      # Ponto de entrada
```

## Padrões de Design Utilizados

### 1. **Single Responsibility Principle**
Cada classe tem uma única responsabilidade:
- Engines: Apenas cálculos
- Widgets: Apenas UI
- Services: Apenas comunicação com dados

### 2. **DRY (Don't Repeat Yourself)**
- Widgets reutilizáveis em `presentation/widgets/`
- Constantes centralizadas em `constants.dart`
- Lógica compartilhada em `core/`

### 3. **SOLID Principles**
```dart
// ❌ Ruim: Todos os responsabilidades
class BadEngine {
  void calculateAndSave() {
    double result = calculate();
    saveToDatabase(result);
    updateUI(result);
  }
}

// ✅ Bom: Separação de responsabilidades
class RenalEngine {
  double calculate() { /* ... */ }
}

class StorageService {
  void save(double value) { /* ... */ }
}

class DashboardScreen {
  void updateUI() { /* ... */ }
}
```

### 4. **Dependency Injection**
Planejado com `get_it` para futuras versões:

```dart
// Configuração (seria em um service locator)
final getIt = GetIt.instance;

getIt.registerSingleton<RenalEngine>(RenalEngine());
getIt.registerSingleton<StorageService>(StorageService());

// Uso em widgets
final renalEngine = getIt<RenalEngine>();
final result = renalEngine.calculateGFR(...);
```

## Data Flow (Fluxo de Dados)

```
User Input (Dashboard)
        ↓
State Management
        ↓
Engine Calculation (RenalEngine.calculateGFR)
        ↓
Model Update
        ↓
Presentation Layer (Update UI)
        ↓
Storage Service (Save Hive)
```

### Exemplo Prático

```dart
// 1. Usuário insere dados na tela
TextFormField(
  onChanged: (value) {
    state.creatinine = value;
  }
)

// 2. Estado é atualizado
setState(() {
  _gfr = RenalEngine.calculateGFR(...);
  _classification = RenalEngine.classifyKidneyFunction(_gfr);
})

// 3. UI é atualizada com novos valores
Text('TFG: ${_gfr.toStringAsFixed(1)}')

// 4. (Futuro) Dados persistem no Hive
hiveBox.put('last_evaluation', evaluation);
```

## Engines: O Coração Clínico

Cada engine é uma classe estática com métodos de cálculo puro:

```dart
class RenalEngine {
  // Entrada: Parâmetros clínicos
  // Saída: Valores calculados
  // Sem efeitos colaterais
  static double calculateGFR(
    double creatinine,
    int age,
    bool isFemale,
    bool isBlack,
  ) {
    // Apenas matemática
    return result;
  }
}
```

**Vantagens**:
- Testável (sem dependências externas)
- Reutilizável em qualquer contexto
- Performance (sem chamadas de rede)
- Offline-first

## State Management (Futuro)

Planejado com **Provider** para próximas fases:

```dart
// lib/presentation/state/patient_provider.dart
class PatientProvider extends ChangeNotifier {
  List<Patient> _patients = [];
  
  void addPatient(Patient patient) {
    _patients.add(patient);
    notifyListeners();
  }
}

// Uso em widget
@override
Widget build(BuildContext context) {
  return Consumer<PatientProvider>(
    builder: (context, provider, child) {
      return ListView(
        children: provider.patients.map(...).toList(),
      );
    },
  );
}
```

## Storage (Hive)

Inicializado em `main.dart`:

```dart
// Abertura de box no main
await Hive.initFlutter();
await Hive.openBox('settings');

// Uso em service
class StorageService {
  Future<void> saveSetting(String key, dynamic value) async {
    final box = Hive.box('settings');
    await box.put(key, value);
  }
}
```

## API Integration (Futuro)

Planejado com **dio**:

```dart
class APIService {
  late final Dio _dio;
  
  APIService() {
    _dio = Dio(BaseOptions(
      baseUrl: AppAPI.baseUrl,
      connectTimeout: AppAPI.connectionTimeout,
    ));
  }
  
  Future<List<PatientData>> fetchPatients() async {
    final response = await _dio.get('/patients');
    return List<PatientData>.from(
      response.data.map((x) => PatientData.fromJson(x))
    );
  }
}
```

## Testing Strategy

### Unit Tests
Testam funções puras (Engines):

```dart
test('calculateGFR retorna valor razoável', () {
  final gfr = RenalEngine.calculateGFR(1.0, 50, false, false);
  expect(gfr, greaterThan(50));
});
```

### Widget Tests (Futuro)
Testam widgets individualmente

### Integration Tests (Futuro)
Testam fluxos completos

## Performance Considerations

1. **Lazy Loading**: Widgets não calculam até serem necessários
2. **Const Widgets**: Maximizam reuso em rebuild
3. **Offline First**: Hive para acesso rápido
4. **Async Operations**: Não bloqueiam UI

## Security & Privacy

1. **Dados Locais**: Hive armazena offline (LGPD compliant)
2. **No Credentials**: Nenhuma credencial é commitada
3. **Sanitization**: Entrada validada antes de cálculos
4. **Audit Logs**: (Futuro) Rastreamento de acessos

## Escalabilidade

A arquitetura foi projetada para crescer:

- Novos Engines: Adicionar em `core/logic/engines/`
- Novas Telas: Adicionar em `presentation/screens/`
- Novos Widgets: Reutilizar de `presentation/widgets/`
- Novos Serviços: Integrar via dependency injection

## Roadmap Arquitetural

```
Sprint 1 (Atual)
├── Camada de Presentation (Dashboard)
├── Core Engines (Renal)
└── Constants

Sprint 2
├── Models (Patient, Evaluation)
├── Storage Service
└── Hive Integration

Sprint 3 onwards
├── State Management (Provider)
├── API Service
├── Múltiplos Engines
└── Sincronização
```

## Referências

- [Clean Architecture in Flutter](https://resocoder.com/flutter-clean-architecture-tdd)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)
- [Flutter Architecture Patterns](https://codewithandrea.com/articles/flutter-state-management-riverpod/)
