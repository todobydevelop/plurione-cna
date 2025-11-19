package sis.mbd;

import java.sql.*;
import java.util.*;
import javax.naming.*;
import sis.obj.*;

public class MbdCuentas extends Mbd{

	public MbdCuentas() throws NamingException{
		super();
	}

	public int obtieneIdCuenta(int idParticipante, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int idCuenta = 0;
		try {
			rst = stmt.executeQuery("SELECT idCuenta FROM cuentas WHERE idParticipante = " + idParticipante + " AND plan = '" + plan + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				idCuenta = rst.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int obtieneIdCuenta(" + idParticipante + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idCuenta;
	}
        
	public int obtieneIdCuenta(String claveParticipante, String plan, int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int idCuenta = 0;
		try {
			rst = stmt.executeQuery("SELECT idCuenta FROM participantes,cuentas WHERE participantes.idGrupo = " + idGrupo + " AND participantes.estadoDeRegistro = 1 AND participantes.claveParticipante = '" + claveParticipante + 
                                                "' AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = " + plan);
			if (rst.next()) {
				idCuenta = rst.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idCuenta;
	}

	public void cambiarEstatusDeCuenta(int idCuenta, int estatus) throws SQLException, NamingException {

		try {
			getConexion();
			stmt = conn.createStatement();
			stmt.executeUpdate("UPDATE cuentas SET estatus = " + estatus + " WHERE idCuenta = " + idCuenta);

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "void cambiarEstatusDeCuenta(" + idCuenta + "," + estatus + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public Hashtable traerDatosDeCuentas(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable cuentas = new Hashtable();
		try{
			rst = stmt.executeQuery("SELECT cuentas.idCuenta,cuentas.idParticipante,cuentas.fechaIngreso,cuentas.estatus,cuentas.plan " +
									"FROM participantes,cuentas WHERE "+
									"participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = '" + plan + "'");
			while(rst.next()){
				ObjCuenta objCuenta = new ObjCuenta();
				objCuenta.setIdCuenta(rst.getInt(1));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(3));
				objCuenta.setEstatus(rst.getInt(4));
				objCuenta.setPlan(rst.getInt(5));
				cuentas.put(""+rst.getInt(2),objCuenta);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable traerDatosDeCuentas(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}

        public Hashtable traerIdCuentasActivas(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable cuentas = new Hashtable();
		try{
			rst = stmt.executeQuery("SELECT cuentas.idCuenta,participantes.claveParticipante " +
									"FROM participantes,cuentas WHERE "+
									"participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante" +
                                                                        " AND cuentas.estatus = 1 " +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = '" + plan + "'");
			while(rst.next()){
				cuentas.put(""+rst.getString(2),""+rst.getInt(1));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable traerDatosDeCuentas(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}

	public ObjCuenta traerDatosDeCuenta(int idParticipante, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjCuenta objCuenta = new ObjCuenta();
		try {
			rst = stmt.executeQuery("SELECT cuentas.idCuenta,cuentas.idParticipante,cuentas.fechaIngreso,cuentas.estatus,cuentas.plan " +
							  "FROM participantes,cuentas WHERE "+
							  "participantes.idParticipante = " + idParticipante +
							  " AND participantes.estadoDeRegistro = 1 " +
							  " AND participantes.idParticipante = cuentas.idParticipante" +
							  " AND cuentas.estadoDeRegistro = 1 " +
							  " AND cuentas.plan = '" + plan + "'");
			if (rst.next()) {
				objCuenta.setIdParticipante(idParticipante);
				objCuenta.setIdCuenta(rst.getInt(1));
				objCuenta.setFechaIngreso(rst.getLong(3));
				objCuenta.setEstatus(rst.getInt(4));
				objCuenta.setPlan(rst.getInt(5));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjCuenta traerDatosDeCuenta(" + idParticipante + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objCuenta;
	}

	public ObjCuenta traerDatosDeCuenta(String claveParticipante, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjCuenta objCuenta = new ObjCuenta();
		try {
			rst = stmt.executeQuery("SELECT cuentas.idCuenta,cuentas.idParticipante,cuentas.fechaIngreso,cuentas.estatus,cuentas.plan " +
							  "FROM participantes,cuentas WHERE "+
							  " participantes.idGrupo = " + idGrupo +
							  " AND participantes.claveParticipante = '" + claveParticipante + "'" +
							  " AND participantes.estadoDeRegistro = 1 " +
							  " AND participantes.idParticipante = cuentas.idParticipante" +
							  " AND cuentas.estadoDeRegistro = 1 " +
							  " AND cuentas.plan = '" + plan + "'");
			if (rst.next()) {
				objCuenta.setIdCuenta(rst.getInt(1));
				objCuenta.setFechaIngreso(rst.getLong(3));
				objCuenta.setEstatus(rst.getInt(4));
				objCuenta.setPlan(rst.getInt(5));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjCuenta traerDatosDeCuenta(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objCuenta;
	}

	public Vector obtieneIdentificadoresCuentaValidos(int idGrupo,String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector identificadoresDeCuentas = new Vector();
		try{
			rst = stmt.executeQuery("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE "+
							  "cuentas.plan='"+ plan + "' AND "+
							  "participantes.idGrupo='"+ idGrupo + "' AND "+
							  "participantes.estadoDeRegistro = 1 AND " +
                              "cuentas.estadoDeRegistro = 1 AND " +
							  "participantes.idParticipante=cuentas.idParticipante AND "+
							  "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312')");
			while (rst.next()) { identificadoresDeCuentas.addElement(rst.getString(1)); }
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector obtieneIdentificadoresCuentaValidos(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return identificadoresDeCuentas;
	}

	public int buscaIdCuentaPorClave(String claveParticipante, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int idCuenta = 0;
		try {
			rst = stmt.executeQuery("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE " +
									"participantes.claveParticipante = '" + claveParticipante + "'" +
									" AND participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = '" + plan + "'");
			if (rst.next()) {
				idCuenta = rst.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int buscaIdCuentaPorClave(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idCuenta;
	}

	public int buscaIdCuentaPorId(int idParticipante, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int idCuenta = 0;
		try {
			rst = stmt.executeQuery("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE " +
									"participantes.idParticipante = " + idParticipante +
									" AND participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = '" + plan + "'");
			if (rst.next()) {
				idCuenta = rst.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int buscaIdCuentaPorId(" + idParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idCuenta;
	}

	public Hashtable traerPlanesDeParticipante(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable planes = new Hashtable();
		try{
			rst = stmt.executeQuery("SELECT plan FROM cuentas WHERE idParticipante = " + idParticipante + " AND estadoDeRegistro = 1");
			while(rst.next()){
				String plan = rst.getString(1);
				planes.put(plan,plan);
			}
	} catch (Exception e) {
		e.printStackTrace();
		String metodo = "Hashtable traerPlanesDeParticipante(" + idParticipante + ")";
		throw new SQLException("\n Error BD: " + metodo );
	} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return planes;
	}

public Hashtable traerPlanesDeParticipante(String rfc, int idGrupo,String nombre) throws SQLException, NamingException {
        getConexion();
	stmt = conn.createStatement();

	Hashtable planes = new Hashtable();
	try{

            //obtener grupos que estan ligados a un corporativo
            Vector gruposDeCorporativo = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().traerTodosLosGruposDelMismoCorporativoExceptoEste(idGrupo);
            String gruposCorpo = ""+idGrupo+",";

            for(int i=0; i<gruposDeCorporativo.size(); i++){
                ObjGrupo objGrupo = (ObjGrupo)gruposDeCorporativo.elementAt(i);
                gruposCorpo += objGrupo.getIdGrupo() + ",";
            }
            gruposCorpo = gruposCorpo.substring(0,gruposCorpo.length()-1);


            //obtener de Fondos de Ahorro
            rst = stmt.executeQuery("SELECT participantes.idParticipante,cuentas.plan FROM participantes,cuentas,grupos WHERE " +
                                    " participantes.claveParticipante = '" + rfc + "' AND " +
                                    " participantes.nombreParticipante = '" + nombre + "' AND " +
                                    " participantes.estadoDeRegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " participantes.idgrupo = grupos.idgrupo AND " +
                                    " grupos.estadoderegistro = 1 AND " +
                                    " grupos.idgrupo IN(" + gruposCorpo + ")");
            //obtener de Cajas de Ahorro
            //Obtener de Pensiones
            
            while(rst.next()){
		planes.put(rst.getString("plan"),rst.getString("idParticipante"));
            }
	}catch(Exception e){
		e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return planes;
    }

	public Vector obtenIdCuentas(Vector participantes, String plan) throws SQLException, NamingException {
		getConexion();
		ps = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE " +
								  "idParticipante = ? AND plan = ? AND estadoDeRegistro = 1");

		Vector idCuentas = new Vector();
		try {
			for (int i = 0; i < participantes.size(); i++) {
				ObjParticipante objParticipante = (ObjParticipante)participantes.elementAt(i);
				ps.setInt(1,objParticipante.getIdParticipante());
				ps.setString(2,plan);
				rst = ps.executeQuery();
				if (rst.next()) {
					idCuentas.addElement(rst.getString(1));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector obtenIdCuentas(Vector participantes, String plan)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idCuentas;
	}

	public Vector obtenFechasIdCuentasLiquidadas(int idGrupo, int estatus, int tipo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		Vector cuentas = new Vector();

		try {
			rst = stmt.executeQuery("SELECT /*+ INDEX(cuentas ind01_cuentas)*/ cuentas.idCuenta, movimientos.fecha FROM participantes,cuentas,movimientos WHERE " +
									" participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante " +
									" AND cuentas.plan = " + plan +
									" AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.idCuenta = movimientos.idCuenta " +
									" AND movimientos.tipo = " + tipo +
									" AND movimientos.estadoDeRegistro = 1");

			while(rst.next()){
				ObjCuentaLiquidada objCuentaLiquidada = new ObjCuentaLiquidada();
				objCuentaLiquidada.idCuenta = rst.getInt(1);
				objCuentaLiquidada.fecha = rst.getLong(2);
				cuentas.addElement(objCuentaLiquidada);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector obtenIdCuentasporEstatus("+ idGrupo + "," +  estatus + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}

	public int[] obtenCuentasParticipantesActivos(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		int[] cuentas;
		int tam = 0,i=0;

		try {

			rst = stmt.executeQuery("SELECT COUNT(cuentas.idCuenta) FROM participantes,cuentas WHERE " +
									"participantes.idParticipante = cuentas.idParticipante AND " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo=" + idGrupo + " AND " +
									"cuentas.estadoDeRegistro = 1 AND " +
									"cuentas.plan=" + plan);
			if(rst.next()){
				tam = rst.getInt(1);
			}
			cuentas = new int[tam];

			rst = stmt.executeQuery("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE " +
									"participantes.idParticipante = cuentas.idParticipante AND " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo=" + idGrupo + " AND " +
									"cuentas.estadoDeRegistro = 1 AND " +
									"cuentas.plan=" + plan);

			while(rst.next()){
				cuentas[i] = rst.getInt(1);
				i++;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int[] obtenCientasParticipantesActivos(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}

	public Hashtable obtenIdCuentasEstado(Vector participantes, String plan) throws SQLException, NamingException {
		getConexion();
		ps = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE idParticipante = ? AND plan = ? AND estadoDeRegistro = 1");

		Hashtable cuentas = new Hashtable();
		Vector idCuentas = new Vector();
		Vector idCuentasActivos = new Vector();
		Vector idCuentasLiquidados = new Vector();
		try {
			for (int i = 0; i < participantes.size(); i++) {
				ObjParticipante objParticipante = (ObjParticipante) participantes.elementAt(i);
				ps.setInt(1,objParticipante.getIdParticipante());
				ps.setString(2,plan);
				rst = ps.executeQuery();
				if (rst.next()) {
					idCuentas.addElement(rst.getString(1));
					if (objParticipante.getIdStatus() == 1) {
						idCuentasActivos.addElement(rst.getString(1));
					} else {
						idCuentasLiquidados.addElement(rst.getString(1));
					}
				}
			}
			cuentas.put("cuentas", idCuentasActivos);
			cuentas.put("cuentasActivas", idCuentasActivos);
			cuentas.put("cuentasLiquidadas", idCuentasLiquidados);
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtenIdCuentas(Vector participantes, String plan)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}

	/**  CONSULTA EL STATUS DE UN pARTICIPANTE POR NUMER0 DE CUENTA
	 * By DEMIAN 07 de mayo de 2007
	*/


	public Hashtable obtenIdCuentasEstadoJubilado(int estatus, int idGrupo,int plan) throws SQLException, NamingException {
		getConexion();
		Hashtable cuentas = new Hashtable();
		String sqlQuery="select P.claveparticipante,C.estatus from cuentas C, participantes P " +
						" WHERE c.idparticipante=P.idparticipante AND C.estatus=" + estatus +
						" AND C.estadoDeRegistro = 1 " +
						" AND P.estadoDeRegistro = 1 " +
						" AND P.idGrupo=" + idGrupo +
						" AND C.plan=" + plan;
		ps = conn.prepareStatement(sqlQuery);

		try {
				rst = ps.executeQuery();
				while (rst.next()) {
					cuentas.put(rst.getString(1),rst.getString(2));
				}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtenIdCuentasEstadoJubilado(String estatus)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}


	//Metodos para la Cuenta de Empresa

	//Consulta la cuenta de una empresa
	public double consultarCuentaEmpresa(int idGrupo, int tipo) throws SQLException, NamingException {
		double resultado = 0.0;
		getConexion();
		stmt = conn.createStatement();

		rst = stmt.executeQuery("SELECT SUM(monto) FROM cuentaEmpresa WHERE idGrupo = " + idGrupo + " AND tipo = " + tipo + " AND estadoDeRegistro = 1");
		try {
			if(rst.next()){
				resultado = rst.getDouble(1);
			}
		}catch(Exception e){
			e.printStackTrace();
			String metodo = "double consultarCuentaEmpresa(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

	//Consulta la cuenta de una empresa
	public boolean insertarMovimientoCuentaEmpresa(int idGrupo,int tipo, double monto, String descripcion) throws SQLException, NamingException {
		boolean resultado = false;
	getConexion();
		stmt = conn.createStatement();

		try {
			stmt.executeUpdate("INSERT INTO cuentaEmpresa VALUES (" + idGrupo + "," + new java.util.Date().getTime() + "," + tipo + "," + monto + ",'" + descripcion + "',1)");
			resultado = true;
		}catch(Exception e){
			e.printStackTrace();
			String metodo = "void insertarMovimientoCuentaEmpresa(" + idGrupo + "," +  monto + "," + descripcion + ")";
			throw new SQLException("\n Error BD: " + metodo );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

	/**********Ernesto*************/
	public boolean insertarMovimientoCuentaEmpresa(int idGrupo,int tipo, double monto, String descripcion, long fecha) throws SQLException, NamingException {
		boolean resultado = false;
	getConexion();
		stmt = conn.createStatement();

		try {
			stmt.executeUpdate("INSERT INTO cuentaEmpresa VALUES (" + idGrupo + "," + fecha + "," + tipo + "," + monto + ",'" + descripcion + "',1)");
			resultado = true;
		}catch(Exception e){
			e.printStackTrace();
			String metodo = "void insertarMovimientoCuentaEmpresa(" + idGrupo + "," +  monto + "," + descripcion + ")";
			throw new SQLException("\n Error BD: " + metodo );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

	public void eliminaCuenta(int idCuenta) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE cuentas SET estadoDeRegistro = 2 WHERE idCuenta = " + idCuenta);
		}catch(Exception e){
			String metodo = "void eliminaCuenta(" + idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

    //Obtener saldos de las cuentas empresa de un grupo
	public Hashtable obtenerSaldosCuentasEmpresa(int idGrupo) throws SQLException, NamingException {
		Hashtable resultado = new Hashtable();
	getConexion();
		stmt = conn.createStatement();

		try {
			rst = stmt.executeQuery("SELECT tipo,SUM(monto) FROM cuentaEmpresa WHERE idGrupo = " + idGrupo + " AND estadoDeRegistro = 1 GROUP BY tipo");
			
            while(rst.next()){
                ObjCuentaEmpresa ocu = new ObjCuentaEmpresa();
                ocu.setTipo(rst.getInt(1));
                ocu.setMonto(rst.getDouble(2));
                resultado.put(String.valueOf(ocu.getTipo()), ocu);
            }

		}catch(Exception e){
			e.printStackTrace();
			String metodo = "boolean obtenerSaldosCuentasEmpresa(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}
        
    public Hashtable obtenerSaldosCuentasEmpresaPlan(int tipo,int plan) throws SQLException, NamingException {

        Hashtable resultado = new Hashtable();
	getConexion();
	stmt = conn.createStatement();

        try{
            rst = stmt.executeQuery("SELECT SUM(monto),idGrupo FROM cuentaEmpresa WHERE idGrupo IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
                                        "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) FROM grupos,parametroscomerciales,permisosGrupos WHERE " +
                                        "                        parametroscomerciales.idtipoparametrocomercial = 163 AND " +
                                        "                        parametroscomerciales.estadoDeRegistro = 1 AND " +
                                        "                        parametroscomerciales.valor = 'No' AND " +
                                        "                        parametroscomerciales.idgrupo = grupos.idgrupo AND " +
                                        "                        permisosgrupos.estadoderegistro = 1 AND " +
                                        "                        permisosGrupos.plan = " + plan + 
                                        "                        AND grupos.idgrupo = permisosGrupos.idgrupo AND " +
                                        "                        grupos.estadoderegistro = 1 " +
                                        "                        ) AND " +
                                        "                        grupos.estadoderegistro = 1 AND " +
                                        "                        permisosGrupos.idgrupo = grupos.idgrupo AND " +
                                        "                        permisosGrupos.plan = " + plan +
                                        "                        AND permisosGrupos.estadoderegistro = 1 AND " +
                                        "                        permisosGrupos.idusuario = usuarios.idusuario AND " +
                                        "                        usuarios.tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA +
                                        "                        AND usuarios.estadoderegistro = 1) AND estadoDeRegistro = 1 AND tipo = " + tipo + " GROUP BY idGrupo");
			
            while(rst.next()){
                resultado.put(""+rst.getInt(2),""+rst.getDouble(1));
            }

		}catch(Exception e){
			e.printStackTrace();
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}
        

	public double obtenerMontoCuentaEmpresaPorPeriodo(int idGrupo,int tipoCuenta, String tipoMovimiento, long fechaInicio, long fechaFin) throws SQLException, NamingException {
		double monto = 0;
        getConexion();
		stmt = conn.createStatement();

		try {
			rst = stmt.executeQuery("SELECT SUM(monto) \nFROM cuentaEmpresa WHERE idGrupo = " + idGrupo + " AND monto " + tipoMovimiento + " AND tipo = " + tipoCuenta + " AND fecha >= " + fechaInicio + " AND fecha <= " + fechaFin + " AND estadoDeRegistro = 1");

            if(rst.next()){
               monto = rst.getInt(1);
            }

		}catch(Exception e){
			e.printStackTrace();
			String metodo = "double obtenerIngresosCuentaEmpresaPorPeriodo(" + idGrupo + "," + tipoCuenta + "," + tipoMovimiento + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return monto;
	}

	public int[] buscaCuentasParticipantesActivos(int idParticipante, int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int identificadores[] = null;
		try {

			rst = stmt.executeQuery("SELECT COUNT(idParticipante) FROM participantes WHERE participantes.loginparticipante IN (SELECT loginparticipante FROM participantes WHERE idParticipante = " + idParticipante + " AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo + ") AND estadoDeRegistro = 1 AND idGrupo =" + idGrupo);

            if(rst.next()){
                identificadores = new int[rst.getInt(1)];
            }

   			rst = stmt.executeQuery("SELECT cuentas.idcuenta FROM participantes,cuentas WHERE " +
                    " participantes.estadoderegistro = 1 AND " +
                    " participantes.idparticipante = cuentas.idparticipante AND " +
                    " participantes.loginparticipante IN (SELECT loginparticipante FROM participantes WHERE idParticipante = " + idParticipante +
                    " AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo + ") AND cuentas.estadoDeRegistro = 1 AND participantes.idGrupo =" + idGrupo);
            int i=0;
            while(rst.next()){
                identificadores[i] = rst.getInt(1);
                i++;
            }


		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return identificadores;
	}

    public Vector getMovsCuentaEmpresa(int idGrupo, int tipo) throws SQLException, NamingException
    {
        Vector movimientos = new Vector();
        ObjCuentaEmpresa cuentaEmpresa = null;
        getConexion();
        stmt = conn.createStatement();
        try
        {
            rst = stmt.executeQuery("SELECT * FROM cuentaEmpresa WHERE idGrupo = " + idGrupo + " AND tipo = " + tipo + " AND estadoDeRegistro = 1 ORDER BY fecha");
            while (rst.next())
            {
                cuentaEmpresa = new ObjCuentaEmpresa();
                cuentaEmpresa.setFecha(rst.getLong(2));
                cuentaEmpresa.setTipo(rst.getInt(3));
                cuentaEmpresa.setMonto(rst.getDouble(4));
                cuentaEmpresa.setDescripcion(rst.getString(5));
                movimientos.add(cuentaEmpresa);
            }
        }
        catch (Exception e)
        {
            e.printStackTrace();
            String metodo = " getMovsCuentaEmpresa(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return movimientos;
    }
}
