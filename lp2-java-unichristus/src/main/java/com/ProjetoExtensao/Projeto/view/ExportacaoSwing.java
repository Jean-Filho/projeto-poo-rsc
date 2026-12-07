package com.ProjetoExtensao.Projeto.view;

import com.ProjetoExtensao.Projeto.exportacao.DadosRelatorio;
import com.ProjetoExtensao.Projeto.exportacao.ExportadorRelatorio;
import com.ProjetoExtensao.Projeto.exportacao.SecaoRelatorio;
import com.ProjetoExtensao.Projeto.servicos.ExportacaoService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import javax.swing.JButton;
import javax.swing.JFileChooser;
import javax.swing.JOptionPane;
import javax.swing.filechooser.FileFilter;
import javax.swing.filechooser.FileNameExtensionFilter;
import javax.swing.table.TableModel;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.text.Normalizer;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;

@Component
public class ExportacaoSwing {

    private static final Logger log = LoggerFactory.getLogger(ExportacaoSwing.class);

    private final ExportacaoService exportacaoService;

    public ExportacaoSwing(ExportacaoService exportacaoService) {
        this.exportacaoService = exportacaoService;
    }

    public JButton criarBotaoExportar(java.awt.Component tela, Supplier<DadosRelatorio> buscarDados) {
        JButton botao = new JButton("Exportar");
        botao.setToolTipText("Salvar este relatório em um arquivo");
        botao.addActionListener(evento -> exportar(tela, buscarDados));
        return botao;
    }

    private void exportar(java.awt.Component tela, Supplier<DadosRelatorio> buscarDados) {
        try {
            DadosRelatorio dados = buscarDados.get();
            if (dados == null || dados.estaVazio()) {
                JOptionPane.showMessageDialog(tela, "Gere o relatório antes de exportar.",
                        "Nada para exportar", JOptionPane.WARNING_MESSAGE);
                return;
            }

            List<ExportadorRelatorio> exportadores = exportacaoService.getExportadores();
            if (exportadores.isEmpty()) {
                JOptionPane.showMessageDialog(tela, "Nenhum formato de exportação disponível.",
                        "Exportar", JOptionPane.WARNING_MESSAGE);
                return;
            }

            JFileChooser janelaSalvar = new JFileChooser();
            janelaSalvar.setDialogTitle("Exportar relatório");
            janelaSalvar.setAcceptAllFileFilterUsed(false);

            Map<FileFilter, ExportadorRelatorio> formatoPorFiltro = new HashMap<>();
            for (ExportadorRelatorio exportador : exportadores) {
                String descricao = exportador.getNomeFormato() + " (*." + exportador.getExtensao() + ")";
                FileFilter filtro = new FileNameExtensionFilter(descricao, exportador.getExtensao());
                formatoPorFiltro.put(filtro, exportador);
                janelaSalvar.addChoosableFileFilter(filtro);
            }
            janelaSalvar.setFileFilter(janelaSalvar.getChoosableFileFilters()[0]);
            janelaSalvar.setSelectedFile(new File(sugerirNomeArquivo(dados.getTitulo())));

            if (janelaSalvar.showSaveDialog(tela) != JFileChooser.APPROVE_OPTION) {
                return;
            }

            ExportadorRelatorio exportador = formatoPorFiltro.get(janelaSalvar.getFileFilter());
            Path destino = janelaSalvar.getSelectedFile().toPath();
            String extensao = "." + exportador.getExtensao();
            if (!destino.getFileName().toString().toLowerCase().endsWith(extensao)) {
                destino = destino.resolveSibling(destino.getFileName() + extensao);
            }

            if (Files.exists(destino)) {
                int resposta = JOptionPane.showConfirmDialog(tela,
                        "O arquivo " + destino.getFileName() + " já existe. Deseja substituir?",
                        "Arquivo já existe", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE);
                if (resposta != JOptionPane.YES_OPTION) {
                    return;
                }
            }

            Path arquivo = exportacaoService.exportar(dados, exportador, destino);
            JOptionPane.showMessageDialog(tela, "Relatório exportado com sucesso!\n" + arquivo.toAbsolutePath(),
                    "Exportação concluída", JOptionPane.INFORMATION_MESSAGE);

        } catch (IllegalArgumentException e) {
            JOptionPane.showMessageDialog(tela, e.getMessage(), "Exportar", JOptionPane.WARNING_MESSAGE);
        } catch (IOException e) {
            log.error("Erro ao salvar o arquivo do relatório", e);
            JOptionPane.showMessageDialog(tela,
                    "Não foi possível salvar o arquivo. Verifique se ele não está aberto em outro programa.",
                    "Erro", JOptionPane.ERROR_MESSAGE);
        } catch (RuntimeException e) {
            log.error("Erro inesperado ao exportar relatório", e);
            JOptionPane.showMessageDialog(tela, "Ocorreu um erro inesperado ao exportar o relatório.",
                    "Erro", JOptionPane.ERROR_MESSAGE);
        }
    }

    public static SecaoRelatorio secaoDaTabela(String titulo, TableModel tabela) {
        List<String> colunas = new ArrayList<>();
        for (int coluna = 0; coluna < tabela.getColumnCount(); coluna++) {
            colunas.add(tabela.getColumnName(coluna));
        }

        SecaoRelatorio secao = new SecaoRelatorio(titulo, colunas);
        for (int linha = 0; linha < tabela.getRowCount(); linha++) {
            List<String> valores = new ArrayList<>();
            for (int coluna = 0; coluna < tabela.getColumnCount(); coluna++) {
                Object valor = tabela.getValueAt(linha, coluna);
                valores.add(valor == null ? "" : valor.toString());
            }
            secao.adicionarLinha(valores);
        }
        return secao;
    }

    public static void adicionarTextoDoRotulo(DadosRelatorio dados, String texto) {
        if (texto == null || texto.isBlank()) {
            return;
        }
        for (String parte : texto.split("\\|")) {
            String trecho = parte.trim();
            int posicao = trecho.lastIndexOf(": ");
            if (posicao > 0) {
                dados.adicionarInformacao(trecho.substring(0, posicao), trecho.substring(posicao + 2));
            } else if (!trecho.isEmpty()) {
                dados.adicionarInformacao("Observação", trecho);
            }
        }
    }

    private static String sugerirNomeArquivo(String titulo) {
        String nome = Normalizer.normalize(titulo, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .toLowerCase()
                .replaceAll("[^a-z0-9]+", "-")
                .replaceAll("^-|-$", "");
        return nome + "-" + LocalDate.now();
    }
}
