<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Myapp.Modelo.com.Videojuego"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Videojuego</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            
            <%
                
                Videojuego juego = (Videojuego) request.getAttribute("juego");
                if (juego != null) {
            %>
            
            <div class="card shadow border-0">
                <div class="card-header bg-warning text-dark fw-bold text-center py-3">
                    <h3>✏️ Modificar Videojuego</h3>
                </div>
                <div class="card-body p-4">
                    
                    <form action="VideojuegoServlet?accion=actualizar" method="POST">
                        
                        <input type="hidden" name="txtId" value="<%= juego.getId() %>">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Nombre del Videojuego *</label>
                            <input type="text" name="txtNombre" class="form-control" value="<%= juego.getNombre() %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Género</label>
                            <input type="text" name="txtGenero" class="form-control" value="<%= juego.getGenero() %>">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Plataforma</label>
                            <input type="text" name="txtPlataforma" class="form-control" value="<%= juego.getPlataforma() %>">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Precio (₡) *</label>
                            <input type="number" step="0.01" name="txtPrecio" class="form-control" value="<%= juego.getPrecio() %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">URL de la Imagen</label>
                            <input type="url" name="txtImagen" class="form-control" value="<%= juego.getImagen() %>">
                            <div class="form-text">Puedes cambiar el enlace por cualquier otra imagen de internet.</div>
                        </div>
                        
                        <div class="d-flex justify-content-between mt-4">
                            <a href="VideojuegoServlet?accion=listar" class="btn btn-secondary px-4">Volver al Catálogo</a>
                            <button type="submit" class="btn btn-warning px-4 fw-bold">Actualizar Cambios</button>
                        </div>
                        
                    </form>
                </div>
            </div>
            
            <% 
                } else { 
            %>
                <div class="alert alert-danger text-center shadow">
                    <h5>Error: No se cargaron los datos del videojuego a editar.</h5>
                    <a href="VideojuegoServlet?accion=listar" class="btn btn-outline-danger btn-sm mt-2">Regresar al catálogo</a>
                </div>
            <% 
                } 
            %>
            
        </div>
    </div>
</div>

</body>
</html>