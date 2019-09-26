package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import javax.naming.NamingException;

public class MbdResumenComercialEmpresas extends Mbd {
    public MbdResumenComercialEmpresas() {
    }

    public Vector obtieneInformacionGruposConMovimientos(int plan) throws SQLException, NamingException, SQLException {
		getConexion();

		 stmt = conn.createStatement();

                Vector resultados = new Vector();
                Vector grupos = new Vector();
                try {
                    rst = stmt.executeQuery("SELECT idGrupo, nombre, estatus FROM grupos WHERE estadoDeRegistro = 1 ORDER BY idGrupo");
                        while (rst.next()) {
                                ObjGrupo objGrupo = new ObjGrupo();
                                objGrupo.setIdGrupo(rst.getInt(1));
                                objGrupo.setNombre(rst.getString(2));
                                objGrupo.setEstatus(rst.getInt(3));
                                grupos.addElement(objGrupo);
                        }

                } catch (SQLException e) {
                        System.out.println("Error en sql: " );
                        throw e;
                } catch (Exception e2) {
                        e2.printStackTrace();
                }

                finally {
                        returnConexion(conn,ps,rst,stmt);
                }
                return resultados;
        }

        public Vector obtieneInformacionGruposSinMovimientos(int plan) throws SQLException, NamingException, SQLException {
			getConexion();

			 stmt = conn.createStatement();

               Vector resultados = new Vector();
               Vector grupos = new Vector();
               try {
                   rst = stmt.executeQuery("SELECT idGrupo, nombre, estatus FROM grupos WHERE estadoDeRegistro = 1 ORDER BY idGrupo");
                       while (rst.next()) {
                               ObjGrupo objGrupo = new ObjGrupo();
                               objGrupo.setIdGrupo(rst.getInt(1));
                               objGrupo.setNombre(rst.getString(2));
                               objGrupo.setEstatus(rst.getInt(3));
                               grupos.addElement(objGrupo);
                       }

               } catch (SQLException e) {
                       System.out.println("Error en sql: " );
                       throw e;
               } catch (Exception e2) {
                       e2.printStackTrace();
               }

               finally {
                       returnConexion(conn,ps,rst,stmt);
               }
               return resultados;
       }
}
