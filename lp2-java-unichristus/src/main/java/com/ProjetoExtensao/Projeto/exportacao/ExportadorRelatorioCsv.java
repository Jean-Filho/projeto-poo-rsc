package com.ProjetoExtensao.Projeto.exportacao;

import org.springframework.stereotype.Component;

import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Clock;
import java.util.List;
import java.util.Map;

@Component
public class ExportadorRelatorioCsv extends ExportadorRelatorioBase {

    public static final String SEPARADOR = ";";
    public static final String BOM = "\uFEFF";
    private static final String QUEBRA_DE_LINHA = "\r\n";

    public ExportadorRelatorioCsv() {
        super();
    }

    public ExportadorRelatorioCsv(Clock relogio) {
        super(relogio);
    }

    @Override
    public String getNomeFormato() {
        return "CSV (Excel)";
    }

    @Override
    public String getExtensao() {
        return "csv";
    }

    @Override
    protected void escrever(DadosRelatorio dados, List<String> cabecalho, Path arquivo) throws IOException {
        try (BufferedWriter escritor = Files.newBufferedWriter(arquivo, StandardCharsets.UTF_8)) {
            escritor.write(BOM);

            for (String linha : cabecalho) {
                escreverLinha(escritor, List.of(linha));
            }

            if (!dados.getInformacoes().isEmpty()) {
                escritor.write(QUEBRA_DE_LINHA);
                for (Map.Entry<String, String> informacao : dados.getInformacoes().entrySet()) {
                    escreverLinha(escritor, List.of(informacao.getKey(), informacao.getValue()));
                }
            }

            for (SecaoRelatorio secao : dados.getSecoes()) {
                escritor.write(QUEBRA_DE_LINHA);
                escreverLinha(escritor, List.of(secao.getTitulo()));
                escreverLinha(escritor, secao.getColunas());

                if (secao.estaVazia()) {
                    escreverLinha(escritor, List.of("Nenhum registro."));
                }
                for (List<String> linha : secao.getLinhas()) {
                    escreverLinha(escritor, linha);
                }
            }
        }
    }

    private void escreverLinha(BufferedWriter escritor, List<String> valores) throws IOException {
        StringBuilder linha = new StringBuilder();
        for (int i = 0; i < valores.size(); i++) {
            if (i > 0) {
                linha.append(SEPARADOR);
            }
            linha.append(tratarValor(valores.get(i)));
        }
        escritor.write(linha.toString());
        escritor.write(QUEBRA_DE_LINHA);
    }

    public static String tratarValor(String valor) {
        if (valor == null) {
            return "";
        }

        String texto = valor;
        if (pareceFormula(texto)) {
            texto = "'" + texto;
        }

        boolean precisaDeAspas = texto.contains(SEPARADOR) || texto.contains("\"")
                || texto.contains("\n") || texto.contains("\r");
        if (precisaDeAspas) {
            texto = "\"" + texto.replace("\"", "\"\"") + "\"";
        }
        return texto;
    }

    private static boolean pareceFormula(String texto) {
        if (texto.length() < 2) {
            return false;
        }
        char primeiro = texto.charAt(0);
        if (primeiro == '=' || primeiro == '+' || primeiro == '@') {
            return true;
        }
        return primeiro == '-' && !Character.isDigit(texto.charAt(1));
    }
}
