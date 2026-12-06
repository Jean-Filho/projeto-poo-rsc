package com.ProjetoExtensao.Projeto.exportacao;

import com.ProjetoExtensao.Projeto.servicos.ExportacaoService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Clock;
import java.time.Instant;
import java.time.ZoneId;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class ExportadorRelatorioCsvTest {

    private static final Clock DATA_FIXA =
            Clock.fixed(Instant.parse("2026-12-06T21:30:00Z"), ZoneId.of("America/Fortaleza"));

    @TempDir
    Path pasta;

    private ExportadorRelatorioCsv exportador;

    @BeforeEach
    void setUp() {
        exportador = new ExportadorRelatorioCsv(DATA_FIXA);
    }

    private DadosRelatorio criarRelatorio() {
        SecaoRelatorio vacinas = new SecaoRelatorio("Vacinas", List.of("Vacina", "Lote", "Data de Aplicação"));
        vacinas.adicionarLinha(List.of("Influenza", "AB123", "10/05/2026"));
        vacinas.adicionarLinha(List.of("COVID-19; reforço", "CD456", "02/06/2026"));

        return new DadosRelatorio("Relatório Individual")
                .adicionarInformacao("Nome", "Maria da Silva")
                .adicionarInformacao("CPF", "123.456.789-00")
                .adicionarSecao(vacinas);
    }

    private String ler(Path arquivo) throws IOException {
        return Files.readString(arquivo, StandardCharsets.UTF_8);
    }

    @Test
    void cabecalhoTemInstituicaoTituloEDataDeEmissao() throws IOException {
        Path arquivo = exportador.exportar(criarRelatorio(), pasta.resolve("relatorio.csv"));
        List<String> linhas = ler(arquivo).lines().toList();

        assertEquals(ExportadorRelatorioCsv.BOM + ExportadorRelatorioBase.NOME_INSTITUICAO, linhas.get(0));
        assertEquals("Relatório: Relatório Individual", linhas.get(1));
        assertEquals("Emitido em: 06/12/2026 18:30", linhas.get(2));
    }

    @Test
    void usaPontoEVirgulaComoSeparador() throws IOException {
        Path arquivo = exportador.exportar(criarRelatorio(), pasta.resolve("relatorio.csv"));
        String conteudo = ler(arquivo);

        assertTrue(conteudo.startsWith(ExportadorRelatorioCsv.BOM));
        assertTrue(conteudo.contains("Nome;Maria da Silva"));
        assertTrue(conteudo.contains("Vacina;Lote;Data de Aplicação"));
        assertTrue(conteudo.contains("Influenza;AB123;10/05/2026"));
    }

    @Test
    void valorComPontoEVirgulaFicaEntreAspas() throws IOException {
        Path arquivo = exportador.exportar(criarRelatorio(), pasta.resolve("relatorio.csv"));

        assertTrue(ler(arquivo).contains("\"COVID-19; reforço\";CD456;02/06/2026"));
    }

    @Test
    void aspasDentroDoValorSaoDuplicadas() {
        assertEquals("\"Dipirona \"\"500mg\"\"\"", ExportadorRelatorioCsv.tratarValor("Dipirona \"500mg\""));
    }

    @Test
    void textoQuePareceFormulaGanhaApostrofo() {
        assertEquals("'=SOMA(A1:A9)", ExportadorRelatorioCsv.tratarValor("=SOMA(A1:A9)"));
        assertEquals("'@cmd", ExportadorRelatorioCsv.tratarValor("@cmd"));
        assertEquals("-12,5", ExportadorRelatorioCsv.tratarValor("-12,5"));
        assertEquals("-", ExportadorRelatorioCsv.tratarValor("-"));
        assertEquals("", ExportadorRelatorioCsv.tratarValor(null));
    }

    @Test
    void colocaExtensaoCsvQuandoFalta() throws IOException {
        Path arquivo = exportador.exportar(criarRelatorio(), pasta.resolve("relatorio"));

        assertEquals("relatorio.csv", arquivo.getFileName().toString());
        assertTrue(Files.exists(arquivo));
    }

    @Test
    void secaoSemLinhasMostraNenhumRegistro() throws IOException {
        DadosRelatorio dados = new DadosRelatorio("Relatório Individual")
                .adicionarInformacao("Nome", "Maria da Silva")
                .adicionarSecao(new SecaoRelatorio("Prescrições", List.of("Medicamento")));

        Path arquivo = exportador.exportar(dados, pasta.resolve("relatorio.csv"));

        assertTrue(ler(arquivo).contains("Prescrições\r\nMedicamento\r\nNenhum registro."));
    }

    @Test
    void naoExportaRelatorioVazio() {
        DadosRelatorio vazio = new DadosRelatorio("Percentual de Vacinação");

        IllegalArgumentException erro = assertThrows(IllegalArgumentException.class,
                () -> exportador.exportar(vazio, pasta.resolve("relatorio.csv")));
        assertTrue(erro.getMessage().contains("vazio"));
    }

    @Test
    void novoFormatoFuncionaSemMudarAsOutrasClasses() throws IOException {
        ExportadorRelatorio exportadorTexto = new ExportadorRelatorioBase(DATA_FIXA) {
            @Override
            public String getNomeFormato() {
                return "Texto simples";
            }

            @Override
            public String getExtensao() {
                return "txt";
            }

            @Override
            protected void escrever(DadosRelatorio dados, List<String> cabecalho, Path arquivo) throws IOException {
                Files.write(arquivo, cabecalho, StandardCharsets.UTF_8);
            }
        };
        ExportacaoService servico = new ExportacaoService(List.of(exportador, exportadorTexto));

        Path arquivo = servico.exportar(criarRelatorio(), exportadorTexto, pasta.resolve("relatorio"));

        assertEquals(2, servico.getExportadores().size());
        assertEquals("relatorio.txt", arquivo.getFileName().toString());
        assertTrue(ler(arquivo).contains("Emitido em: 06/12/2026 18:30"));
    }
}
