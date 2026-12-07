package com.ProjetoExtensao.Projeto.exportacao;

import java.io.IOException;
import java.nio.file.Path;

public interface ExportadorRelatorio {

    String getNomeFormato();

    String getExtensao();

    Path exportar(DadosRelatorio dados, Path destino) throws IOException;
}
