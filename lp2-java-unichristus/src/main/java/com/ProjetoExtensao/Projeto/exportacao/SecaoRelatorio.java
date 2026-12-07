package com.ProjetoExtensao.Projeto.exportacao;

import java.util.ArrayList;
import java.util.List;

public class SecaoRelatorio {

    private final String titulo;
    private final List<String> colunas;
    private final List<List<String>> linhas = new ArrayList<>();

    public SecaoRelatorio(String titulo, List<String> colunas) {
        if (titulo == null || titulo.isBlank()) {
            throw new IllegalArgumentException("A seção do relatório precisa de um título.");
        }
        if (colunas == null || colunas.isEmpty()) {
            throw new IllegalArgumentException("A seção " + titulo + " precisa de pelo menos uma coluna.");
        }
        this.titulo = titulo;
        this.colunas = new ArrayList<>(colunas);
    }

    public void adicionarLinha(List<String> valores) {
        List<String> linha = new ArrayList<>();
        for (String valor : valores) {
            linha.add(valor == null ? "" : valor);
        }
        linhas.add(linha);
    }

    public String getTitulo() {
        return titulo;
    }

    public List<String> getColunas() {
        return List.copyOf(colunas);
    }

    public List<List<String>> getLinhas() {
        return List.copyOf(linhas);
    }

    public boolean estaVazia() {
        return linhas.isEmpty();
    }
}
