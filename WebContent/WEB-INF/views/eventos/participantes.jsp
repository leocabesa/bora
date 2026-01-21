<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.bora.model.Evento" %>
<%@ page import="com.bora.model.Participante" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">
  <meta charset="UTF-8">
  <title>Participantes - BORA</title>
</head>
<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
  List<Participante> participantes = evento.getParticipantes();
%>

<h1>Participantes</h1>
<p>Evento: <b><%= evento.getNombre() %></b></p>

<hr>

<h3>Pagan TODO (comida + alcohol)</h3>
<%
  boolean hayTodo = false;
  for (Participante p : participantes) {
    if (p.isPagaAlcohol()) {
      hayTodo = true;
%>
      <li><%= p.getNombre() %> (<%= p.getWhatsapp() %>)</li>
<%
    }
  }
  if (!hayTodo) {
%>
  <p>No hay participantes en “Pago TODO”.</p>
<% } %>

<h3>Solo comida (no alcohol)</h3>
<%
  boolean haySolo = false;
  for (Participante p : participantes) {
    if (!p.isPagaAlcohol()) {
      haySolo = true;
%>
      <li><%= p.getNombre() %> (<%= p.getWhatsapp() %>)</li>
<%
    }
  }
  if (!haySolo) {
%>
  <p>No hay participantes en “Solo comida”.</p>
<% } %>

<hr>

<h3>Cambiar mi participación</h3>
<form action="<%= request.getContextPath() %>/eventos/participacion" method="post">
  <input type="hidden" name="eventoId" value="<%= evento.getId() %>">

  <label>Mi WhatsApp:</label><br>
  <input type="text" name="whatsapp" placeholder="5989..." required>

  <br><br>

  <label>Quiero pagar:</label><br>
  <select name="pagaAlcohol" required>
    <option value="false">Solo comida (no alcohol)</option>
    <option value="true">TODO (comida + alcohol)</option>
  </select>

  <br><br>
  <button type="submit">Guardar</button>
</form>

<hr>

<p>
  <a href="<%= request.getContextPath() %>/eventos/ver?id=<%= evento.getId() %>">← Volver al evento</a>
</p>

</body>
</html>
