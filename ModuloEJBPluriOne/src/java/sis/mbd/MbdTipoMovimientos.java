package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;

public class MbdTipoMovimientos  extends Mbd {

	public MbdTipoMovimientos() throws SQLException {
		super();
	}

	public Hashtable obtenTiposMovimiento(String plan) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable v = new Hashtable();
		try {
			rst = stmt.executeQuery("SELECT * from tipoMovimiento where idPlan=" + plan + " and estadoDeRegistro = 1");
			while (rst.next()) {
				ObjTipoMovimiento otm = new ObjTipoMovimiento();
				otm.setIdTipoMovimiento(rst.getInt(1));
				otm.setTipoMovimiento(rst.getString(2));
				otm.setTipoFondo(rst.getInt(3));
				otm.setPlan(rst.getInt(4));
				v.put("" + otm.getIdTipoMovimiento(), otm);
			}
		} catch (SQLException ex) {
			ex.printStackTrace();
			returnConexion(conn,ps,rst,stmt);
			throw new SQLException("\nMet BD: ");
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}

		return v;
	}

	public Hashtable obtenTiposMovimiento(String plan,int idGrupo) throws SQLException,
		NamingException, RemoteException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable v = new Hashtable();
		try {
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
			String tipoArchivoAportacion = (String)parametros.get("59");

            Hashtable parametrosEtiquetas = null;

            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);

            /*
            if(((String)parametros.get("145")).equals("No")){
                rst = stmt.executeQuery("SELECT * FROM tipoMovimiento WHERE idPlan=" + plan + " AND estadoDeRegistro = 1 AND segmentacion <> 1 ORDER by clasificacion");
            }else{
                rst = stmt.executeQuery("SELECT * FROM tipoMovimiento WHERE idPlan=" + plan + " AND estadoDeRegistro = 1 AND segmentacion <> 2 ORDER by clasificacion");
            }
            */
            if(((String)parametros.get("145")).equals("No")){
                rst = stmt.executeQuery("SELECT * FROM tipoMovimiento WHERE idPlan=" + plan + " AND estadoDeRegistro = 1 AND segmentacion <> 1");
            }else{
                rst = stmt.executeQuery("SELECT * FROM tipoMovimiento WHERE idPlan=" + plan + " AND estadoDeRegistro = 1 AND segmentacion <> 2");
            }
			
			while (rst.next()) {
				ObjTipoMovimiento otm = new ObjTipoMovimiento();
				otm.setIdTipoMovimiento(rst.getInt(1));
				otm.setTipoMovimiento(rst.getString(2));

				if(tipoArchivoAportacion.equals("3")){
					otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" de la Empresa"," "+(String)parametrosEtiquetas.get("1001")));
					otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" del Empleado"," "+(String)parametrosEtiquetas.get("1002")));
					otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003")));
                    otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026")));
				}

				if(tipoArchivoAportacion.equals("4")){
					if(otm.getIdTipoMovimiento() == 1001){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" de la Empresa"," Quincenal"));
					}else if(otm.getIdTipoMovimiento() == 1002){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" del Empleado"," Sindicato"));
					}else if(otm.getIdTipoMovimiento() == 1003){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Voluntaria","Gobierno"));
					}else if(otm.getIdTipoMovimiento() == 1026){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Aportacion Extraordinaria","CAPITALIZABLE EJERCICIOS ANTERIORES"));
					}else if(otm.getIdTipoMovimiento() == 1022){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Intereses Recibidos por Prestamos","CAPITALIZABLES GOBIERNO FEDERAL: Inicial"));
					}else if(otm.getIdTipoMovimiento() == 1020){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Pago Excedido","CAPITALIZABLES EJERCICIO ACTUAL"));
					}else if(otm.getIdTipoMovimiento() == 1028){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Interes Recibido por Diferencia en Liquidacion","CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso"));
					}else if(otm.getIdTipoMovimiento() == 1021){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Intereses Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Total"));
					}
					otm.setTipoMovimiento(otm.getTipoMovimiento().replaceAll("Total recibido","CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)"));

				}

				otm.setTipoFondo(rst.getInt(3));
				otm.setPlan(rst.getInt(4));
                otm.setClasificacion(rst.getInt("CLASIFICACION"));
                otm.setSegmentacion(rst.getInt("SEGMENTACION"));
				v.put("" + otm.getIdTipoMovimiento(), otm);
			}
		} catch (SQLException ex) {
			ex.printStackTrace();
			returnConexion(conn,ps,rst,stmt);
			throw new SQLException("\nMet BD: ");
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}

		return v;
	}

	public Vector obtenTiposMovimientos(String plan) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector v = new Vector();
		int tipo = 0;
		try {
			rst = stmt.executeQuery("SELECT * from tipoMovimiento where idPlan=" +
							  plan + " and estadoDeRegistro = 1 ORDER BY tipoMovimiento");
			while (rst.next()) {
				tipo = rst.getInt(1);
				v.addElement("" + tipo);
			}
		} catch (SQLException ex) {
			ex.printStackTrace();
			returnConexion(conn,ps,rst,stmt);
			throw new SQLException("\nMet BD: ");
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}

		return v;
	}

	public void insertaTipoMovimiento() throws SQLException,
		NamingException {
		getConexion();
		stmt = conn.createStatement();

		try {
			stmt.executeUpdate("INSERT INTO TIPOMOVIMIENTO VALUES (1028,'Interes Recibido por Diferencia en Liquidacion',1,1,1)");
			stmt.executeUpdate("INSERT INTO TIPOMOVIMIENTO VALUES (20,'Interes Recibido por Diferencia en Liquidacion',1,2,1)");

		} catch (SQLException ex) {
			ex.printStackTrace();
			returnConexion(conn,ps,rst,stmt);
			throw new SQLException("\nMet BD: ");
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}


	}

	public Vector obtenTiposMovimientoPorClasificacion(String plan,int idGrupo) throws SQLException,
		NamingException, RemoteException {
		getConexion();

		 stmt = conn.createStatement();

		Vector v = new Vector();
		try {
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
			String tipoArchivoAportacion = (String)parametros.get("59");

            Hashtable parametrosEtiquetas = null;

            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);

            if(((String)parametros.get("145")).equals("No")){
                rst = stmt.executeQuery("SELECT * FROM tipoMovimiento WHERE idPlan=" + plan + " AND estadoDeRegistro = 1 AND segmentacion <> 1 ORDER by clasificacion");
            }else{
                rst = stmt.executeQuery("SELECT * FROM tipoMovimiento WHERE idPlan=" + plan + " AND estadoDeRegistro = 1 AND segmentacion <> 2 ORDER by clasificacion");
            }

			
			while (rst.next()) {
				ObjTipoMovimiento otm = new ObjTipoMovimiento();
				otm.setIdTipoMovimiento(rst.getInt(1));
				otm.setTipoMovimiento(rst.getString(2));

				if(tipoArchivoAportacion.equals("3")){
					otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" de la Empresa"," "+(String)parametrosEtiquetas.get("1001")));
					otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" del Empleado"," "+(String)parametrosEtiquetas.get("1002")));
					otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003")));
                    otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026")));
				}

				if(tipoArchivoAportacion.equals("4")){
					if(otm.getIdTipoMovimiento() == 1001){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" de la Empresa"," Quincenal"));
					}else if(otm.getIdTipoMovimiento() == 1002){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll(" del Empleado"," Sindicato"));
					}else if(otm.getIdTipoMovimiento() == 1003){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Voluntaria","Gobierno"));
					}else if(otm.getIdTipoMovimiento() == 1026){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Aportacion Extraordinaria","CAPITALIZABLE EJERCICIOS ANTERIORES"));
					}else if(otm.getIdTipoMovimiento() == 1022){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Intereses Recibidos por Prestamos","CAPITALIZABLES GOBIERNO FEDERAL: Inicial"));
					}else if(otm.getIdTipoMovimiento() == 1020){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Pago Excedido","CAPITALIZABLES EJERCICIO ACTUAL"));
					}else if(otm.getIdTipoMovimiento() == 1028){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Interes Recibido por Diferencia en Liquidacion","CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso"));
					}else if(otm.getIdTipoMovimiento() == 1021){
						otm.setTipoMovimiento((""+otm.getTipoMovimiento()).replaceAll("Intereses Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Total"));
					}
					otm.setTipoMovimiento(otm.getTipoMovimiento().replaceAll("Total recibido","CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)"));

				}

				otm.setTipoFondo(rst.getInt(3));
				otm.setPlan(rst.getInt(4));
                otm.setClasificacion(rst.getInt("CLASIFICACION"));
                otm.setSegmentacion(rst.getInt("SEGMENTACION"));
				v.addElement(otm);
			}
		} catch (SQLException ex) {
			ex.printStackTrace();
			returnConexion(conn,ps,rst,stmt);
			throw new SQLException("\nMet BD: ");
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}

		return v;
	}

    public Hashtable obtenTiposMovimientoPPConTextoPorParametro(String[] encabezadoReporte) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        Hashtable v = new Hashtable();
        try {
            rst = stmt.executeQuery("SELECT * from tipoMovimiento where idPlan=2 and estadoDeRegistro = 1");
            String[] textoEncabezado = {"Aportación", "Interés", "Aportaciones", "Intereses", "Empresa", "Empleado", "Básica", "Adicional", "Complementaria", "Complementaria Excedida"};
            while (rst.next()) {
                ObjTipoMovimiento otm = new ObjTipoMovimiento();
                otm.setIdTipoMovimiento(rst.getInt(1));

                String tipoMov = rst.getString(2);
                for (int i = 0; i < encabezadoReporte.length; i++) {
                    tipoMov = tipoMov.replaceAll(textoEncabezado[i], encabezadoReporte[i]);
                }
                otm.setTipoMovimiento(tipoMov);

                otm.setTipoFondo(rst.getInt(3));
                otm.setPlan(rst.getInt(4));
                v.put("" + otm.getIdTipoMovimiento(), otm);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
            returnConexion(conn, ps, rst, stmt);
            throw new SQLException("\nMet BD: ");
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return v;
    }
}
