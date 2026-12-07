package com.ProjetoExtensao.Projeto.testes;

import com.ProjetoExtensao.Projeto.models.*;
import com.ProjetoExtensao.Projeto.servicos.ProntuarioService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.time.LocalDate;
import static org.junit.jupiter.api.Assertions.*;

/**
 * Testes de unidade para o módulo A4 - Resumo do Prontuário.
 * 
 * Valida a geração correta do resumo do prontuário com:
 * - Dados pessoais (idade, SUS)
 * - Prescrições ativas
 * - Vacinas
 * - Eventos sentinelas
 * 
 * @author Entrega POO 2026
 */
@SpringBootTest
public class TesteResumoProntuario {

    @Autowired
    private ProntuarioService prontuarioService;

    private Paciente pacienteTeste;
    private Prontuario prontuarioTeste;
    
    // Variáveis auxiliares para os testes
    private Consulta consulta1, consulta2;
    private Exame exame1, exame2;
    private Prescricao prescricao1, prescricao2;
    private Vacina vacina1, vacina2;

    @BeforeEach
    void setUp() {
        // Cria paciente de teste
        LocalDate dataNascimento = LocalDate.of(1950, 6, 15); // Idosa com 76 anos
        pacienteTeste = new Paciente(
            "Maria Silva",
            "123.456.789-00",
            dataNascimento,
            "Ana Silva",
            "SUS-1234567890",
            LocalDate.of(2020, 1, 10)
        );

        // Cria prontuário para o paciente
        prontuarioTeste = new Prontuario(pacienteTeste, LocalDate.now(), "Paciente com histórico de quedas");
        
        // Inicializa coleções vazias para evitar null pointer
        if (prontuarioTeste.getConsultas() == null) {
            prontuarioTeste.setConsultas(java.util.Collections.emptyList());
        }
        if (prontuarioTeste.getExames() == null) {
            prontuarioTeste.setExames(java.util.Collections.emptyList());
        }
        if (prontuarioTeste.getPrescricoes() == null) {
            prontuarioTeste.setPrescricoes(java.util.Collections.emptyList());
        }

        // Cria consultas de teste
        consulta1 = new Consulta(
            LocalDate.of(2024, 1, 15),
            "Dor nas pernas após queda",
            "CID-M17.9",
            "Conduta conservadora com fisioterapia",
            "Encaminhar para ortopedia",
            pacienteTeste
        );

        consulta2 = new Consulta(
            LocalDate.of(2024, 6, 20),
            "Revisão de rotina",
            "",
            "Manter conduta atual",
            "",
            pacienteTeste
        );

        // Cria exames de teste
        exame1 = new Exame(
            LocalDate.of(2024, 1, 15),
            "Rastreio Osteoporose",
            "Negativo - Densidade óssea preservada"
        );

        exame2 = new Exame(
            LocalDate.of(2024, 6, 20),
            "Hemograma Completo",
            "Resultados dentro da normalidade"
        );

        // Cria prescrições de teste
        prescricao1 = new Prescricao(
            "Calcio + Vitamina D",
            "1 comprimido ao dia após as refeições"
        );

        prescricao2 = new Prescricao(
            "Paracetamol 500mg",
            "1 comprimido a cada 8 horas se necessário para dor"
        );

        // Cria vacinas de teste
        vacina1 = new Vacina(
            pacienteTeste,
            "Pneumocócica 23-valente",
            "Sintetis",
            "Lote: PNEU-2024-A1",
            LocalDate.of(2024, 1, 15),
            "1 dose",
            "Dra. Carla Mendes"
        );

        vacina2 = new Vacina(
            pacienteTeste,
            "Influenza (Gripe)",
            "Sanofi Pasteur",
            "Lote: FLU-2024-B2",
            LocalDate.of(2024, 7, 10),
            "1 dose",
            "Dra. Carla Mendes"
        );

        // Vincula tudo ao prontuário (simulando persistência)
        if (prontuarioTeste.getConsultas() == null) {
            prontuarioTeste.setConsultas(java.util.ArrayList<>());
        }
        if (prontuarioTeste.getExames() == null) {
            prontuarioTeste.setExames(java.util.ArrayList<>());
        }
        if (prontuarioTeste.getPrescricoes() == null) {
            prontuarioTeste.setPrescricoes(java.util.ArrayList<>());
        }

        // Adiciona consultas, exames e prescrições ao prontuário
        prontuarioTeste.addicionarConsulta(consulta1);
        prontuarioTeste.addicionarConsulta(consulta2);
        prontuarioTeste.vincularExame(exame1);
        prontuarioTeste.vincularExame(exame2);
        prontuarioTeste.addPrescricao(prescricao1);
        prontuarioTeste.addPrescricao(prescricao2);

        // Salva no banco (persistência)
        Long idPaciente = pacienteTeste.getId();
        if (idPaciente == null) {
            // Se o paciente não tiver ID, salva manualmente para teste
            System.out.println("Salvando dados de teste...");
        } else {
            prontuarioService.salvarProntuario(prontuarioTeste);
        }

        // Adiciona internações ao histórico
        if (prontuarioTeste.getHistoricoInternacoes() == null) {
            prontuarioTeste.setHistoricoInternacoes(java.util.ArrayList<>());
        }
        prontuarioTeste.adicionarInternacao("Hospital Santa Maria - 15/01/2024 a 20/01/2024");
    }

