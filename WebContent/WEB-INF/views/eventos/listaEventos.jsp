<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.bora.model.Evento" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">
  <meta charset="UTF-8">
  <title>Eventos - BORA</title>
</head>
<body>

<h1>Mis eventos</h1>

<p>
  <a href="<%= request.getContextPath() %>/eventos/nuevo">+ Crear evento</a>
</p>

<%
  List<Evento> eventos = (List<Evento>) request.getAttribute("eventos");
  if (eventos == null || eventos.isEmpty()) {
%>
  <p>No hay eventos todavía.</p>
<%
  } else {
%>
  <ul>
  <%
    for (Evento e : eventos) {
  %>
    <li>
      <a href="<%= request.getContextPath() %>/eventos/ver?id=<%= e.getId() %>">
        <%= e.getNombre() %>
      </a>
      (creado por <%= e.getCreadorNombre() %>)
    </li>
  <%
    }
  %>
  </ul>
<%
  }
%>

</body>
</html>
