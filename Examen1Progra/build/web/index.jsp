<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Myapp.Modelo.com.Videojuego"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8"> 
<title>Catálogo de Videojuegos</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
<h2 class="text-center mb-4 fw-bold text-primary">🎮 Catálogo de Videojuegos 🎮</h2>
<div class="text-end mb-4">
    <a href="nuevo.jsp" class="btn btn-success shadow-sm">➕ Nuevo Videojuego</a>
</div>
<div class="row">
<%
List<Videojuego> lista = (List<Videojuego>) request.getAttribute("listaVideojuegos");
if (lista == null) {
%>
<div class="col-12 alert alert-danger text-center shadow-sm">
<strong>¡Atención!</strong> Para visualizar los registros correctamente, debes ingresar mediante el Servlet: 
<br><a href="VideojuegoServlet?accion=listar" class="btn btn-outline-danger btn-sm mt-2">Cargar mediante Controlador</a>
</div>
<%
} else if (lista.isEmpty()) {
%>
    <div class="col-12 alert alert-warning text-center shadow-sm">
No hay videojuegos registrados en la base de datos actualmente.
    </div>
<%
} else {
for (Videojuego v : lista) {
%>
<div class="col-md-4 mb-4">
<div class="card h-100 shadow border-0">
<img src="<%= v.getImagen() %>" class="card-img-top" style="height:220px; object-fit:cover;" alt="<%= v.getNombre() %>">
<div class="card-body d-flex flex-column">
<h5 class="card-title fw-bold"><%= v.getNombre() %></h5>
<p class="card-text text-muted mb-4">
<strong>Género:</strong> <%= v.getGenero() %><br>
  <strong>Plataforma:</strong> <%= v.getPlataforma() %><br>
<strong>Precio:</strong> ₡<%= String.format("%,.2f", v.getPrecio()) %>
</p>
<div class="mt-auto d-flex justify-content-between">
<a href="VideojuegoServlet?accion=editar&id=<%= v.getId() %>" class="btn btn-warning btn-sm px-3 fw-bold">✏️ Editar</a>
<a href="VideojuegoServlet?accion=eliminar&id=<%= v.getId() %>" class="btn btn-danger btn-sm px-3 fw-bold" onclick="return confirm('¿Seguro que desea eliminar <%= v.getNombre() %>?');">🗑️ Eliminar</a>
</div>
</div>
</div>
</div>
<%
}
}
%>
</div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>