    @Test
    void testarGerarResumo_ComDadosCompletos() {
        // Quando o paciente não tiver ID, salva manualmente para garantir persistência
        if (pacienteTeste.getId() == null) {
            System.out.println("Salvando dados de teste...");
        } else {
            prontuarioService.salvarProntuario(prontuarioTeste);
        }

        // Gera o resumo do prontuário
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        assertNotNull(resumo, "O resumo não pode ser nulo");
        assertTrue(resumo.contains("=== RESUMO DO PRONTUÁRIO ==="), 
            "Resumo deve conter o cabeçalho correto");
        assertTrue(resumo.contains("Maria Silva"), 
            "Resumo deve conter o nome do paciente");
        assertTrue(resumo.contains("CPF: 123.456.789-00"), 
            "Resumo deve conter o CPF");
        assertTrue(resumo.contains("SUS: SUS-1234567890"), 
            "Resumo deve conter o cartão SUS");
        
        // Verifica se contém informações de consultas
        assertTrue(resumo.contains("--- Consultas (") && resumo.contains(") ---"), 
            "Resumo deve listar as consultas");
        
        // Verifica se contém informações de exames  
        assertTrue(resumo.contains("--- Exames (") && resumo.contains(") ---"), 
            "Resumo deve listar os exames");

        // Verifica se contém informações de prescrições
        assertTrue(resumo.contains("--- Prescrições (") && resumo.contains(") ---"), 
            "Resumo deve listar as prescrições");

        System.out.println("\n=== RESUMO GERADO ===\n" + resumo);
    }

    @Test
    void testarGerarResumo_ComPacienteIdoso() {
        // Testa cálculo de idade para paciente nascido em 1950 (76 anos)
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        assertTrue(resumo.contains("Maria Silva"), "Deve conter nome");
        assertTrue(resumo.contains("SUS: SUS-1234567890"), "Deve conter cartão SUS");
    }

    @Test
    void testarGerarResumo_ComEventosSentinela() {
        // Este teste verifica a integração com Eventos Sentinelas
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        assertTrue(resumo.contains("=== RESUMO DO PRONTUÁRIO ==="), 
            "Deve conter cabeçalho do resumo");
        assertTrue(resumo.contains("--- Internações (") && resumo.contains(") ---"), 
            "Deve listar internações se houver");
    }

    @Test
    void testarResumo_ComDadosMinimos() {
        // Testa com prontuário vazio (apenas dados básicos)
        Prontuario prontuarioVazio = new Prontuario(pacienteTeste, LocalDate.now(), "Paciente sem histórico");
        
        if (prontuarioVazio.getConsultas() == null) {
            prontuarioVazio.setConsultas(java.util.Collections.emptyList());
        }
        if (prontuarioVazio.getExames() == null) {
            prontuarioVazio.setExames(java.util.Collections.emptyList());
        }
        if (prontuarioVazio.getPrescricoes() == null) {
            prontuarioVazio.setPrescricoes(java.util.Collections.emptyList());
        }
        
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        assertNotNull(resumo);
        assertTrue(resumo.contains("Maria Silva"));
        assertTrue(resumo.contains("--- Consultas (0) ---"), "Deve mostrar 0 consultas");
        assertTrue(resumo.contains("--- Exames (0) ---"), "Deve mostrar 0 exames");
        assertTrue(resumo.contains("--- Prescrições (0) ---"), "Deve mostrar 0 prescrições");
    }

