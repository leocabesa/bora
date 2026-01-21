package com.bora.service;

import java.util.ArrayList;
import java.util.List;

import com.bora.model.Evento;
import com.bora.model.Participante;

public class EventoService {

    private static final List<Evento> eventos = new ArrayList<>();
    private static int nextId = 1;

    public static Evento crearEvento(String nombre, String creadorNombre, String creadorWhatsapp) {
        Evento e = new Evento(nextId++, nombre);
        e.setCreadorNombre(creadorNombre);
        e.setCreadorWhatsapp(creadorWhatsapp);

        // El creador queda como participante automáticamente (por WhatsApp único)
        e.agregarParticipante(new Participante(creadorNombre, creadorWhatsapp, true)); // por defecto “Paga Todo”
        eventos.add(e);
        return e;
    }

    // Si en algún lado todavía llamás crearEvento(String), lo dejamos para compatibilidad.
    public static Evento crearEvento(String nombre) {
        return crearEvento(nombre, "Creador", "SIN-WPP");
    }

    public static List<Evento> listar() {
        return eventos;
    }

    public static Evento buscarPorId(int id) {
        for (Evento e : eventos) {
            if (e.getId() == id) return e;
        }
        return null;
    }
}
