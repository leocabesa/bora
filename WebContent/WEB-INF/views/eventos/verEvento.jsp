<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.bora.model.Evento" %>
<%@ page import="com.bora.model.Participante" %>
<%@ page import="com.bora.model.Gasto" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/bora.css">

  <meta charset="UTF-8">
  <title>Ver Evento - BORA</title>

  <style>
    body { font-family: Arial, sans-serif; margin: 24px; }
    h1 { margin-bottom: 6px; }
    h2 { margin-top: 26px; }
    hr { margin: 18px 0; }
    .box { border: 1px solid #ddd; padding: 12px 14px; border-radius: 8px; margin: 12px 0; }
    .muted { color: #666; }
    table { border-collapse: collapse; margin-top: 10px; }
    th, td { border: 1px solid #ccc; padding: 6px 10px; }
    th { background: #f6f6f6; }
    .result-ok { font-weight: bold; }
    .result-debe { font-weight: bold; }
    .result-recibe { font-weight: bold; }
    .inline { display: inline-block; margin-right: 14px; }
    input[type="text"] { padding: 6px; }
    select, input, button { padding: 6px; }
  </style>
</head>

<body>

<%
  Evento evento = (Evento) request.getAttribute("evento");
  List<Participante> participantes = (evento != null && evento.getParticipantes() != null) ? evento.getParticipantes() : new ArrayList<>();
  List<Gasto> gastos = (evento != null && evento.getGastos() != null) ? evento.getGastos() : new ArrayList<>();
%>

<h1>Evento: <%= evento.getNombre() %></h1>
<p class="muted">
  Creado por: <b><%= evento.getCreadorNombre() %></b> (<%= evento.getCreadorWhatsapp() %>)
</p>

<hr>

<h2>Participantes</h2>

<div class="box">
  <h3>Pagan TODO (comida + alcohol)</h3>
  <ul>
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
  %>
  </ul>
  <% if (!hayTodo) { %>
    <p class="muted">No hay participantes en “Pago TODO”.</p>
  <% } %>

  <h3>Solo comida (no alcohol)</h3>
  <ul>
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
  %>
  </ul>
  <% if (!haySolo) { %>
    <p class="muted">No hay participantes en “Solo comida”.</p>
  <% } %>
</div>

<div class="box">
  <h3>Cambiar mi participación</h3>
  <form action="<%= request.getContextPath() %>/eventos/participacion" method="post">
    <input type="hidden" name="eventoId" value="<%= evento.getId() %>">

    <div class="inline">
      <label><b>Mi WhatsApp:</b></label><br>
      <input type="text" name="whatsapp" placeholder="5989..." required>
    </div>

    <div class="inline">
      <label><b>Quiero pagar:</b></label><br>
      <select name="pagaAlcohol" required>
        <option value="true">TODO (comida + alcohol)</option>
        <option value="false">Solo comida (no alcohol)</option>
      </select>
    </div>

    <div class="inline" style="vertical-align: bottom;">
      <button type="submit">Guardar</button>
    </div>
  </form>
</div>

<hr>

<h2>Gastos</h2>

<div class="box">
  <% if (gastos.isEmpty()) { %>
    <p class="muted">No hay gastos todavía.</p>
  <% } else { %>
    <ul>
    <% for (Gasto g : gastos) { %>
      <li>
        <b><%= g.getPagadorNombre() %></b>
        - $<%= String.format("%.2f", g.getMonto()) %>
        - <%= g.getTipo() %>
        <% if (g.getDescripcion() != null && !g.getDescripcion().trim().isEmpty()) { %>
          - <%= g.getDescripcion() %>
        <% } %>
      </li>
    <% } %>
    </ul>
  <% } %>

  <p>
    <a href="<%= request.getContextPath() %>/gastos/nuevo?eventoId=<%= evento.getId() %>">➕ Agregar gasto</a>
  </p>
</div>

<hr>

<h2>Resumen / Saldos</h2>

<%
  // Totales y pagos por WhatsApp
  double totalGeneral = 0;
  double totalAlcohol = 0;
  double totalGastado = 0;
  int cantGastos = 0;

  Map<String, Double> pagoPorWpp = new HashMap<>();

  for (Gasto g : gastos) {
    totalGastado += g.getMonto();
    cantGastos++;

    if (Gasto.TIPO_ALCOHOL.equalsIgnoreCase(g.getTipo())) totalAlcohol += g.getMonto();
    else totalGeneral += g.getMonto();

    String w = (g.getPagadorWhatsapp() == null) ? "" : g.getPagadorWhatsapp();
    pagoPorWpp.put(w, pagoPorWpp.getOrDefault(w, 0.0) + g.getMonto());
  }

  int cantParticipantes = participantes.size();
  int cantTomadores = 0;
  for (Participante p : participantes) if (p.isPagaAlcohol()) cantTomadores++;

  double shareGeneral = (cantParticipantes == 0) ? 0 : (totalGeneral / cantParticipantes);
  double shareAlcohol = (cantTomadores == 0) ? 0 : (totalAlcohol / cantTomadores);

  // Armar resumen “WhatsApp friendly”
  StringBuilder resumenWpp = new StringBuilder();
  resumenWpp.append("BORA ✅ ").append(evento.getNombre()).append("\\n");
  resumenWpp.append("Total: $").append(String.format("%.2f", totalGastado)).append("\\n");
  resumenWpp.append("Comida: $").append(String.format("%.2f", shareGeneral)).append(" c/u");
  if (cantTomadores > 0) {
    resumenWpp.append(" | Alcohol: $").append(String.format("%.2f", shareAlcohol)).append(" c/tomador");
  }
  resumenWpp.append("\\n\\n");

  // Para que el orden sea consistente, recorremos participantes y armamos líneas
  for (Participante p : participantes) {
    String w = p.getWhatsapp();
    double pago = pagoPorWpp.getOrDefault(w, 0.0);

    double comida = shareGeneral;
    double alcohol = p.isPagaAlcohol() ? shareAlcohol : 0.0;
    double leToca = comida + alcohol;
    double saldo = pago - leToca;
    double abs = Math.abs(saldo);

    resumenWpp.append(p.getNombre()).append(": pagó $").append(String.format("%.2f", pago))
             .append(" | le corresponde $").append(String.format("%.2f", leToca))
             .append(" (comida $").append(String.format("%.2f", comida))
             .append(", alcohol $").append(String.format("%.2f", alcohol)).append(")")
             .append(" | ");

    if (saldo > 0.009) resumenWpp.append("le tienen que pagar $").append(String.format("%.2f", abs));
    else if (saldo < -0.009) resumenWpp.append("debe pagar $").append(String.format("%.2f", abs));
    else resumenWpp.append("OK");

    resumenWpp.append("\\n");
  }
%>

<div class="box">
  <p><b>Total GENERAL:</b> $<%= String.format("%.2f", totalGeneral) %></p>
  <p><b>Total ALCOHOL:</b> $<%= String.format("%.2f", totalAlcohol) %></p>

  <p>
    👉 La comida se divide entre todos.<br>
    👉 El alcohol solo entre quienes pagan TODO.
  </p>

  <p>
    <b>Comida:</b> $<%= String.format("%.2f", shareGeneral) %> por persona
    <% if (cantTomadores > 0) { %>
      | <b>Alcohol:</b> $<%= String.format("%.2f", shareAlcohol) %> por tomador
    <% } %>
  </p>

  <table>
    <tr>
      <th>Nombre</th>
      <th>Pagó</th>
      <th>Comida</th>
      <th>Alcohol</th>
      <th>Le corresponde</th>
      <th>Resultado</th>
    </tr>

    <%
      for (Participante p : participantes) {
        String w = p.getWhatsapp();
        double pago = pagoPorWpp.getOrDefault(w, 0.0);

        double comida = shareGeneral;
        double alcohol = p.isPagaAlcohol() ? shareAlcohol : 0.0;

        double leToca = comida + alcohol;
        double saldo = pago - leToca;
        double abs = Math.abs(saldo);
    %>
      <tr>
        <td><%= p.getNombre() %></td>
        <td>$<%= String.format("%.2f", pago) %></td>
        <td>$<%= String.format("%.2f", comida) %></td>
        <td>$<%= String.format("%.2f", alcohol) %></td>
        <td><b>$<%= String.format("%.2f", leToca) %></b></td>
        <td>
          <%
            if (saldo > 0.009) {
          %>
              <span class="result-recibe">Le tienen que pagar $<%= String.format("%.2f", abs) %></span>
          <%
            } else if (saldo < -0.009) {
          %>
              <span class="result-debe">Debe pagar $<%= String.format("%.2f", abs) %></span>
          <%
            } else {
          %>
              <span class="result-ok">OK</span>
          <%
            }
          %>
        </td>
      </tr>
    <% } %>
  </table>

  <p style="margin-top:12px;">
    <b>Total gastado:</b> $<%= String.format("%.2f", totalGastado) %> |
    <b>Cantidad de gastos:</b> <%= cantGastos %>
  </p>
</div>

<hr>

<h2>Invitar</h2>

<%
  String linkInvitacion = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort()
      + request.getContextPath() + "/eventos/invitacion?id=" + evento.getId();

  String textoWpp = resumenWpp.toString() + "\\nLink para sumarse: " + linkInvitacion;
%>

<div class="box">
  <p class="muted">Compartí este link:</p>
  <input type="text" value="<%= linkInvitacion %>" readonly style="width: 520px;">

  <p style="margin-top:10px;">
    <a target="_blank"
       href="https://wa.me/?text=<%= java.net.URLEncoder.encode(textoWpp, "UTF-8") %>">
      📲 Enviar resumen + link por WhatsApp
    </a>
  </p>

  <p class="muted" style="margin-top:12px; margin-bottom:6px;">
    O copiá este resumen:
  </p>
  <textarea readonly rows="8" style="width: 100%;"><%= textoWpp.replace("\\n", "\n") %></textarea>
</div>

<hr>

<p><a href="<%= request.getContextPath() %>/eventos">← Volver a eventos</a></p>

</body>
</html>

