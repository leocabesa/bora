package com.bora.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bora.model.Evento;
import com.bora.service.EventoService;

@WebServlet("/eventos/ver")
public class EventoVerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String tab = request.getParameter("tab"); // participantes | gastos | resumen | null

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

        String jsp;
        if ("participantes".equalsIgnoreCase(tab)) {
            jsp = "/WEB-INF/views/eventos/participantes.jsp";
        } else if ("gastos".equalsIgnoreCase(tab)) {
            jsp = "/WEB-INF/views/eventos/gastos.jsp";
        } else if ("resumen".equalsIgnoreCase(tab)) {
            jsp = "/WEB-INF/views/eventos/resumen.jsp";
        } else {
            jsp = "/WEB-INF/views/eventos/verEvento.jsp"; // home simple
        }

        request.getRequestDispatcher(jsp).forward(request, response);
    }
}



