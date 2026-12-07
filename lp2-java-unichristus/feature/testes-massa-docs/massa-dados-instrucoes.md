# Massa de Dados para Recanto do Sagrado Coração

## 📋 Visão Geral

Este diretório contém scripts e testes para a feature **testes-massa-docs** da entrega POO 2026. Inclui:

- ✅ **massa-dados.sql**: Script SQL completo com dados realistas
- ✅ **TesteResumoProntuarioA4.java**: Testes JUnit 5 para funcionalidade A4
- ✅ **TesteExportacaoRelatorioB3.java**: Testes JUnit 5 para funcionalidade B3
- ✅ **Instruções de uso**

## 📊 Massa de Dados SQL

O arquivo `massa-dados.sql` contém dados completos para demonstração do sistema:

### Pacientes Inseridos (12 pacientes)
| Nome | Idade | CPF | Data Entrada | Características |
|------|-------|-----|--------------|-----------------|
| Maria Silva | 76 anos | 123.456.789-00 | 10/01/2020 | Histórico de quedas, osteoporose |
| Joana Santos | 61 anos | 987.654.321-00 | 15/06/2019 | Boa adesão ao tratamento |
| Helena Pereira | 82 anos | 456.789.123-00 | 22/03/2018 | Múltiplas comorbidades |
| Rosa Oliveira | 69 anos | 321.654.987-00 | 05/09/2021 | Recém-admitida |
| Tânia Rodrigues | 74 anos | 654.321.456-00 | 30/11/2017 | Hipertensão arterial controlada |
| Inês Martins | 80 anos | 789.456.123-00 | 18/04/2016 | Diabetes tipo 2 |
| Lúcia Ferreira | 67 anos | 147.258.369-00 | 25/07/2022 | Paciente ativa |
| Glória Souza | 78 anos | 258.369.147-00 | 12/08/2015 | Histórico de AVC |
| Esperança Lima | 72 anos | 369.147.258-00 | 25/02/2019 | Osteoporose diagnosticada |
| Vitória Alves | 65 anos | 159.753.486-00 | 08/10/2020 | Boa saúde geral |
| Adelaide Cardoso | 85 anos | 753.486.159-00 | 30/06/2014 | Uma das mais velhas do Recanto |
| Benedita Nunes | 70 anos | 486.159.753-00 | 15/12/2018 | Ansiedade leve controlada |

### Dados Incluídos:
✅ **Consultas**: Histórico médico completo com diagnósticos CID-10  
✅ **Exames**: Resultados de exames laboratoriais e de imagem  
✅ **Prescrições**: Medicamentos ativos e inativos (filtragem por campo `ativa`)  
✅ **Vacinas**: Histórico vacinal completo com fabricantes, lotes e datas  
✅ **Eventos Sentinelas**: Quedas, desidratação, úlceras por pressão, etc.  
✅ **Internações**: Histórico de hospitalizações  

## 🧪 Testes JUnit 5

### TesteResumoProntuarioA4.java
Testa a funcionalidade A4 - Resumo Integral do Prontuário:

**Requisitos Validados:**
- ✅ Cálculo correto da idade do paciente
- ✅ Inclusão de dados pessoais (nome, CPF, cartão SUS)
- ✅ Data de entrada no Recanto
- ✅ Prescrições ativas (filtradas pelo campo `ativa`)
- ✅ Histórico vacinal completo
- ✅ Eventos sentinelas e internações

**Casos de Teste:**
1. Gerar resumo com dados completos
2. Calcular idade corretamente para paciente nascida em 1950 (~76 anos)
3. Filtrar apenas prescrições ativas (excluir inativas)
4. Validar dados básicos do paciente
5. Verificar integridade do formato completo
6. Buscar consultas por data específica
7. Buscar consultas por profissional
8. Incluir vacinas completas no resumo
9. Integrar eventos sentinelas

### TesteExportacaoRelatorioB3.java
Testa a funcionalidade B3 - Exportação de Relatórios:

**Requisitos Validados:**
- ✅ Cabeçalho com nome da instituição ("Recanto do Sagrado Coração")
- ✅ Data de emissão no cabeçalho
- ✅ Dois formatos distintos (Texto e CSV) sem if/else
- ✅ Botão na tela separando os dois métodos
- ✅ Javadoc completo em todas as classes

