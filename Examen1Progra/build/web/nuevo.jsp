<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Nuevo Videojuego</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light mt-5">
<div class="container">
<div class="row justify-content-center">
<div class="col-md-6 card shadow p-4"> 
<h3 class="text-center mb-4 text-success fw-bold">➕ Agregar Videojuego</h3>
<form action="VideojuegoServlet?accion=guardar" method="POST">
<div class="mb-3">
<label class="form-label fw-bold">Nombre del juego:</label>
<input type="text" name="txtNombre" class="form-control" required>
</div>
<div class="mb-3">
<label class="form-label fw-bold">Precio (₡):</label>
<input type="number" step="0.01" name="txtPrecio" class="form-control" required>
</div>
<div class="mb-3">
<label class="form-label fw-bold">URL de la Imagen:</label>
<input type="url" name="txtImagen" class="form-control" placeholder="https://...">
</div>
<div class="d-flex justify-content-between mt-4">
<a href="VideojuegoServlet?accion=listar" class="btn btn-secondary">Volver</a>
<button type="submit" class="btn btn-success">Guardar Videojuego</button>
</div>
</form>
</div>
</div>
</div>
</body>
</html>