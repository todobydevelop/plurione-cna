package sis.mbd;

import java.sql.*;
import java.util.*;
import javax.naming.*;
import sis.obj.*;
import java.io.File;
import java.io.FileInputStream;
import java.io.*;

public class MbdArchivos extends Mbd {

    public MbdArchivos() {
		super();
    }

    public boolean insertaArchivo(int idGrupo, String plan, File archivo, int tipo) throws SQLException,NamingException {
        getConexion();

        boolean exito = false;

        try{
            FileInputStream fis = null;
            try{
                fis = new FileInputStream(archivo);
            }catch (Exception e){
                e.printStackTrace();
            }

            ps = conn.prepareStatement("INSERT INTO archivos values (?,?,?,?,?,1)");
            ps.setInt(1, idGrupo);
            ps.setString(2, plan);
            ps.setBinaryStream(3, fis, (int) archivo.length());
            ps.setString(4, archivo.getName());
            ps.setInt(5, tipo);
            ps.executeUpdate();
            ps.close();

            try{
		fis.close();
            }catch(IOException ex1){

                ex1.printStackTrace();
            }
            exito = true;
        }catch(SQLException e){
            System.out.println("Error en sql: " );
            throw e;
	} finally {
            returnConexion(conn,ps,rst,stmt);
	}
	return exito;
    }

    public byte[] traerImagen(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();

	stmt = conn.createStatement();

	byte[] bytes = null;
	try{
            rst = stmt.executeQuery("SELECT archivo FROM archivos WHERE" +
                                    " idGrupo = " + idGrupo +
                                    " AND plan = '" + plan + "' AND estadoDeRegistro = 1");
                                    while (rst.next()) {
                                        bytes = rst.getBytes(1);
                                    }
        }catch(SQLException e){
            System.out.println("Error Consulta : " + consultaSQL);
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return bytes;
    }

    public String insertaArchivoTemporal(String nombreArchivo,String archivo) throws NamingException, SQLException {
        getConexion();
        try {
            ps = conn.prepareStatement("INSERT INTO ArchivosTemporales VALUES (?,?)");
            ps.setString(1, nombreArchivo);
            ps.setString (2, archivo);
            ps.executeUpdate();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return nombreArchivo;
    }
    

}
