<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Bora - Hola</title>
</head>
<body>
  <h1>Hola <%= request.getAttribute("nombre") %> 👋</h1>
  <p>Esto lo está mostrando un JSP (vista).</p>
  <p>Fecha y hora: ${fecha}</p>
</body>
</html>
