
# Blueprint: Aplicativo da Clínica de Implantes Hormonais

## Visão Geral

Este documento descreve o plano de desenvolvimento para um aplicativo móvel e web para uma clínica de implantes hormonais. O objetivo do aplicativo é fornecer uma plataforma para pacientes, médicos e colaboradores acompanharem e gerenciarem os resultados do tratamento, com foco em métricas de composição corporal, como ganho de massa muscular e perda de gordura.

## Recursos Planejados

### Autenticação de Usuário
- **Login Distinto:** Telas de login e fluxos de autenticação separados para três perfis de usuário:
    - **Pacientes:** Para visualizar seus próprios dados e progresso.
    - **Médicos:** Para gerenciar e monitorar múltiplos pacientes.
    - **Colaboradores:** Para auxiliar na gestão de dados e outras tarefas administrativas.
- **Integração com Firebase Auth:** Utilização do Firebase Authentication para um sistema de login seguro com e-mail e senha.

### Acompanhamento de Progresso do Paciente
- **Dashboard do Paciente:** Uma tela principal onde os pacientes podem visualizar um resumo do seu progresso, incluindo:
    - Gráficos de ganho de massa muscular.
    - Gráficos de perda de gordura.
    - Métricas percentuais de mudança.
- **Visualização de Dados Históricos:** Capacidade de visualizar dados de progresso ao longo do tempo para entender a eficácia do tratamento.

### Funcionalidades do Médico e Colaborador
- **Painel de Controle:** Uma visão geral de todos os pacientes atribuídos.
- **Visualização Detalhada do Paciente:** Capacidade de selecionar um paciente e visualizar seu progresso detalhado.
- **Entrada e Atualização de Dados:** Formulários para inserir e atualizar os dados de progresso dos pacientes.

### Design e Experiência do Usuário (UX)
- **Design Moderno:** Uma interface de usuário (UI) limpa, moderna e intuitiva, seguindo os princípios do Material Design 3.
- **Visualização de Dados:** Uso de gráficos e outros elementos visuais para tornar os dados facilmente compreensíveis.
- **Navegação Intuitiva:** Um sistema de navegação claro e fácil de usar.
- **Responsividade:** O aplicativo será totalmente responsivo e funcional em dispositivos Android, iOS e na web.

## Estrutura do Projeto e Tecnologias

- **Framework:** Flutter
- **Linguagem:** Dart
- **Banco de Dados:** Cloud Firestore (para armazenar dados de usuários e pacientes)
- **Autenticação:** Firebase Authentication
- **Gerenciamento de Estado:** `provider`
- **Roteamento:** `go_router`
- **Gráficos:** `fl_chart`
- **Estrutura de Arquivos:** Organização por funcionalidade (feature-first) para escalabilidade e manutenção.

## Plano de Desenvolvimento Inicial

1. **Configuração do Projeto:**
   - Adicionar as dependências necessárias (`firebase_core`, `firebase_auth`, `cloud_firestore`, `provider`, `go_router`, `fl_chart`).
   - Configurar o projeto Firebase e integrar ao aplicativo Flutter.
2. **Implementação da Autenticação:**
   - Criar a tela de login.
   - Implementar a lógica de autenticação para os diferentes perfis de usuário.
3. **Criação dos Dashboards:**
   - Desenvolver o dashboard do paciente com dados de exemplo.
   - Desenvolver o painel de controle para médicos e colaboradores.
4. **Implementação do Roteamento:**
   - Configurar as rotas de navegação com `go_router`.
5. **Estilização e Tema:**
   - Definir um tema consistente com cores e fontes modernas.
