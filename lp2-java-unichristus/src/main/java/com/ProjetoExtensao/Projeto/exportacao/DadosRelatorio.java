package com.ProjetoExtensao.Projeto.exportacao;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class DadosRelatorio {

    private final String titulo;
    private final Map<String, String> informacoes = new LinkedHashMap<>();
    private final List<SecaoRelatorio> secoes = new ArrayList<>();

    public DadosRelatorio(String titulo) {
        if (titulo == null || titulo.isBlank()) {
            throw new IllegalArgumentException("O relatório precisa de um título.");
        }
        this.titulo = titulo.trim();
    }

    public DadosRelatorio adicionarInformacao(String rotulo, Object valor) {
        if (rotulo == null || rotulo.isBlank()) {
            throw new IllegalArgumentException("A informação precisa de um rótulo.");
        }
        String texto = valor == null ? "" : valor.toString().trim();
        informacoes.put(rotulo.trim(), texto);
        return this;
    }

    public DadosRelatorio adicionarSecao(SecaoRelatorio secao) {
        if (secao == null) {
            throw new IllegalArgumentException("A seção não pode ser nula.");
        }
        secoes.add(secao);
        return this;
    }

    public String getTitulo() {
        return titulo;
    }

    public Map<String, String> getInformacoes() {
        return new LinkedHashMap<>(informacoes);
    }

    public List<SecaoRelatorio> getSecoes() {
        return new ArrayList<>(secoes);
    }

    public boolean estaVazio() {
        if (!informacoes.isEmpty()) {
            return false;
        }
        for (SecaoRelatorio secao : secoes) {
            if (!secao.estaVazia()) {
                return false;
            }
        }
        return true;
    }
}
