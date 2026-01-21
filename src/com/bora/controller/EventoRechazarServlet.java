package com.bora.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.bora.model.Evento;
import com.bora.service.EventoService;

@WebServlet("/eventos/rechazar")
public class EventoRechazarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        int id;

        try {
            id = Integer.parseInt(idStr);
        } catch (Exception e) {
            response.sendError(400, "Id inválido");
            return;
        }

        Evento evento = EventoService.buscarPorId(id);
        if (evento == null) {
            response.sendError(404, "Evento no encontrado");
            return;
        }

        request.setAttribute("evento", evento);
        request.getRequestDispatcher("/WEB-INF/views/eventos/invitacion/invitacion_rechazar.jsp")
               .forward(request, response);
    }
}

