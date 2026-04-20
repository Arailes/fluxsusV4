# Changelog

Todas as mudanças significativas neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/),
e este projeto segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [Unreleased]

### Adicionado
- Estrutura base do projeto Flutter
- Motor CKD-EPI para cálculo de TFG (Taxa de Filtração Glomerular)
- Dashboard inicial com interface limpa
- Calculadora de TFG com entrada de parâmetros clínicos
- Classificação automática de estágio renal (G1-G5) segundo KDIGO
- Estimativa de economia de recursos do SUS
- Testes unitários para RenalEngine
- Documentação de projeto (README.md, ROADMAP.md)
- Configuração de análise de código (analysis_options.yaml)
- .gitignore para projetos Flutter

### Planejado
- Integração com Hive para armazenamento local
- Módulo SOAP (Subjetivo, Objetivo, Avaliação, Plano)
- Engines adicionais (Diabetes, Hipertensão, Lipidemia)
- Sistema de farmacologia inteligente
- Sincronização na nuvem
- Colaboração entre profissionais

## [1.0.0] - 2026-04-20

### Adicionado
- Release inicial do Fluxsus
- Funcionalidades core implementadas
- MVP pronto para testes com usuários

---

## Diretrizes para Contribuidores

### Formato de Commits

```
<tipo>(<escopo>): <assunto>

<corpo>

<rodapé>
```

**Tipos**:
- `feat`: Uma nova funcionalidade
- `fix`: Correção de bug
- `docs`: Mudanças na documentação
- `style`: Formatação, ponto e vírgula faltante, etc
- `refactor`: Refatoração de código sem mudança funcional
- `perf`: Melhorias de performance
- `test`: Testes adicionados ou modificados
- `chore`: Mudanças de build, dependências, etc

**Exemplos**:
```
feat(renal): adicionar cálculo de proteinúria

fix(dashboard): corrigir overflow de texto em telas pequenas

docs(readme): atualizar instruções de instalação
```

### Versionamento

- **Major** (X.0.0): Mudanças incompatíveis com versões anteriores
- **Minor** (0.X.0): Adição de funcionalidades de forma retrocompatível
- **Patch** (0.0.X): Correções de bugs de forma retrocompatível

### Plano de Release

- **v1.0.0**: MVP com RenalEngine (Fase 1)
- **v1.1.0**: Persistência com Hive (Fase 2)
- **v1.2.0**: Módulo SOAP (Fase 3)
- **v2.0.0**: Engines adicionais (Fase 4)
- **v2.1.0**: Farmacologia inteligente (Fase 5)
- **v3.0.0**: Sincronização na nuvem (Fase 7)
- **v3.1.0**: Colaboração clínica (Fase 8)

### Responsáveis por Release

- **Patch**: Qualquer desenvolvedor
- **Minor**: Code review obrigatório
- **Major**: Aprovação do líder de projeto

---

## Histórico de Desenvolvimento

### Sprint 1 (2026-04-20)
- [x] Setup inicial do projeto
- [x] Implementação do RenalEngine
- [x] Dashboard com calculadora
- [x] Testes unitários
- [x] Documentação base

### Sprint 2 (Planejado)
- [ ] Integração com Hive
- [ ] Persistência de dados
- [ ] Lista de pacientes
- [ ] Histórico de avaliações
