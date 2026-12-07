package com.ProjetoExtensao.Projeto.servicos;

import com.ProjetoExtensao.Projeto.exportacao.DadosRelatorio;
import com.ProjetoExtensao.Projeto.exportacao.ExportadorRelatorio;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

@Service
public class ExportacaoService {

    private static final Logger log = LoggerFactory.getLogger(ExportacaoService.class);

    private final List<ExportadorRelatorio> exportadores;

    public ExportacaoService(List<ExportadorRelatorio> exportadores) {
        this.exportadores = new ArrayList<>(exportadores);
        this.exportadores.sort(Comparator.comparing(ExportadorRelatorio::getNomeFormato));
    }

    public List<ExportadorRelatorio> getExportadores() {
        return List.copyOf(exportadores);
    }

    public Path exportar(DadosRelatorio dados, ExportadorRelatorio exportador, Path destino) throws IOException {
        if (exportador == null) {
            throw new IllegalArgumentException("Escolha um formato para exportar.");
        }

        try {
            Path arquivo = exportador.exportar(dados, destino);
            log.info("Relatório {} exportado em {}: {}", dados.getTitulo(), exportador.getNomeFormato(), arquivo);
            return arquivo;
        } catch (IOException e) {
            log.error("Erro ao exportar o relatório para {}", destino, e);
            throw e;
        }
    }
}
