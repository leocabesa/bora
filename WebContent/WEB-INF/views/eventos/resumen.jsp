<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="com.bora.model.Evento" %>
<%@ page import="com.bora.model.Gasto" %>
<%@ page import="com.bora.model.Participante" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">
  <meta charset="UTF-8">
  <title>Resumen - BORA</title>
</head>
<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
  List<Participante> participantes = evento.getParticipantes();
  List<Gasto> gastos = evento.getGastos();

  double totalGeneral = 0;
  double totalAlcohol = 0;

  Map<String, Double> pagoPorWpp = new HashMap<>();

  for (Gasto g : gastos) {
    if (Gasto.TIPO_ALCOHOL.equalsIgnoreCase(g.getTipo())) totalAlcohol += g.getMonto();
    else totalGeneral += g.getMonto();

    String w = g.getPagadorWhatsapp();
    if (w == null) w = "";
    pagoPorWpp.put(w, pagoPorWpp.getOrDefault(w, 0.0) + g.getMonto());
  }

  int cantParticipantes = participantes.size();
  int cantTomadores = 0;
  for (Participante p : participantes) if (p.isPagaAlcohol()) cantTomadores++;

  double shareGeneral = (cantParticipantes == 0) ? 0 : (totalGeneral / cantParticipantes);
  double shareAlcohol = (cantTomadores == 0) ? 0 : (totalAlcohol / cantTomadores);
%>

<h1>Resumen / Saldos</h1>
<p>Evento: <b><%= evento.getNombre() %></b></p>

<hr>

<p>Total General: <b><%= totalGeneral %></b></p>
<p>Total Alcohol: <b><%= totalAlcohol %></b></p>
<p>Participantes: <b><%= cantParticipantes %></b> (Tomadores: <b><%= cantTomadores %></b>)</p>

<table border="1" cellpadding="6">
  <tr>
    <th>Nombre</th>
    <th>Pagó</th>
    <th>Le toca</th>
    <th>Saldo</th>
  </tr>

  <%
    for (Participante p : participantes) {
      String w = p.getWhatsapp();
      double pago = pagoPorWpp.getOrDefault(w, 0.0);

      double leToca = shareGeneral + (p.isPagaAlcohol() ? shareAlcohol : 0.0);
      double saldo = pago - leToca;

      String estadoSaldo = (saldo > 0) ? " (Le deben)" : (saldo < 0) ? " (Debe)" : "";
  %>
    <tr>
      <td><%= p.getNombre() %></td>
      <td><%= pago %></td>
      <td><%= leToca %></td>
      <td><%= saldo %><%= estadoSaldo %></td>
    </tr>
  <% } %>
</table>

<hr>

<%
  String linkInv = request.getContextPath() + "/eventos/invitacion?id=" + evento.getId();
  String fullLink = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + linkInv;

  String msg = "BORA ✅ Te invito a: " + evento.getNombre() + "\n" +
               "Creador: " + evento.getCreadorNombre() + " (" + evento.getCreadorWhatsapp() + ")\n" +
               "Entrá para aceptar/rechazar:\n" + fullLink;

  String msgUrl = URLEncoder.encode(msg, "UTF-8");
%>

<p>
  <a href="https://wa.me/?text=<%= msgUrl %>" target="_blank">Compartir invitación por WhatsApp</a>
</p>

<p>
  <a href="<%= request.getContextPath() %>/eventos/ver?id=<%= evento.getId() %>">← Volver al evento</a>
</p>

</body>
</html>
