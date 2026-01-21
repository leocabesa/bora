package com.bora.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bora.model.Evento;
import com.bora.model.Gasto;
import com.bora.model.Participante;
import com.bora.service.EventoService;

@WebServlet("/gastos/guardar")
public class GastoGuardarServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String eventoIdStr = request.getParameter("eventoId");
        String pagadorWhatsapp = request.getParameter("pagadorWhatsapp");
        String montoStr = request.getParameter("monto");
        String descripcion = request.getParameter("descripcion");
        String tipo = request.getParameter("tipo");

        int eventoId;
        double monto;

        try {
            eventoId = Integer.parseInt(eventoIdStr);
        } catch (Exception e) {
            response.sendError(400, "Evento inválido");
            return;
        }

        try {
            monto = Double.parseDouble(montoStr);
        } catch (Exception e) {
            response.sendError(400, "Monto inválido");
            return;
        }

        Evento evento = EventoService.buscarPorId(eventoId);
        if (evento == null) {
            response.sendError(404, "Evento no encontrado");
            return;
        }

        if (pagadorWhatsapp == null || pagadorWhatsapp.trim().isEmpty()) {
            response.sendError(400, "Pagador inválido");
            return;
        }

        Participante pagador = evento.buscarParticipantePorWhatsapp(pagadorWhatsapp.trim());
        if (pagador == null) {
            response.sendError(404, "Pagador no encontrado (no es participante)");
            return;
        }

        if (descripcion == null || descripcion.trim().isEmpty()) {
            response.sendError(400, "Descripción obligatoria");
            return;
        }

        if (tipo == null || tipo.trim().isEmpty()) {
            tipo = Gasto.TIPO_GENERAL;
        }

        Gasto g = new Gasto(
                pagador.getNombre(),
                pagador.getWhatsapp(),
                monto,
                descripcion.trim(),
                tipo
        );

        evento.agregarGasto(g);

        response.sendRedirect(request.getContextPath() + "/eventos/ver?id=" + eventoId);
    }
}



