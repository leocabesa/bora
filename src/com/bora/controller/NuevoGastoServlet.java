package com.bora.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.bora.model.Evento;
import com.bora.service.EventoService;

@WebServlet("/gastos/nuevo")
public class NuevoGastoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String eventoIdStr = request.getParameter("eventoId");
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

        request.setAttribute("evento", evento);
        request.getRequestDispatcher("/WEB-INF/views/gastos/nuevoGasto.jsp")
               .forward(request, response);
    }
}
