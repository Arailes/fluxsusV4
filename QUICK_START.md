# Guia de Desenvolvimento Rápido

Instruções rápidas para começar a desenvolver o Fluxsus.

## Setup Inicial (5 minutos)

```bash
# 1. Clone e navegue
git clone https://github.com/Arailes/fluxsusV4.git
cd fluxsusV4

# 2. Instale dependências
flutter pub get

# 3. Verifique a instalação
flutter doctor
```

## Desenvolvimento Diário (1 minuto)

```bash
# 1. Inicie o emulador/dispositivo
flutter emulators launch <emulator_id>
# ou conecte um dispositivo físico

# 2. Execute o app
flutter run

# 3. Com hot reload automático (pressione 'r' durante execução)
# Apenas código é atualizado, sem ciclo completo

# 4. Com hot restart (pressione 'R' durante execução)
# Reinicia toda a app
```

## Testes (2 minutos)

```bash
# Roda todos os testes
flutter test

# Roda testes com mais detalhes
flutter test -v

# Roda um arquivo específico
flutter test test/renal_engine_test.dart

# Roda com coverage
flutter test --coverage
```

## Análise e Formatação (1 minuto)

```bash
# Analisa o código para problemas
flutter analyze

# Formata automaticamente
flutter format lib/ test/

# Formata um arquivo específico
flutter format lib/main.dart
```

## Build para Produção

### Android APK

```bash
# Build de debug
flutter build apk

# Build de release (otimizado)
flutter build apk --release

# Instalando em dispositivo
flutter install
```

### iOS (macOS apenas)

```bash
# Build de debug
flutter build ios

# Build de release
flutter build ios --release
```

## Resolver Problemas Comuns

### "flutter: command not found"
```bash
# Adicione Flutter ao PATH
export PATH="$PATH:`pwd`/flutter/bin"
```

### Pubspec.lock desatualizado
```bash
# Delete e reinstale
rm pubspec.lock
flutter pub get
```

### Build fails com "Gradle error"
```bash
# Limpe caches do gradle
flutter clean
cd android && ./gradlew clean && cd ..
flutter pub get
```

### Hot reload não funciona
```bash
# Use hot restart (mais lento)
# Pressione 'R' no terminal durante execução
```

## Debug

### Ver logs
```bash
# Mostra logs em tempo real
flutter logs

# Filtra por app específica
flutter logs -f fluxsus

# Salva em arquivo
flutter logs > app.log
```

### Debug no VS Code

Adicione ao `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Flutter",
      "type": "dart",
      "request": "launch",
      "program": "lib/main.dart",
      "cwd": "${workspaceFolder}"
    }
  ]
}
```

Depois: `F5` para iniciar debug

## Estrutura para Rápida Referência

```
fluxsusV4/
├── lib/
│   ├── core/logic/engines/     ← Adicione novos engines aqui
│   ├── presentation/
│   │   ├── screens/            ← Adicione novas telas aqui
│   │   └── widgets/            ← Widgets reutilizáveis
│   └── main.dart               ← Ponto de entrada
├── test/                        ← Testes unitários
├── pubspec.yaml                ← Dependências
└── README.md
```

## Fluxo de Work Típico

1. **Criar branch**: `git checkout -b feature/minha-feature`
2. **Modificar código**
3. **Testar**: `flutter test`
4. **Analisar**: `flutter analyze`
5. **Formatar**: `flutter format`
6. **Commit**: `git commit -m "feat(escopo): descrição"`
7. **Push**: `git push origin feature/minha-feature`
8. **PR**: Crie Pull Request no GitHub

## Recursos Úteis

- [Flutter Docs](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)
- [KDIGO Guidelines](https://kdigo.org/)

## Dúvidas Rápidas?

- Documentação: Ver [README.md](README.md)
- Roadmap: Ver [ROADMAP.md](ROADMAP.md)
- Contribuições: Ver [CONTRIBUTING.md](CONTRIBUTING.md)

---

**Pro Tips**:
- Use `flutter pub upgrade` mensalmente
- Mantenha o device/emulador ligado durante desenvolvimento (mais rápido)
- Use breakpoints debugger para investigar problemas complexos
- Compartilhe aprendizados com o time!
