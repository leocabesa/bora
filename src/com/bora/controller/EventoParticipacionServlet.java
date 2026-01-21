package com.bora.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bora.model.Evento;
import com.bora.service.EventoService;

@WebServlet("/eventos/participacion")
public class EventoParticipacionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String eventoIdStr = request.getParameter("eventoId");
        String whatsapp = request.getParameter("whatsapp");
        String pagaAlcoholStr = request.getParameter("pagaAlcohol");

        int eventoId;
        try {
            eventoId = Integer.parseInt(eventoIdStr);
        } catch (Exception e) {
            response.sendError(400, "Evento inválido");
            return;
        }

        if (whatsapp == null || whatsapp.trim().isEmpty()) {
            response.sendError(400, "WhatsApp obligatorio");
            return;
        }

        Evento evento = EventoService.buscarPorId(eventoId);
        if (evento == null) {
            response.sendError(404, "Evento no encontrado");
            return;
        }

        boolean pagaAlcohol = "true".equalsIgnoreCase(pagaAlcoholStr);

        boolean ok = evento.actualizarParticipacion(whatsapp.trim(), pagaAlcohol);
        if (!ok) {
            response.sendError(404, "Participante no encontrado");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/eventos/ver?id=" + eventoId);
    }
}

