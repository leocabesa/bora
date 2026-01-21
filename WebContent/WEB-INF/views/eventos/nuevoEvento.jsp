<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">

  <meta charset="UTF-8">
  <title>Nuevo Evento - BORA</title>
</head>
<body>

  <h1>Crear Evento</h1>

  <% String error = (String) request.getAttribute("error"); %>
  <% if (error != null) { %>
    <p style="color:red;"><%= error %></p>
  <% } %>

  <form action="<%= request.getContextPath() %>/eventos/guardar" method="post">
    <div>
      <label>Nombre del evento:</label><br>
      <input type="text" name="nombre" placeholder="Asado 18/01" required>
    </div>

    <br>

    <div>
      <label>Tu nombre (quien invita):</label><br>
      <input type="text" name="creadorNombre" placeholder="Leo" required>
    </div>

    <br>

    <div>
      <label>Tu WhatsApp:</label><br>
      <input type="text" name="creadorWhatsapp" placeholder="5989..." required>
    </div>

    <br>

    <button type="submit">Crear</button>
  </form>

</body>
</html>
