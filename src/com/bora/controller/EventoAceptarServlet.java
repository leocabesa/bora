package com.bora.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bora.model.Evento;
import com.bora.model.Participante;
import com.bora.service.EventoService;

@WebServlet("/eventos/aceptar")
public class EventoAceptarServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // GET: mostrar pantalla de aceptar (por link)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id"); // viene del link ?id=1
        int eventoId;

        try {
            eventoId = Integer.parseInt(idStr);
        } catch (Exception e) {
            response.sendError(400, "Evento inválido");
            return;
        }

        Evento evento = EventoService.buscarPorId(eventoId);
        if (evento == null) {
            response.sendError(404, "Evento no encontrado");
            return;
        }

        request.setAttribute("evento", evento);
        request.getRequestDispatcher("/WEB-INF/views/eventos/invitacion/aceptar.jsp").forward(request, response);
    }

    // POST: aceptar e ingresar al evento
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

        Evento evento = EventoService.buscarPorId(eventoId);
        if (evento == null) {
            response.sendError(404, "Evento no encontrado");
            return;
        }

        if (nombre == null || nombre.trim().isEmpty()) {
            request.setAttribute("evento", evento);
            request.setAttribute("error", "Nombre obligatorio");
            request.getRequestDispatcher("/WEB-INF/views/eventos/invitacion/aceptar.jsp").forward(request, response);
            return;
        }

        if (whatsapp == null || whatsapp.trim().isEmpty()) {
            request.setAttribute("evento", evento);
            request.setAttribute("error", "WhatsApp obligatorio");
            request.getRequestDispatcher("/WEB-INF/views/eventos/invitacion/aceptar.jsp").forward(request, response);
            return;
        }

        // Evitar duplicados por WhatsApp
        if (evento.existeWhatsapp(whatsapp.trim())) {
            request.setAttribute("evento", evento);
            request.setAttribute("error", "Ese WhatsApp ya está registrado en este evento.");
            request.getRequestDispatcher("/WEB-INF/views/eventos/invitacion/aceptar.jsp").forward(request, response);
            return;
        }

        // Entra como participante (por defecto paga todo)
        evento.agregarParticipante(new Participante(nombre.trim(), whatsapp.trim(), true));

        response.sendRedirect(request.getContextPath() + "/eventos/ver?id=" + eventoId);
    }
}