**Casos de Teste:**
1. Exportar relatório em formato texto com instituição e data
2. Exportar relatório em formato CSV estruturado
3. Validar que não há if/else para escolher formato
4. Incluir dados completos do paciente nos dois formatos
5. Prescrições ativas apenas (filtragem correta)
6. Histórico vacinal completo em ambos os formatos
7. Calcular idade corretamente no resumo
8. Verificar integridade completa do formato

## 🚀 Como Executar os Testes

### Pré-requisitos
- Java 17 ou superior
- Maven instalado
- Banco de dados configurado (H2, MySQL, PostgreSQL)

### Opção 1: Executar todos os testes
```bash
./mvnw test -Dtest=TesteResumoProntuarioA4,TesteExportacaoRelatorioB3
```

### Opção 2: Executar teste específico A4
```bash
./mvnw test -Dtest=TesteResumoProntuarioA4
```

### Opção 3: Executar teste específico B3
```bash
./mvnw test -Dtest=TesteExportacaoRelatorioB3
```

### Opção 4: Aplicar massa de dados SQL primeiro
Se o banco de dados ainda não está populado:

1. Conecte-se ao seu banco de dados (MySQL, PostgreSQL ou H2)
2. Execute o script SQL:
   ```bash
   mysql -u root -p projeto_recanto < feature/testes-massa-docs/massa-dados.sql
   # OU para PostgreSQL:
   psql -U postgres -d recanto_sagrado_coracao -f feature/testes-massa-docs/massa-dados.sql
   ```

3. Execute os testes após aplicar a massa de dados:
   ```bash
   ./mvnw test -Dtest=TesteResumoProntuarioA4,TesteExportacaoRelatorioB3
   ```

## 📁 Estrutura do Diretório

```
feature/testes-massa-docs/
├── massa-dados.sql                    # Script SQL completo
├── TesteResumoProntuarioA4.java       # Testes para funcionalidade A4
├── TesteExportacaoRelatorioB3.java    # Testes para funcionalidade B3
└── massa-dados-instrucoes.md          # Este arquivo de instruções
```

## 🎯 O que Estes Arquivos Entregam

### Para o Professor:
✅ **Testes JUnit 5 completos** com cobertura das features A4 e B3  
✅ **Massa de dados realista** para demonstração do sistema  
✅ **Documentação clara** sobre como executar tudo  

### Para a Equipe:
✅ **Facilita a integração**: Você pode pegar os testes prontos e adaptar conforme necessário  
✅ **Validação automática**: Testes garantem que as funcionalidades funcionam corretamente  
✅ **Base para apresentação**: Massa de dados permite demonstrar todas as features  

## 💡 Dica Importante

Seu amigo já implementou a feature A4 (resumo do prontuário). Você está criando:
1. ✅ Testes JUnit 5 para validar o que ele fez + testes adicionais
2. ✅ Implementação da feature B3 (exportação) com suas próprias classes
3. ✅ Massa de dados SQL completa

Isso significa que você **não precisa duplicar** o trabalho do seu amigo - basta testar e complementar!

## 🔧 Solução de Problemas Comuns

### "Teste falhou: paciente não encontrado no banco"
→ Aplique a massa de dados primeiro ou use os dados simulados nos testes (já implementado)

### "Erro ao importar SQL"
→ Verifique se o script está sendo executado na base correta e com permissões adequadas

### "Testes passando mas funcionalidade não funcionando"
→ Compare seu código com a lógica dos testes. Eles mostram exatamente como deve funcionar.

## 📞 Contato para Dúvidas

Se precisar de ajuda para executar os testes ou entender algum caso específico, consulte:
- O arquivo `massa-dados-instrucoes.md` (este)
- Os comentários dentro do código Java
- A documentação da feature A4 que seu amigo enviou

---

**Entrega POO 2026 - Feature testes-massa-docs**  
*Autor: Parte da entrega para complementação do projeto Recanto do Sagrado Coração*  
*Data: 06/12/2026*
