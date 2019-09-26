package sis.mbd;

import javax.naming.*;
import java.sql.*;
import java.util.*;
import sis.obj.*;

public class MbdRelacionCorporativos extends Mbd {
	public MbdRelacionCorporativos() throws NamingException {}

	public Vector traerGruposSeleccionables(String idCorporativo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector grupos = new Vector();
		try {

			Hashtable enOtroCorporativo = new Hashtable();
			rst = stmt.executeQuery("SELECT idCorporativo, idGrupo FROM relacionCorporativosGrupos WHERE estadoDeRegistro = 1 AND idCorporativo <> " + idCorporativo);
			while (rst.next()) {
				enOtroCorporativo.put(rst.getString(2), "otro");
			}

			rst = stmt.executeQuery("SELECT DISTINCT g.idGrupo,g.nombre,g.login,g.password,g.estatus,g.aniovigente,p.plan" +
                                " FROM grupos g,permisosGrupos p" +
                                " WHERE g.estadoDeRegistro = 1" +
                                " AND p.estadoDeRegistro = 1" +
                                " AND g.idGrupo = p.idGrupo" +
                                " ORDER BY anioVigente DESC");
			while (rst.next()) {
				ObjGrupoConPlan objGrupoConPlan = new ObjGrupoConPlan();
				objGrupoConPlan.setIdGrupo(rst.getInt(1));
				objGrupoConPlan.setNombre(rst.getString(2));
				objGrupoConPlan.setLogin(rst.getString(3));
				objGrupoConPlan.setPassword(rst.getString(4));
				objGrupoConPlan.setEstatus(rst.getInt(5));
                                objGrupoConPlan.setAnioVigencia(rst.getInt(6));
                                objGrupoConPlan.setPlan(rst.getInt(7));
				if (enOtroCorporativo.get("" + objGrupoConPlan.getIdGrupo()) == null) {
					grupos.addElement(objGrupoConPlan);
				}
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta: " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return grupos;
	}

	public Hashtable traerIdentificadoresGrupoEnEsteCorporativo(String idCorporativo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable enOtroCorporativo = new Hashtable();
		try {
			rst = stmt.executeQuery("SELECT idGrupo FROM relacionCorporativosGrupos WHERE estadoDeRegistro = 1 AND idCorporativo = " + idCorporativo);
			while (rst.next()) {
				enOtroCorporativo.put(rst.getString(1), "otro");
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return enOtroCorporativo;
	}

	public boolean insertaRelaciones(String idCorporativo, Vector relaciones) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {
			stmt.executeUpdate("UPDATE relacionCorporativosGrupos SET estadoDeRegistro = 2 WHERE idCorporativo = " + idCorporativo);
			for (int i = 0; i < relaciones.size(); i++) {
				ObjRelacionCorporativoGrupo objRelacionCorporativoGrupo = (ObjRelacionCorporativoGrupo) relaciones.elementAt(i);
				try{
                                stmt.executeUpdate("INSERT INTO relacionCorporativosGrupos VALUES(" +
					+objRelacionCorporativoGrupo.getIdCorporativo() + "," +
					+objRelacionCorporativoGrupo.getIdGrupo() + ",1)");
                                }catch(Exception e){
                                    stmt.executeUpdate("UPDATE relacionCorporativosGrupos SET estadoDeRegistro = 1 WHERE idCorporativo = " +
					+objRelacionCorporativoGrupo.getIdCorporativo() + " AND idGrupo = " +
					+objRelacionCorporativoGrupo.getIdGrupo());
                                }

			}
		} catch (Exception e) {
			e.printStackTrace();

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

    public Hashtable obtenerEmpresasPorPlan(int idCorporativo) throws NamingException, SQLException{
        Hashtable resultado = new Hashtable();

        Vector empFondos = new Vector();
        Vector empCajas = new Vector();
        Vector empPensiones = new Vector();
        Vector empEducacional = new Vector();

        String plan = "";

        getConexion();
	stmt = conn.createStatement();

	try{
            rst = stmt.executeQuery("SELECT DISTINCT(RCG.idgrupo),g.nombre, PG.plan FROM RELACIONCORPORATIVOSGRUPOS RCG,PERMISOSGRUPOS PG,GRUPOS g WHERE RCG.IdCorporativo = " + idCorporativo + " AND RCG.estadoDeRegistro = 1 " +
                                " AND RCG.idgrupo = PG.idgrupo AND PG.estadoderegistro = 1 AND " +
                                " g.idgrupo = PG.idgrupo AND g.estadoderegistro = 1");
            while(rst.next()){
                plan = rst.getString("plan");
                ObjGrupo objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt("idGrupo"));
                objGrupo.setNombre(rst.getString("nombre"));

                if(plan.equals("1")){
                    empFondos.add(objGrupo);
                }else if(plan.equals("2")){
                    empPensiones.add(objGrupo);
                }else if(plan.equals("3")){
                    empCajas.add(objGrupo);
                }else if(plan.equals("4")){
                    empEducacional.add(objGrupo);
                }
            }

            resultado.put("vecFondos",empFondos);
            resultado.put("vecCajas",empCajas);
            resultado.put("vecPensiones",empPensiones);
            resultado.put("vecEducacional",empEducacional);

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
	    return resultado;
    }
}
