package Myapp.DAO.com;

import Myapp.Modelo.com.Conexion;
import Myapp.Modelo.com.Videojuego;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class VideojuegoDAO {

    Connection conexion;
    PreparedStatement ps;
    ResultSet rs;

    public List<Videojuego> listar() {
List<Videojuego> lista = new ArrayList<>();
String sql = "SELECT * FROM juego";
Connection conLocal = null;
PreparedStatement psLocal = null;
ResultSet rsLocal = null;
try{
   conLocal = Conexion.getConnection();  
    psLocal = conLocal.prepareStatement(sql);
    rsLocal = psLocal.executeQuery();
while (rsLocal.next()) {
    Videojuego v = new Videojuego();
    v.setId(rsLocal.getInt("id"));
    v.setNombre(rsLocal.getString("nombre"));
    v.setGenero(rsLocal.getString("genero"));
    v.setPlataforma(rsLocal.getString("plataforma"));
    v.setPrecio(rsLocal.getDouble("precio"));
    v.setImagen(rsLocal.getString("imagen"));
    lista.add(v);
}
}   catch (Exception e) {
    e.printStackTrace();
}   finally {
try {
if (rsLocal != null) rsLocal.close();
if (psLocal != null) psLocal.close();
if (conLocal != null) conLocal.close();
} catch (Exception e) {}
}
return lista;
   
     
    
    
   
    }
    public boolean insertar(Videojuego v) {
String sql = "INSERT INTO juego(nombre, genero, plataforma, precio, imagen) VALUES (?, ?, ?, ?, ?)";
try {
conexion = Conexion.getConnection();
ps = conexion.prepareStatement(sql);
ps.setString(1, v.getNombre());
ps.setString(2, v.getGenero());
ps.setString(3, v.getPlataforma());
ps.setDouble(4, v.getPrecio());
ps.setString(5, v.getImagen());
int filasAfectadas = ps.executeUpdate();
return filasAfectadas > 0;
} catch (Exception e) {
e.printStackTrace();
} finally {
try {
if (ps != null) ps.close();
if (conexion != null) conexion.close();
} catch (Exception ex) {}
}
return false;
}
public Videojuego buscarPorId(int id) {
    Videojuego v = new Videojuego();
    
    String sql = "SELECT * FROM juego WHERE id = ?";
    
    try{
       conexion = Conexion.getConnection();
       ps = conexion.prepareStatement(sql);
       ps.setInt(1, id);
       rs = ps.executeQuery();
       
       if (rs.next())
       {
         v.setId(rs.getInt("id"));
            v.setNombre(rs.getString("nombre"));
            v.setGenero(rs.getString("genero"));
            v.setPlataforma(rs.getString("plataforma"));
            v.setPrecio(rs.getDouble("precio"));
            v.setImagen(rs.getString("imagen"));

       
       }
       
       
       
        
        
    } catch (Exception e){
        e.printStackTrace();
    }
    
    return v;
}

public boolean actualizar(Videojuego v){
    String sql = "UPDATE juego SET nombre = ?, genero = ?, plataforma = ?, precio = ?, imagen = ? WHERE id = ?";
try {

        conexion = Conexion.getConnection();
        ps = conexion.prepareStatement(sql);

        ps.setString(1, v.getNombre());
        ps.setString(2, v.getGenero());
        ps.setString(3, v.getPlataforma());
        ps.setDouble(4, v.getPrecio());
        ps.setString(5, v.getImagen());
        ps.setInt(6, v.getId());

      int filasAfectadas = ps.executeUpdate();

        return false;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
    
    
    
    
    
}
public boolean eliminar(int id) {

    String sql = "DELETE FROM juego WHERE id = ?";

    try {

        conexion = Conexion.getConnection();
        ps = conexion.prepareStatement(sql);

        ps.setInt(1, id);

        int filasAfectadas = ps.executeUpdate();
            return filasAfectadas > 0;

        

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}




}
