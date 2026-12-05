# RETOMA — protótipo MVP

Este pacote contém a primeira versão navegável do RETOMA.

## Como abrir
1. Extraia o arquivo ZIP.
2. Abra `index.html` no Chrome, Edge ou Firefox.
3. Os registros de demonstração já estarão carregados.
4. Cadastros e alterações ficam salvos no armazenamento local do navegador.

## O que funciona nesta versão
- Dashboard com indicadores calculados a partir dos registros.
- Cadastro, edição, busca e exclusão de clientes.
- Cadastro, edição e exclusão de orçamentos.
- Pipeline por status: pendente, enviado, aprovado e recusado.
- Agenda de acompanhamentos com indicação de vencidos.
- Atalho para abrir o WhatsApp com mensagem pré-preenchida.
- Relatórios e exportação CSV.
- Configuração do nome da empresa.

## Limitações importantes
Esta é uma demonstração funcional local, NÃO um SaaS pronto para produção:
- Não há login nem contas individuais.
- Os dados ficam apenas no navegador/dispositivo em que foram cadastrados.
- Não existe banco de dados em nuvem, sincronização ou backup automático.
- O atalho do WhatsApp apenas abre uma conversa; não envia mensagens automaticamente.
- Não há cobrança recorrente, painel administrativo ou isolamento multiempresa.
- Não inserir dados pessoais reais de clientes nesta versão.

## Próxima etapa para transformar em SaaS
1. Criar projeto Supabase e configurar autenticação.
2. Migrar os dados para PostgreSQL com `user_id`/`workspace_id` e políticas RLS.
3. Implementar recuperação de senha, validações e trilha de auditoria.
4. Hospedar em domínio HTTPS e configurar monitoramento/backups.
5. Integrar um provedor de pagamentos, webhooks e gestão de assinaturas.
6. Realizar testes de segurança, privacidade e LGPD antes de aceitar dados reais.

O arquivo `supabase_schema_draft.sql` é apenas um rascunho inicial de estrutura, precisa ser revisado e testado antes de uso em produção.

## Marca
RETOMA — Gestão inteligente de oportunidades comerciais.
