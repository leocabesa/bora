package com.bora.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.bora.model.Evento;
import com.bora.model.Participante;
import com.bora.service.EventoService;

@WebServlet("/eventos/unirse")
public class EventoUnirseServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String eventoIdStr = request.getParameter("eventoId");
        String nombre = request.getParameter("nombre");
        String whatsapp = request.getParameter("whatsapp");

        int eventoId;
        try {
            eventoId = Integer.parseInt(eventoIdStr);
        } catch (Exception e) {
            response.sendError(400, "Evento inválido");
            return;
        }

        if (nombre == null || nombre.trim().isEmpty()) {
            response.sendError(400, "Nombre obligatorio");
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

        boolean ok = evento.agregarParticipante(new Participante(nombre.trim(), whatsapp.trim()));

        if (!ok) {
            // Whatsapp repetido (o datos vacíos)
            request.setAttribute("error", "Ese WhatsApp ya está registrado en este evento.");
            request.setAttribute("evento", evento);
            request.getRequestDispatcher("/WEB-INF/views/eventos/verEvento.jsp").forward(request, response);
            return;
        }

        response.sendRedirect(request.getContextPath() + "/eventos/ver?id=" + eventoId);
    }
}
