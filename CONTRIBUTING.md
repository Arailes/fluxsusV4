# Contribuindo para o Fluxsus

Obrigado por pensar em contribuir para o Fluxsus! Este guia o ajudará a entender nosso processo de desenvolvimento e como fazer uma contribuição significativa.

## Código de Conduta

Este projeto e todos os seus participantes estão comprometidos em fornecer um ambiente acolhedor e sempre trabalhamos para melhorar essa experiência. Solicitamos que todos:

- Sejam respeitosos e inclusivos
- Escutem ativamente os outros
- Focuem no que é melhor para a comunidade
- Mostrem empatia hacia outros membros

## Como Contribuir

### 1. Issues

Antes de começar a trabalhar em algo, verifique se já existe uma issue aberta relacionada. Se não:

1. Crie uma nova issue fornecendo o máximo de contexto possível
2. Use templates fornecidos quando aplicável
3. Adicione labels relevantes (bug, feature, documentation, etc.)

### 2. Development

#### Setup do Ambiente

```bash
# Clone o repositório
git clone https://github.com/Arailes/fluxsusV4.git
cd fluxsusV4

# Instale as dependências
flutter pub get

# Rode os testes para verificar setup
flutter test
```

#### Padrões de Código

**Dart Style Guide**:
- Use `flutter format` para formatação automática
- Máximo 80 caracteres por linha para documentação
- Máximo 100 caracteres por linha para código
- Use `final` quando possível, evite `var` quando o tipo não é óbvio

**Exemplo de função bem estruturada**:

```dart
/// Calcula um valor importante baseado no input.
///
/// [input] deve ser um valor positivo.
/// 
/// Retorna o resultado do cálculo ou null se inválido.
/// 
/// Lança [ArgumentError] se input for negativo.
double? calculateImportantValue(double input) {
  if (input < 0) {
    throw ArgumentError('Input deve ser positivo');
  }
  
  // Implementação
  return input * 2.0;
}
```

#### Estrutura de Branch

```bash
# Para novas features
git checkout -b feature/nome-da-feature

# Para bugfixes
git checkout -b fix/nome-do-bug

# Para documentação
git checkout -b docs/nome-da-documentacao
```

#### Commits

Siga o padrão de commits:

```bash
git commit -m "feat(escopo): descrição breve"
```

Tipos aceitos:
- `feat`: Nova funcionalidade
- `fix`: Correção de bug
- `docs`: Documentação
- `style`: Formatação
- `refactor`: Refatoração
- `test`: Testes
- `chore`: Tarefas administrativas

### 3. Pull Requests

1. **Antes de submeter**:
   - Rode `flutter analyze`
   - Rode `flutter test`
   - Rode `flutter format`
   - Atualize documentação se necessário

2. **Submeta o PR com**:
   - Título descritivo baseado no padrão de commits
   - Descrição clara do que foi mudado e por quê
   - Link para a issue relacionada: `Closes #123`
   - Descrição de como testar as mudanças

3. **Template de PR**:

```markdown
## Descrição
Descrição breve das mudanças

## Tipo de Mudança
- [ ] Bug fix (mudança não-breaking)
- [ ] Nova feature (mudança não-breaking)
- [ ] Breaking change
- [ ] Documentação

## Como foi testado
Descreva como você testou as mudanças

## Checklist
- [ ] Meu código segue o estilo deste projeto
- [ ] Rodei `flutter analyze` sem erros
- [ ] Adicionei testes que provam minha fix/feature
- [ ] Testes novos e já existentes passam localmente
- [ ] Atualizei a documentação

## Relacionado
Closes #issue_number
```

### 4. Testes

Todos os testes devem rodar com sucesso antes de um PR ser aceito:

```bash
# Rode todos os testes
flutter test

# Rode testes com coverage
flutter test --coverage

# Rode um arquivo de teste específico
flutter test test/renal_engine_test.dart
```

## Guia de Desenvolvimento

### Estrutura do Projeto

```
lib/
├── core/
│   ├── logic/
│   │   └── engines/          # Motores de cálculo
│   ├── models/               # Modelos de dados
│   └── services/             # Serviços (auth, db, etc)
├── presentation/
│   ├── screens/              # Telas
│   ├── widgets/              # Widgets reutilizáveis
│   └── state/                # State management
├── main.dart                 # Entrada da app
└── constants.dart            # Constantes globais
```

### Adicionando um Novo Engine

1. Crie um arquivo `lib/core/logic/engines/seu_engine.dart`
2. Implemente a lógica de negócio
3. Adicione documentação detalhada
4. Crie testes em `test/seu_engine_test.dart`
5. Integre com o UI ou serviço

### Adicionando uma Nova Tela

1. Crie `lib/presentation/screens/sua_tela.dart`
2. Use widgets reutilizáveis de `lib/presentation/widgets/`
3. Integre com state management
4. Adicione navegação em `main.dart`

## Boas Práticas

- **Segurança**: Nunca commit credentials, use variáveis de ambiente
- **Performance**: Use `const` quando possível, evite rebuilds desnecessários
- **Acessibilidade**: Use labels, alt text, e tamanhos de fonte adequados
- **Documentação**: Documente interfaces públicas com `///`
- **DRY**: Não repita código, crie widgets/funções reutilizáveis

## Reportar Bugs

Use o template de bug report fornecido:

1. **Describe o bug**: Descrição clara do problema
2. **To Reproduce**: Passos para reproduzir
3. **Expected behavior**: O que deveria acontecer
4. **Actual behavior**: O que realmente acontece
5. **Screenshots**: Se aplicável
6. **Device info**: Flutter version, dispositivo, SO

## Sugerir Melhorias

Estamos sempre abertos a melhorias! Por favor:

1. Use o template de feature request
2. Forneça contexto do por quê da melhoria
3. Descreva alternativas já consideradas
4. Adicione exemplos ou mockups se possível

## Dúvidas?

- Abra uma discussion no repositório
- Entre em contato com os mantenedores
- Veja a documentação em [README.md](README.md) e [ROADMAP.md](ROADMAP.md)

---

Obrigado novamente por contribuir!
