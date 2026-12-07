# Sistema Interno — Recanto do Sagrado Coração (RSC)

Aplicação desktop em Java (Swing + Spring Boot + PostgreSQL) para a Casa de Repouso de Idosas Recanto do Sagrado Coração.

Projeto de Extensão da disciplina **Programação Orientada a Objetos** — 2026.2 — Prof. Maurício Moreira Neto.
Este repositório é um fork de [profmauricioneto/projeto-poo-rsc](https://github.com/profmauricioneto/projeto-poo-rsc).

## Equipe

| Nome | Matrícula | Contribuição |
|---|---|---|
| Alan Savio | 23.1.000001 | B3 — Exportação de relatórios (classes de exportação, botão Exportar e testes) e documentação |
| Jean Charles | 26.1.000231 | A4 — Resumo integral do prontuário |
| Rafael Amaral | 26.1.000263 | Script de massa de dados e testes |

## Escopo escolhido

Conforme orientação do professor em sala, a equipe entrega um item do Bloco A e um item do Bloco B:

- **A4 — Resumo integral do prontuário**
- **B3 — Exportação de relatórios** (escolha registrada em issue)

## Status dos módulos

| Módulo | Situação |
|---|---|
| Autenticação | Herdado da versão anterior, sem alterações |
| Residentes | Herdado da versão anterior, sem alterações |
| Prontuários | **Atualizado pela equipe** — resumo integral do prontuário (A4) |
| Consultas | Herdado da versão anterior, sem alterações |
| Eventos Sentinela | Herdado da versão anterior, sem alterações |
| Vacinas | Herdado da versão anterior, sem alterações |
| Relatórios | **Atualizado pela equipe** — exportação em CSV (B3) |
| Família | Não implementado (fora do escopo escolhido) |
| Documentos | Não implementado (fora do escopo escolhido) |
| Testes | **Novos testes de unidade** — `ProntuarioResumoTest` (A4) e `ExportadorRelatorioCsvTest` (B3) |

### A4 — Resumo integral do prontuário

- O resumo é gerado na camada de domínio (`Prontuario.gerarResumo`) e no serviço (`ProntuarioService`), independente da interface gráfica.
- Inclui dados de identificação (idade calculada, cartão do SUS e data de entrada), prescrições ativas, histórico de vacinação e eventos sentinela.

### B3 — Exportação de relatórios

- Botão **Exportar** nas três abas da Central de Relatórios: Relatório Individual, Percentual de Vacinação e Percentual de Incidentes.
- Arquivo CSV com cabeçalho de identificação da instituição, título do relatório e data de emissão; separador `;` e codificação UTF-8, compatível com o Excel.
- Exportação polimórfica: interface `ExportadorRelatorio`, classe abstrata `ExportadorRelatorioBase` (padrão Template Method) e implementação `ExportadorRelatorioCsv`. Para criar um novo formato (ex.: PDF), basta uma nova classe `@Component`: o `ExportacaoService` a recebe automaticamente e ela aparece na janela de salvar, sem alteração nas telas.
- Nenhuma dependência nova no `pom.xml`.

## Como executar

Pré-requisitos: JDK 17+ e PostgreSQL 15.

```
cd lp2-java-unichristus
copy .env.example .env
mvnw.cmd spring-boot:run
```

Ajuste no `.env` a senha do seu PostgreSQL. Na primeira execução, a carga inicial (`DatabaseConfig`) cria 5 profissionais de saúde, 10 residentes e 5 consultas de exemplo.

Passo a passo completo: [docs/COMO-EXECUTAR.md](lp2-java-unichristus/docs/COMO-EXECUTAR.md)

## Testes

Testes de unidade da equipe (não precisam do banco):

```
mvnw.cmd test -Dtest=ExportadorRelatorioCsvTest,ProntuarioResumoTest
```

Todos os testes, incluindo o de carga de contexto (precisa do PostgreSQL rodando):

```
mvnw.cmd test
```

## Documentação

- [ARQUITETURA.md](lp2-java-unichristus/docs/ARQUITETURA.md)
- [MODULOS.md](lp2-java-unichristus/docs/MODULOS.md)
- [COMO-EXECUTAR.md](lp2-java-unichristus/docs/COMO-EXECUTAR.md)
- [RESUMO-COMPLETO.md](lp2-java-unichristus/docs/RESUMO-COMPLETO.md) — histórico da versão anterior
