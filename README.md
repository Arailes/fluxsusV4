# Fluxsus

**Fluxsus** é um aplicativo de suporte clínico desenvolvido em Flutter que otimiza a tomada de decisão e o uso de recursos do Sistema Único de Saúde (SUS) através de integração de conhecimentos em propedêutica, farmacologia e fisiopatologia.

## Visão Geral

Este é um gestor clínico inteligente que combina:

- **Propedêutica**: Formulação estruturada de diagnósticos
- **Farmacologia**: Recomendações de tratamento baseadas em evidências
- **Fisiopatologia**: Entendimento profundo dos mecanismos de doença

## Arquitetura do Projeto

```
lib/
├── core/
│   └── logic/
│       └── engines/
│           └── renal_engine.dart       # Motor de cálculo para função renal
├── presentation/
│   └── screens/
│       └── dashboard_screen.dart       # Dashboard principal
└── main.dart                           # Ponto de entrada
```

## Dependências Principais

- **Flutter**: Framework de UI
- **Hive**: Banco de dados local para armazenamento offline
- **FL Chart**: Gráficos interativos

## Como Configurar

### Pré-requisitos

- Flutter SDK 3.0.0 ou superior
- Dart SDK (incluído no Flutter)

### Instalação

1. Clone o repositório:
```bash
cd fluxsusV4
```

2. Obtenha as dependências:
```bash
flutter pub get
```

3. Execute o aplicativo:
```bash
flutter run
```

## Funcionalidades Implementadas

### 1. Calculadora CKD-EPI
Cálculo de Taxa de Filtração Glomerular (TFG) baseado em:
- Creatinina sérica
- Idade
- Sexo
- Raça/etnia

### 2. Classificação de Função Renal
Estágios KDIGO (G1 a G5) para classificação automática da doença renal

### 3. Estimativa de Economia do SUS
Cálculo de recursos economizados através de detecção precoce e intervenção apropriada

## Estrutura de Dados

### RenalEngine
Classe principal para cálculos renais com métodos:
- `calculateGFR()`: Calcula TFG usando CKD-EPI
- `classifyKidneyFunction()`: Classifica estágio renal
- `calculateSUSSavings()`: Estima economia de recursos

## Status de Desenvolvimento

- [x] Estrutura base do projeto
- [x] Motor CKD-EPI
- [x] Dashboard inicial
- [ ] Armazenamento com Hive
- [ ] Gráficos de acompanhamento
- [ ] Módulo SOAP
- [ ] Sugestões farmacológicas
- [ ] Sistema de telemetria

## Próximos Passos

1. Integração completa com Hive para persistência
2. Desenvolvimento do módulo SOAP (Subjetivo, Objetivo, Avaliação, Plano)
3. Engines para outras condições clínicas
4. Sistema de notificações
5. Relatórios e análises

## Autores

Projeto desenvolvido com foco em otimização de recursos do SUS

## Licença

[A definir]

---

**Nota**: Este aplicativo é uma ferramenta de suporte clínico e não substitui o julgamento clínico profissional. Use sempre sob supervisão médica apropriada.
