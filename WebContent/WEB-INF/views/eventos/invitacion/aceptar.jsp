<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bora.model.Evento" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">
  <meta charset="UTF-8">
  <title>Aceptar - BORA</title>
</head>
<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
%>

<h1>Sumarte al evento</h1>

<p>
  Evento: <b><%= evento.getNombre() %></b><br>
  Creado por: <b><%= evento.getCreadorNombre() %></b> (<%= evento.getCreadorWhatsapp() %>)
</p>

<% String error = (String) request.getAttribute("error"); %>
<% if (error != null) { %>
  <p style="color:red;"><%= error %></p>
<% } %>

<form action="<%= request.getContextPath() %>/eventos/aceptar" method="post">
  <input type="hidden" name="eventoId" value="<%= evento.getId() %>">

  <div>
    <label>Tu nombre:</label><br>
    <input type="text" name="nombre" required>
  </div>

  <br>

  <div>
    <label>Tu WhatsApp (para distinguirte):</label><br>
    <input type="text" name="whatsapp" placeholder="5989..." required>
  </div>

  <br>

  <p>Después, dentro del evento, podés elegir si pagás alcohol o solo comida.</p>

  <button type="submit">Entrar al evento</button>
</form>

</body>
</html>