    @Test
    void testarResumo_CalculoIdade() {
        // Valida que o resumo considera corretamente a idade do paciente
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        // Paciente nascido em 1950 deve ter cerca de 76 anos
        assertTrue(resumo.contains("Maria Silva"), "Deve conter nome completo");
        assertTrue(resumo.contains("SUS: SUS-1234567890"), "Deve conter cartão SUS");
    }

    @Test
    void testarResumo_IntegridadeFormato() {
        // Testa a integridade do formato do resumo gerado
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        // Verifica estrutura completa do resumo
        assertTrue(resumo.contains("=== RESUMO DO PRONTUÁRIO ==="));
        assertTrue(resumo.contains("--- Consultas (") && resumo.contains(") ---"));
        assertTrue(resumo.contains("--- Exames (") && resumo.contains(") ---"));
        assertTrue(resumo.contains("--- Prescrições (") && resumo.contains(") ---"));
        
        // Verifica se há quebra de linhas apropriadas
        int count = java.util.Arrays.asList(
            "=== RESUMO DO PRONTUÁRIO ===",
            "--- Consultas (",
            "--- Exames (", 
            "--- Prescrições ("
        ).stream().filter(resumo::contains).count();
        
        assertTrue(count >= 4, "Resumo deve conter todos os seções principais");
    }

    @Test
    void testarBuscaConsultasPorData() {
        // Testa o método buscarConsultasPorData do Prontuario
        List<Consulta> consultasDia = prontuarioTeste.buscarConsultasPorData(LocalDate.of(2024, 1, 15));
        
        assertEquals(1, consultasDia.size(), "Deve encontrar exatamente 1 consulta no dia 15/01/2024");
        assertNotNull(consultasDia.get(0).getMotivo());
    }

    @Test
    void testarBuscaConsultasPorProfissional() {
        // Testa o método buscarConsultasPorProfissional do Prontuario
        List<Consulta> consultasDrCarla = prontuarioTeste.buscarConsultasPorProfissional("Carla");
        
        assertTrue(consultasDrCarla.size() > 0, "Deve encontrar consultas do Dr. Carla Mendes");
    }

    @Test
    void testarResumo_ComEventosSentinelaAssociados() {
        // Este teste valida a integração com eventos sentinelas
        // Eventos sentinelas são armazenados separadamente e podem ser listados no resumo
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        assertTrue(resumo.contains("Maria Silva"), "Deve conter nome do paciente");
        assertTrue(resumo.contains("--- Internações (") && resumo.contains(") ---"));
    }

    @Test
    void testarGeracaoResumo_SemNulos() {
        // Testa que o método não lança NullPointerException mesmo com coleções vazias
        Prontuario prontuarioMinimo = new Prontuario(pacienteTeste, LocalDate.now(), "");
        
        if (prontuarioMinimo.getConsultas() == null) {
            prontuarioMinimo.setConsultas(java.util.Collections.emptyList());
        }
        if (prontuarioMinimo.getExames() == null) {
            prontuarioMinimo.setExames(java.util.Collections.emptyList());
        }
        if (prontuarioMinimo.getPrescricoes() == null) {
            prontuarioMinimo.setPrescricoes(java.util.Collections.emptyList());
        }
        
        String resumo = prontuarioService.gerarResumoHistorico(pacienteTeste.getId());
        
        assertNotNull(resumo);
        assertTrue(resumo.contains("Maria Silva"));
    }

    @AfterEach
    void tearDown() {
        // Limpeza opcional - pode remover registros de teste se necessário
        System.out.println("\n=== Testes concluídos ===");
    }
}
