<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bora.model.Evento" %>
<%@ page import="com.bora.model.Participante" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">

  <meta charset="UTF-8">
  <title>Nuevo Gasto - BORA</title>
</head>
<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
%>

<h1>Nuevo Gasto</h1>

<p>Evento: <b><%= evento.getNombre() %></b></p>

<form action="<%= request.getContextPath() %>/gastos/guardar" method="post">
  <input type="hidden" name="eventoId" value="<%= evento.getId() %>">

  <div>
    <label>Quién pagó:</label><br>
    <select name="pagadorWhatsapp" required>
      <option value="">-- Seleccioná --</option>
      <% for (Participante p : evento.getParticipantes()) { %>
        <option value="<%= p.getWhatsapp() %>"><%= p.getNombre() %> (<%= p.getWhatsapp() %>)</option>
      <% } %>
    </select>
  </div>

  <br>

  <div>
    <label>Monto:</label><br>
    <input type="number" name="monto" step="0.01" required>
  </div>

  <br>

  <div>
    <label>Descripción:</label><br>
    <input type="text" name="descripcion" required>
  </div>

  <br>

  <div>
    <label>Tipo:</label><br>
    <select name="tipo" required>
      <option value="GENERAL">GENERAL (comida / leña / etc)</option>
      <option value="ALCOHOL">ALCOHOL</option>
    </select>
  </div>

  <br>

  <button type="submit">Guardar gasto</button>
</form>

<p style="margin-top:20px;">
  <a href="<%= request.getContextPath() %>/eventos/ver?id=<%= evento.getId() %>">← Volver al evento</a>
</p>

</body>
</html>

