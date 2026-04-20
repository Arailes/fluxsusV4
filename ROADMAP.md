# Roadmap - Fluxsus

## Fase 1: MVP - Fundamental (Sprint Atual)
**Objetivo**: Aplicativo funcional com cálculo de TFG e dashboard básico

- [x] Estrutura base do projeto Flutter
- [x] Integração com Hive (dependência adicionada)
- [x] Motor CKD-EPI implementado
- [x] Dashboard com calculadora de TFG
- [x] Classificação de estágio renal (G1-G5)
- [x] Estimativa de economia do SUS
- [ ] Testes unitários do RenalEngine
- [ ] Build para Android
- [ ] Build para iOS

## Fase 2: Persistência e Histórico
**Objetivo**: Armazenar dados de pacientes e acompanhar evolução

- [ ] Modelo de dados para Paciente
- [ ] Integração completa com Hive
- [ ] Tela de lista de pacientes
- [ ] Histórico de avaliações por paciente
- [ ] Gráfico de evolução de TFG
- [ ] Exportação de dados (PDF/CSV)

## Fase 3: Módulo SOAP
**Objetivo**: Formulário estruturado de avaliação clínica

- [ ] Tela de entrada SOAP (Subjetivo, Objetivo, Avaliação, Plano)
- [ ] Templates de SOAP por especialidade
- [ ] Copy-to-clipboard para registros
- [ ] Templates reutilizáveis
- [ ] Sugestões de template baseadas em diagnóstico

## Fase 4: Motores Adicionais
**Objetivo**: Expandir para outras condições clínicas

- [ ] Engine de Diabetes (HbA1c, complicações)
- [ ] Engine de Hipertensão (PA, estratificação de risco)
- [ ] Engine de Lipidemia (LDL, estratificação)
- [ ] Engine de Inflamação (PCR, ESR)
- [ ] Engine integrado multi-órgãos

## Fase 5: Farmacologia Inteligente
**Objetivo**: Recomendações baseadas em evidências

- [ ] Base de dados de fármacos
- [ ] Recomendações por condição
- [ ] Interações medicamentosas
- [ ] Ajuste de dose por função renal
- [ ] Contra-indicações
- [ ] Integração com guidelines (KDIGO, ESC, etc.)

## Fase 6: Telemetria e Analytics
**Objetivo**: Entender padrões de uso e impacto

- [ ] Sistema de telemetria anônimo
- [ ] Dashboard de uso (para pesquisa)
- [ ] Métricas de economia gerada
- [ ] Padrões de diagnóstico
- [ ] Alertas para padrões anormais

## Fase 7: Sincronização na Nuvem
**Objetivo**: Acessar dados em múltiplos dispositivos

- [ ] Backend com Firebase ou Supabase
- [ ] Sincronização de dados
- [ ] Multi-dispositivo
- [ ] Backup automático
- [ ] Segurança e conformidade LGPD

## Fase 8: Colaboração Clínica
**Objetivo**: Facilitar discussão entre profissionais

- [ ] Compartilhamento de casos (com consentimento)
- [ ] Discussão entre especialistas
- [ ] Sistema de second opinion
- [ ] Anotações colaborativas

## Tecnologias Planejadas

### Backend
- Firebase Firestore (dados)
- Firebase Authentication
- Firebase Cloud Functions
- Firebase ML Kit (análise)

### Frontend Flutter
- Provider / Riverpod (state management)
- GetIt (dependency injection)
- Hive (local storage)
- dio (HTTP client)
- fl_chart (gráficos)

### DevOps
- CI/CD com GitHub Actions
- Firebase (deploy)
- Fastlane (automatização de build)
- Sentry (error tracking)

## Métricas de Sucesso

1. **Adoção**: 100+ usuários no primeiro mês
2. **Engajamento**: 70%+ de retenção semanal
3. **Impacto**: ~R$ 10M economizados no SUS em 6 meses
4. **Qualidade**: 95%+ de testes aprovados
5. **Performance**: <400ms para cálculos complexos

## Cronograma Estimado

| Fase | Duração | Status |
|------|---------|--------|
| Fase 1 | 2 semanas | ✅ Em andamento |
| Fase 2 | 2 semanas | ⏳ Planejado |
| Fase 3 | 2 semanas | ⏳ Planejado |
| Fase 4 | 4 semanas | ⏳ Planejado |
| Fase 5 | 3 semanas | ⏳ Planejado |
| Fase 6 | 2 semanas | ⏳ Planejado |
| Fase 7 | 3 semanas | ⏳ Planejado |
| Fase 8 | 2 semanas | ⏳ Planejado |

**Total**: ~20 semanas (5 meses)

## Contribuições Bem-vindas

Se você deseja contribuir com o projeto:

1. Faça fork do repositório
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

Consulte [CONTRIBUTING.md](CONTRIBUTING.md) para mais detalhes.
