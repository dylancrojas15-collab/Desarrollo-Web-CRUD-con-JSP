package Myapp.Controlador.com;

import Myapp.DAO.com.VideojuegoDAO;
import Myapp.Modelo.com.Videojuego;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet("/VideojuegoServlet")
public class VideojuegoServlet extends HttpServlet {

    VideojuegoDAO dao = new VideojuegoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "listar"; 
        }

        switch (accion) {
            case "listar":
                List<Videojuego> lista = dao.listar();
                request.setAttribute("listaVideojuegos", lista);
                request.getRequestDispatcher("index.jsp").forward(request, response);
                break;

            case "editar":
               
                int idEditar = Integer.parseInt(request.getParameter("id"));
                
                Videojuego juegoEditar = dao.buscarPorId(idEditar);
                
                request.setAttribute("juego", juegoEditar);
                request.getRequestDispatcher("editar.jsp").forward(request, response);
                break;

            case "eliminar":
                
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                
                boolean eliminado = dao.eliminar(idEliminar);
                
                
                if (eliminado) {
                    request.setAttribute("mensaje", "Videojuego eliminado");
                } else {
                    request.setAttribute("error", "No se pudo eliminar el videojuego");
                }
                
                
                response.sendRedirect("VideojuegoServlet?accion=listar");
                break;
                
            default:
                response.sendRedirect("VideojuegoServlet?accion=listar");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        String nombre = request.getParameter("txtNombre");
        String genero = request.getParameter("txtGenero");
        String plataforma = request.getParameter("txtPlataforma");
        String txtPrecio = request.getParameter("txtPrecio");
        String imagen = request.getParameter("txtImagen");
        
        if (genero == null) { genero = ""; }
        if (plataforma == null) { plataforma = ""; }
        if (imagen == null || imagen.trim().isEmpty()) {
            imagen = "https://images.unsplash.com/photo-1538481199705-c710c4e965fc"; 
        }

        if (nombre == null || nombre.trim().isEmpty() || txtPrecio == null || txtPrecio.trim().isEmpty()) {
            response.sendRedirect("VideojuegoServlet?accion=listar");
            return;
        }
        
        try {
            double precio = Double.parseDouble(txtPrecio);
            if ("guardar".equals(accion)) {
                Videojuego nuevoJuego = new Videojuego(0, nombre, genero, plataforma, imagen, precio);
                boolean insertado = dao.insertar(nuevoJuego);
                
                if (insertado) {
                    request.getSession().setAttribute("mensaje", " Videojuego agregado");
                } else {
                    request.getSession().setAttribute("error", "No se pudo guardar.");
                }
                response.sendRedirect("VideojuegoServlet?accion=listar");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("VideojuegoServlet?accion=listar");
        }
    }}