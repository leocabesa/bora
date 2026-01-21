<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bora.model.Evento" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">
  <meta charset="UTF-8">
  <title>Rechazado - BORA</title>
</head>
<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
%>

<h1>Ok 👍</h1>
<p>Rechazaste la invitación a: <b><%= evento.getNombre() %></b></p>

<p>Si fue un error, volvés a abrir el link de invitación y aceptás.</p>

</body>
</html>
