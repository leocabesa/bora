package com.bora.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.bora.service.EventoService;

@WebServlet("/eventos")
public class EventoListarServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("eventos", EventoService.listar());
        request.getRequestDispatcher("/WEB-INF/views/eventos/listaEventos.jsp").forward(request, response);
    }
}
