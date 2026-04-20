# Renal Engine

O `RenalEngine` é o motor de cálculo especializado para avaliação da função renal.

## Métodos Principais

### `calculateGFR(double creatinine, int age, bool isFemale, bool isBlack) → double`

Calcula a Taxa de Filtração Glomerular (TFG) usando a **fórmula CKD-EPI 2021**.

#### Parâmetros:
- **creatinine**: Creatinina sérica em mg/dL
- **age**: Idade do paciente em anos
- **isFemale**: `true` se o paciente é mulher
- **isBlack**: `true` se o paciente é de raça/etnia negra

#### Retorno:
- TFG em mL/min/1.73m²

#### Exemplo de Uso:
```dart
double gfr = RenalEngine.calculateGFR(
  creatinine: 1.2,
  age: 45,
  isFemale: false,
  isBlack: false,
);
print('TFG: $gfr mL/min/1.73m²'); // Output: ~65.5
```

### `classifyKidneyFunction(double gfr) → String`

Classifica o estágio da doença renal crônica (DRC) baseado na TFG.

#### Estágios KDIGO:
| Estágio | Faixa de TFG | Descrição |
|---------|------------|-----------|
| G1 | ≥ 90 | Normal ou elevado |
| G2 | 60-89 | Levemente diminuído |
| G3a | 45-59 | Leve a moderadamente diminuído |
| G3b | 30-44 | Moderadamente a severamente diminuído |
| G4 | 15-29 | Severamente diminuído |
| G5 | < 15 | Falência renal |

#### Exemplo de Uso:
```dart
String classification = RenalEngine.classifyKidneyFunction(65.5);
print(classification); // Output: G2 - Levemente Diminuído
```

### `calculateSUSSavings(double gfr, int daysMonitored) → double`

Estima a economia de recursos do SUS através de detecção precoce (pressuposição: 40% de economia).

#### Modelo de Custo por Estágio (valores diários em R$):
- G1: R$ 15.00
- G2: R$ 25.00
- G3: R$ 45.00
- G4: R$ 120.00
- G5: R$ 300.00

#### Exemplo de Uso:
```dart
double savings = RenalEngine.calculateSUSSavings(gfr: 65.5, daysMonitored: 30);
print('Economia: R\$ $savings'); // Output: R$ 300.00
```

## Observações Clínicas

1. **Fator de Raça**: Incluído para manter compatibilidade com a fórmula CKD-EPI clássica, mas frequentemente omitido em diretrizes mais recentes devido a considerações de equidade.

2. **Validação Clínica**: Sempre valide os resultados com dados clínicos do paciente e laboratório.

3. **Creatinina Sérica**: Deve ser medida em laboratório certificado para garantir acurácia.

4. **Limitações**: A fórmula CKD-EPI é menos precisa em:
   - Pacientes com função renal normal (TFG > 90)
   - Pacientes com múltiplas comorbidades
   - Grávidas

## Referências

- KDIGO Clinical Practice Guideline for the Evaluation and Management of Chronic Kidney Disease. Kidney Int Suppl. 2013;3(1):1-150.
- Inker LA, Eneanya ND, Coresh J, et al. New Creatinine- and Cystatin C-Based Equations to Estimate GFR without Race. N Engl J Med. 2021;385(19):1737-1749.
