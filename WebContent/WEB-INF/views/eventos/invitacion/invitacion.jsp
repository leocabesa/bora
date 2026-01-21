<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bora.model.Evento" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">
  <meta charset="UTF-8">
  <title>Invitación - BORA</title>
</head>
<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
%>

<h1>Te invitaron a:</h1>
<h2><%= evento.getNombre() %></h2>

<p>
  Creado por:
  <b><%= evento.getCreadorNombre() %></b>
  (<%= evento.getCreadorWhatsapp() %>)
</p>

<p>¿Querés sumarte como participante?</p>

<p>
  <a href="<%= request.getContextPath() %>/eventos/aceptar?id=<%= evento.getId() %>">✅ Aceptar</a>
</p>

<p>
  <a href="<%= request.getContextPath() %>/eventos/rechazar?id=<%= evento.getId() %>">❌ No voy</a>
</p>

<p style="margin-top:30px;">
  Si rechazaste por error, podés volver a abrir el link y aceptar.
</p>

</body>
</html>
