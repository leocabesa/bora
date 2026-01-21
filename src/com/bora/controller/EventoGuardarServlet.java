package com.bora.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.bora.model.Evento;
import com.bora.service.EventoService;

@WebServlet("/eventos/guardar")
public class EventoGuardarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String creadorNombre = request.getParameter("creadorNombre");
        String creadorWhatsapp = request.getParameter("creadorWhatsapp");

        if (nombre == null || nombre.trim().isEmpty()) {
            request.setAttribute("error", "El nombre del evento es obligatorio.");
            request.getRequestDispatcher("/WEB-INF/views/eventos/nuevoEvento.jsp").forward(request, response);
            return;
        }

        if (creadorNombre == null || creadorNombre.trim().isEmpty()) {
            request.setAttribute("error", "Tu nombre (quien invita) es obligatorio.");
            request.getRequestDispatcher("/WEB-INF/views/eventos/nuevoEvento.jsp").forward(request, response);
            return;
        }

        if (creadorWhatsapp == null || creadorWhatsapp.trim().isEmpty()) {
            request.setAttribute("error", "Tu WhatsApp es obligatorio.");
            request.getRequestDispatcher("/WEB-INF/views/eventos/nuevoEvento.jsp").forward(request, response);
            return;
        }

        Evento evento = EventoService.crearEvento(
                nombre.trim(),
                creadorNombre.trim(),
                creadorWhatsapp.trim()
        );

        response.sendRedirect(request.getContextPath() + "/eventos/ver?id=" + evento.getId());
    }
}

