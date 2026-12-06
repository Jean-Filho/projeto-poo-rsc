package com.ProjetoExtensao.Projeto.exportacao;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Clock;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

public abstract class ExportadorRelatorioBase implements ExportadorRelatorio {

    public static final String NOME_INSTITUICAO = "Casa de Repouso de Idosas Recanto do Sagrado Coração";

    private static final DateTimeFormatter FORMATO_DATA = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private final Clock relogio;

    protected ExportadorRelatorioBase() {
        this(Clock.systemDefaultZone());
    }

    protected ExportadorRelatorioBase(Clock relogio) {
        this.relogio = relogio;
    }

    @Override
    public final Path exportar(DadosRelatorio dados, Path destino) throws IOException {
        if (dados == null || dados.estaVazio()) {
            throw new IllegalArgumentException("O relatório está vazio. Gere o relatório antes de exportar.");
        }
        if (destino == null) {
            throw new IllegalArgumentException("Escolha onde salvar o arquivo.");
        }

        Path arquivo = colocarExtensao(destino);
        Path pasta = arquivo.toAbsolutePath().getParent();
        if (pasta != null) {
            Files.createDirectories(pasta);
        }

        escrever(dados, montarCabecalho(dados), arquivo);
        return arquivo;
    }

    protected List<String> montarCabecalho(DadosRelatorio dados) {
        String dataEmissao = LocalDateTime.now(relogio).format(FORMATO_DATA);

        List<String> cabecalho = new ArrayList<>();
        cabecalho.add(NOME_INSTITUICAO);
        cabecalho.add("Relatório: " + dados.getTitulo());
        cabecalho.add("Emitido em: " + dataEmissao);
        return cabecalho;
    }

    protected abstract void escrever(DadosRelatorio dados, List<String> cabecalho, Path arquivo) throws IOException;

    private Path colocarExtensao(Path destino) {
        String extensao = "." + getExtensao();
        String nomeArquivo = destino.getFileName().toString();

        if (nomeArquivo.toLowerCase().endsWith(extensao)) {
            return destino;
        }
        return destino.resolveSibling(nomeArquivo + extensao);
    }
}
