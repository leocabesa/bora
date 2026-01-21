package com.bora.model;

import java.util.ArrayList;
import java.util.List;

public class Evento {

    private int id;
    private String nombre;

    private String creadorNombre;
    private String creadorWhatsapp;

    private List<Gasto> gastos = new ArrayList<>();
    private List<Participante> participantes = new ArrayList<>();

    public Evento() {}

    public Evento(int id, String nombre) {
        this.id = id;
        this.nombre = nombre;
    }

    // ---------- getters/setters básicos ----------
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getCreadorNombre() { return creadorNombre; }
    public void setCreadorNombre(String creadorNombre) { this.creadorNombre = creadorNombre; }

    public String getCreadorWhatsapp() { return creadorWhatsapp; }
    public void setCreadorWhatsapp(String creadorWhatsapp) { this.creadorWhatsapp = creadorWhatsapp; }

    public List<Gasto> getGastos() { return gastos; }
    public void setGastos(List<Gasto> gastos) { this.gastos = gastos; }

    public List<Participante> getParticipantes() { return participantes; }

    // ---------- lógica ----------
    public void agregarGasto(Gasto gasto) {
        if (gasto == null) return;
        this.gastos.add(gasto);
    }

    public Participante buscarParticipantePorWhatsapp(String whatsapp) {
        if (whatsapp == null) return null;
        String w = whatsapp.trim();
        if (w.isEmpty()) return null;

        for (Participante p : participantes) {
            if (p.getWhatsapp() != null && p.getWhatsapp().trim().equalsIgnoreCase(w)) {
                return p;
            }
        }
        return null;
    }

    public boolean existeWhatsapp(String whatsapp) {
        return buscarParticipantePorWhatsapp(whatsapp) != null;
    }

    public boolean agregarParticipante(Participante participante) {
        if (participante == null) return false;

        String w = participante.getWhatsapp();
        if (w == null || w.trim().isEmpty()) return false;

        Participante ya = buscarParticipantePorWhatsapp(w);
        if (ya != null) {
            if (participante.getNombre() != null && !participante.getNombre().trim().isEmpty()) {
                ya.setNombre(participante.getNombre().trim());
            }
            return false;
        }

        this.participantes.add(participante);
        return true;
    }


    public boolean actualizarParticipacion(String whatsapp, boolean pagaAlcohol) {
        Participante p = buscarParticipantePorWhatsapp(whatsapp);
        if (p == null) return false;
        p.setPagaAlcohol(pagaAlcohol);
        return true;
    }
}

