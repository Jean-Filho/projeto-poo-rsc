package com.ProjetoExtensao.Projeto.models;

import org.junit.jupiter.api.Test;

import com.ProjetoExtensao.Projeto.utils.EventosOcorridos;

import java.time.LocalDate;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class ProntuarioResumoTest {

    @Test
    void deveGerarResumoComIdadePrescricoesAtivasVacinasEEventosSentinela() {
        Paciente paciente = new Paciente();
        paciente.setNomeCompleto("Maria Silva");
        paciente.setCpf("12345678901");
        paciente.setCartaoSUS("700000000000001");
        paciente.setDataNascimento(LocalDate.of(1950, 5, 10));
        paciente.setDataEntrada(LocalDate.of(2025, 1, 15));

        Prontuario prontuario = new Prontuario(paciente, LocalDate.of(2025, 1, 16), "Acompanhamento");

        Prescricao ativa = new Prescricao();
        ativa.setMedicamento("Losartana");
        ativa.setDosagem("50 mg");
        ativa.setInstrucoes("1x ao dia");
        ativa.setAtiva(true);

        Prescricao inativa = new Prescricao();
        inativa.setMedicamento("Dipirona");
        inativa.setDosagem("500 mg");
        inativa.setAtiva(false);

        prontuario.addPrescricao(ativa);
        prontuario.addPrescricao(inativa);

        Vacina vacina = new Vacina();
        vacina.setNomeVacina("Influenza");
        vacina.setDosagem("0,5 mL");
        vacina.setDataAplicacao(LocalDate.of(2026, 4, 20));

        EventoSentinela evento = new EventoSentinela();
        evento.setDataEvento(LocalDate.of(2026, 6, 1));
        evento.setEventosOcorridos(EventosOcorridos.values()[0]);
        evento.setDescricao("Sem fratura");

        String resumo = prontuario.gerarResumo(
                List.of(vacina),
                List.of(evento),
                LocalDate.of(2026, 12, 6)
        );

        assertTrue(resumo.contains("Idade: 76 anos"));
        assertTrue(resumo.contains("Data de Entrada: 15/01/2025"));
        assertTrue(resumo.contains("Losartana"));
        assertFalse(resumo.contains("Dipirona"));
        assertTrue(resumo.contains("Influenza"));
        assertTrue(resumo.contains(EventosOcorridos.values()[0].toString()));
    }
}