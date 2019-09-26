package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import java.io.*;
import java.rmi.RemoteException;
import javax.naming.NamingException;

public class MbdRetiros extends Mbd {
	public MbdRetiros() {
		super();
	}

	public double[] obtenSaldosEmpEmpl(int idParticipante,int idGrupo, String plan) throws SQLException,
		NamingException {
		getConexion();

		 String c = "SELECT SUM(movimientos.monto) AS monto,movimientos.tipo AS tipo FROM movimientos, participantes, cuentas WHERE cuentas.estadoDeRegistro = 1 AND cuentas.plan = ? "+
					"AND movimientos.idCuenta=cuentas.idCuenta AND movimientos.estadoDeRegistro = 1 AND participantes.idParticipante=cuentas.idParticipante "+
					"AND (cuentas.estatus='1' OR cuentas.estatus='0') AND participantes.idParticipante = ? AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1 GROUP BY movimientos.tipo";

		 ps = conn.prepareStatement(c);

		double [] saldo = new double[12];
                int tipo = 0;
                double monto = 0;
		try{
			ps.setString(1,plan);
			ps.setInt(2,idParticipante);
			ps.setInt(3,idGrupo);
			rst = ps.executeQuery();
			while( rst.next()) {
                            tipo = rst.getInt("tipo");
                            monto = rst.getDouble("monto");

                            switch(tipo){
                                case 1001 : saldo[0] += monto; //Aportacion Empresa
                                            break;
                                case 1016 : saldo[0] -= monto; //Retiro Aportacion Empresa
                                            break;
                                case 1002 : saldo[1] += monto; //Aportacion Empleado
                                            break;
                                case 1017 : saldo[1] -= monto; //Retiro Aportacion Empleado
                                            break;
                                case 1003 : saldo[2] += monto; //Aportacion Voluntaria
                                            break;
                                case 1023 : saldo[2] -= monto; //Retiro Aportacion Voluntaria
                                            break;
                                case 1020 : saldo[3] += monto; //Pago Excedido
                                            break;
                                case 1024 : saldo[3] -= monto; //Retiro Pago Excedido
                                            break;
                                case 1026 : saldo[4] += monto; //Pago Excedido
                                            break;
                                case 1029 : saldo[4] -= monto; //Retiro Pago Excedido
                                            break;
                                    
                                case 1004 : saldo[5] += monto; //Interes Empresa
                                            break;
                                case 1035 : saldo[5] -= monto; //Retiro Interes Empresa
                                            break;
                                case 1005 : saldo[6] += monto; //Interes Empleado
                                            break;
                                case 1036 : saldo[6] -= monto; //Retiro Interes Empleado
                                            break;
                                case 1006 : saldo[7] += monto; //Interes Voluntaria
                                            break;
                                case 1037 : saldo[7] -= monto; //Retiro Interes Voluntaria
                                            break;
                                case 1021 : saldo[8] += monto; //Interes Pago Excedido
                                            break;
                                case 1038 : saldo[8] -= monto; //Retiro Interes Pago Excedido
                                            break;
                                case 1022 : saldo[9] += monto; //Interes Recibido por Prestamo
                                            break;
                                case 1039 : saldo[9] -= monto; //Retiro Interes Recibido por Prestamo
                                            break;
                                case 1028 : saldo[10] += monto; //Interes Recibido por Liquidacion
                                            break;
                                case 1040 : saldo[10] -= monto; //Retiro Interes Recibido por Liquidacion
                                            break;
                                case 1025 : saldo[11] += monto; //Premio al Ahorro
                                            break;
                                case 1041 : saldo[11] -= monto; //Retiro Premio al Ahorro
                                            break;
                                    
                                default   : break;
                            }
                        }

		}catch(Exception e){
			e.printStackTrace();
			String nomMet = "double[] obtenSaldosEmpEmpl";
			throw new SQLException("\nMet BD: " + nomMet + "\nNo es posible obtener datos (BD).");
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return saldo;
	}


    public void insertarRetirosEnMovimientos(Vector retiros, String plan, int idGrupo) throws SQLException, RemoteException, NamingException {

        int idCuenta = 0;
	double saldoRetiros = 0.0;
	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

	double comision = Double.parseDouble((String)parametros.get("88"));
	int idMov = 1011;  //Movimientos en transito FA
	if(Integer.parseInt(plan) == 2)
            idMov = 17;    //Movimientos en transito

	getConexion();

	stmt = conn.createStatement();

	String c1 = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES(?,?,?,?,?,1,?)";
	ps = conn.prepareStatement(c1);

	try{

            for(int i=0; i<retiros.size(); i++){
                ObjRetiro objRetiro = (ObjRetiro)retiros.get(i);

		rst = stmt.executeQuery("SELECT idCuenta FROM cuentas,participantes" +
					" WHERE participantes.idParticipante = cuentas.idParticipante" +
					" AND cuentas.estadoDeRegistro = 1" +
					" AND participantes.estadoDeRegistro = 1" +
					" AND participantes.idParticipante = '" + objRetiro.getClaveParticipante() + "'" +
					" AND idGrupo = " +objRetiro.getIdGrupo() +
					" AND plan = '" + plan + "'");
		
                if(rst.next()){
                    idCuenta = rst.getInt(1);
		}
		
                //Retiro Empresa
		if(objRetiro.getMontoE()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1016,objRetiro.getMontoE(), 0);
		}

		//Retiro Participante
		if(objRetiro.getMontoP()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1017,objRetiro.getMontoP(), 0);
		}

		//Retiro Participante Voluntaria
		if(objRetiro.getMontoPVol()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1023,objRetiro.getMontoPVol(), 0);
		}

		//Retiro Pago Excedido
		if(objRetiro.getMontoPExc()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1024,objRetiro.getMontoPExc(), 0);
		}

		//Retiro Aportacion Extraordinaria
		if(objRetiro.getMontoExtraordinaria()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1029,objRetiro.getMontoExtraordinaria(), 0);
		}
                
                //Retiro Int Empresa
		if(objRetiro.getMontoIntEmpresa()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1035,objRetiro.getMontoIntEmpresa(), 0);
		}
                //Retiro Int Participante
		if(objRetiro.getMontoIntEmpleado()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1036,objRetiro.getMontoIntEmpleado(), 0);
		}
                //Retiro Int Participante Vol
		if(objRetiro.getMontoIntEmpleadoVol()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1037,objRetiro.getMontoIntEmpleadoVol(), 0);
		}
                //Retiro Int Pago Excedido
		if(objRetiro.getMontoIntPagoExcedido()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1038,objRetiro.getMontoIntPagoExcedido(), 0);
		}
                //Retiro Int Rec por Prestamos
		if(objRetiro.getMontoIntRecXPres()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1039,objRetiro.getMontoIntRecXPres(), 0);
		}
                //Retiro Int Rec por Liquidacion
		if(objRetiro.getMontoIntRecXLiq()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1040,objRetiro.getMontoIntRecXLiq(), 0);
		}
                //Retiro Premio al Ahorro
		if(objRetiro.getMontoPremioAlAhorro()>0){
                    insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1041,objRetiro.getMontoPremioAlAhorro(), 0);
		}

                
		saldoRetiros = objRetiro.getMontoE() + objRetiro.getMontoP() + objRetiro.getMontoPVol() + objRetiro.getMontoPExc() + objRetiro.getMontoExtraordinaria()+
                        objRetiro.getMontoIntEmpresa()+objRetiro.getMontoIntEmpleado()+objRetiro.getMontoIntEmpleadoVol()+objRetiro.getMontoIntPagoExcedido()+
                        objRetiro.getMontoIntRecXPres()+objRetiro.getMontoIntRecXLiq()+objRetiro.getMontoPremioAlAhorro();

		if(((String)parametros.get("87")).equals("Si")){
                    if(comision>0 & saldoRetiros>0.0){
                        insertaMovimiento(ps, objRetiro.getFecha(), idCuenta, 1034,comision, 0);
                    }
		}

		// Pone el monto en la cuenta de transito
		ps.setLong(1, objRetiro.getFecha());
		ps.setInt(2, idCuenta);
		ps.setInt(3, idMov);
		ps.setDouble(4, saldoRetiros);
		ps.setDouble(5, 0);
                ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
		ps.executeUpdate();
            }
        }catch(SQLException e){
            System.out.println("Error en sql: " );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

	private void insertaMovimiento(PreparedStatement ps, long fecha, int idCuenta, int idTipoMovimiento, double monto, double saldo) throws SQLException {
		ps.setLong(1, fecha);
		ps.setInt(2, idCuenta);
		ps.setInt(3, idTipoMovimiento);
		ps.setDouble(4, monto);
		ps.setDouble(5, saldo);
                ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
		ps.executeUpdate();
	}
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idCuenta Cuenta del participante
     * @param estatus 1 = Solicitado/Pendiente     2 = Aplicado    3 = Rechazado
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @return Monto solicitado
     */
    public double getSolicitudRetiro(int idCuenta, int estatus, int tipo) throws SQLException, RemoteException, NamingException {
        getConexion();
	stmt = conn.createStatement();
        double monto = 0.0;
        try {
            rst = stmt.executeQuery("SELECT monto FROM retiros " +
					" WHERE idCuenta = " + idCuenta +
					" AND estatus = " + estatus +
					" AND tipo = " + tipo +
					" AND estadoDeRegistro = 1 ORDER BY fecha_solicitud DESC");
            if(rst.next()){
                monto = rst.getDouble("monto");
            }
        } catch (SQLException e) {
            System.out.println("Error en sql: getSolicitudRetiro(" + idCuenta + ", " + estatus + ", " + tipo + ")");
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return monto;
    }
    
    /**
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param estatus 1 = Solicitado/Pendiente, 2 = Aplicado, 3 = Rechazado, 0 = todas
     * @param fechaInicio
     * @param fechaFin
     * @param tipo Es un parámetro SQL. Por ejemplo 'AND (r.tipo=1 OR r.tipo=2 OR r.tipo=6)' Donde el tipo que se pide es de la Aportación 1, Aportación 2 y Pago Excedido (Checar los tipos en la tabla en Oracle SQL). Si se queda vacío, tomará todos los tipos.
     * @return Las solicitudes dentro del rango de fechas y tipos establecidos
     */
    public List getSolicitudesRetiro(int idGrupo, int estatus, long fechaInicio, long fechaFin, String tipo) throws SQLException, RemoteException, NamingException {
        getConexion();
	stmt = conn.createStatement();
        List solicitudes = new ArrayList();
        try {
            if(estatus == 0) {
                rst = stmt.executeQuery("SELECT r.* FROM retiros r, cuentas c, participantes p " +
                                            " WHERE p.idGrupo = " + idGrupo +
                                            " AND p.idParticipante = c.idParticipante " + 
                                            " AND c.idCuenta = r.idCuenta " + 
                                            " AND r.fecha_solicitud >= " + fechaInicio +
                                            " AND r.fecha_solicitud <= " + fechaFin +
                                            " " + tipo +
                                            " AND r.estadoDeRegistro = 1 ORDER BY r.fecha_solicitud ASC");
            } else {
                rst = stmt.executeQuery("SELECT r.* FROM retiros r, cuentas c, participantes p " +
                                            " WHERE p.idGrupo = " + idGrupo +
                                            " AND p.idParticipante = c.idParticipante " + 
                                            " AND c.idCuenta = r.idCuenta " + 
                                            " AND r.estatus = " + estatus +
                                            " AND r.fecha_solicitud >= " + fechaInicio +
                                            " AND r.fecha_solicitud <= " + fechaFin +
                                            " " + tipo +
                                            " AND r.estadoDeRegistro = 1 ORDER BY r.fecha_solicitud ASC");
            }
            while(rst.next()){
                ObjRetiro retiro = new ObjRetiro();
                retiro.setIdCuenta(rst.getInt("idCuenta"));
                retiro.setFecha(rst.getLong("fecha_solicitud"));
                retiro.setMonto(rst.getDouble("monto"));
                retiro.setEstatus(rst.getInt("estatus"));
                retiro.setTipo(rst.getInt("tipo"));
                retiro.setIdRetiro(rst.getInt("id"));
                solicitudes.add(retiro);
            }
        } catch (SQLException e) {
            System.out.println("Error en sql: getSolicitudesRetiro(" + estatus + ", " + fechaInicio + ", " + fechaFin + ") : parámetro 'tipo' = " + tipo);
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return solicitudes;
    }
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idCuenta Cuenta del participante
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @return Número de solicitudes Aplicadas o Pendientes del participante
     */
    public int getNumSolicitudes(int idCuenta, int tipo) throws SQLException, RemoteException, NamingException {
        getConexion();
	stmt = conn.createStatement();
        int numero = 0;
        try {
            rst = stmt.executeQuery("SELECT COUNT(*) FROM retiros " +
					" WHERE idCuenta = " + idCuenta +
					" AND (estatus = 1 OR estatus = 2)" + 
					" AND tipo = " + tipo +
					" AND estadoDeRegistro = 1");
            if(rst.next()){
                numero = rst.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error en sql: getNumSolicitudes(" + idCuenta + ", " + tipo + ")");
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return numero;
    }
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idGrupo ID de la empresa
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @return Número de solicitudes Aplicadas o Pendientes de la empresa
     */
    public int getNumSolicitudesGrupo(int idGrupo, int tipo) throws SQLException, RemoteException, NamingException {
        getConexion();
	stmt = conn.createStatement();
        int numero = 0;
        try {
            rst = stmt.executeQuery("SELECT COUNT(r.idCuenta) FROM retiros r, cuentas c, participantes p " +
					" WHERE p.idGrupo = " + idGrupo +
                                        " AND p.idParticipante = c.idParticipante " + 
                                        " AND c.idCuenta = r.idCuenta " + 
					" AND (r.estatus = 1 OR r.estatus = 2)" + 
					" AND r.tipo = " + tipo +
					" AND r.estadoDeRegistro = 1");
            if(rst.next()){
                numero = rst.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error en sql: getNumSolicitudesGrupo(" + idGrupo + ", " + tipo + ")");
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return numero;
    }
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idGrupo ID de la empresa
     * @param estatus 1 - Solicitado/Pendiente, 2 - Aplicado/Aceptado, 3 - Rechazado
     * @return Número de solicitudes con cierto estatus
     */
    public int getNumSolicitudesGrupoEstatus(int idGrupo, int estatus) throws SQLException, RemoteException, NamingException {
        getConexion();
	stmt = conn.createStatement();
        int numero = 0;
        try {
            rst = stmt.executeQuery("SELECT COUNT(r.idCuenta) FROM retiros r, cuentas c, participantes p " +
					" WHERE p.idGrupo = " + idGrupo +
                                        " AND p.idParticipante = c.idParticipante " + 
                                        " AND c.idCuenta = r.idCuenta " + 
					" AND r.estatus = " + estatus + 
					" AND r.estadoDeRegistro = 1");
            if(rst.next()){
                numero = rst.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error en sql: getNumSolicitudesGrupoEstatus(" + idGrupo + ", " + estatus + ")");
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return numero;
    }    
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idCuenta Cuenta del participante
     * @param estatus 1 = Solicitado/Pendiente     2 = Aplicado    3 = Rechazado
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @param monto Cantidad a insertar
     * @return True si todo salió bien. False si ocurrió un error
     */
    public boolean insertaSolicitud(int idCuenta, int estatus, int tipo, double monto) throws SQLException, RemoteException, NamingException {
        boolean resultado = false;
        getConexion();
	stmt = conn.createStatement();
	ps = conn.prepareStatement("INSERT INTO retiros (idCuenta, fecha_solicitud, monto, estatus, tipo, fecha_aplicacion, estadoDeRegistro) VALUES(?,?,?,?,?,?,1)");
        java.util.Date hoy = new java.util.Date();
        try {
            ps.setInt(1, idCuenta);
            ps.setLong(2, hoy.getTime());
            ps.setDouble(3, monto);
            ps.setInt(4, estatus);
            ps.setInt(5, tipo);
            ps.setLong(6, 0);
            ps.executeUpdate();
            resultado = true;
        } catch (SQLException e) {
            System.out.println("Error en sql: insertaSolicitud(" + idCuenta + ", " + estatus + ", " + tipo + ", " + monto + " , " + hoy.getTime() + ")");
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }
    
    /**
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param id ID de la tabla Retiros
     * @param estatus 1 = Solicitado/Pendiente     2 = Aplicado    3 = Rechazado
     * @param fecha_aplicacion Si fue una Aprobación de la solicitud, entonces se enviará la fecha, si fue un Rechazo o sigue Pendiente, se enviaría un 0
     * @return True si todo salió bien. False si ocurrió un error
     */
    public boolean modificaSolicitud(int id, int estatus, long fecha_aplicacion) throws SQLException, RemoteException, NamingException {
        boolean resultado = false;
        getConexion();
	stmt = conn.createStatement();
	ps = conn.prepareStatement("UPDATE retiros SET estatus=?, fecha_aplicacion=? WHERE id=?");
        try {
            ps.setInt(1, estatus);
            ps.setLong(2, fecha_aplicacion);
            ps.setInt(3, id);
            ps.executeUpdate();
            resultado = true;
        } catch (SQLException e) {
            System.out.println("Error en sql: modificaSolicitud(" + id + ", " + estatus + ", " + fecha_aplicacion + ")");
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }
    
    /**
     * @author César Rodríguez <crodriguez@plurione.com.mx>
     * @param int idGrupo El grupo del que se obtendran todos los ids
     * consecutivos
     * @return Un hash con los números consecutivos de los cuáles se obtendrán
     * los identificadores de los retiros
     */
    public Hashtable obtenerIdRetiroPorGrupo(int idGrupo) throws SQLException, RemoteException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable idsRetiro = new Hashtable();
        try {
            int idRetiroConsecutivoPorGrupo = 1;
            consultaSQL = "SELECT r.id FROM retiros r, cuentas c, participantes p "
                    + " WHERE p.idGrupo = ?"
                    + " AND p.idParticipante = c.idParticipante"
                    + " AND c.idCuenta = r.idCuenta ORDER BY r.id ASC";

            ps = conn.prepareStatement(consultaSQL);
            ps.setInt(1, idGrupo);

            rst = ps.executeQuery();

            while (rst.next()) {
                String idRetiro = rst.getString("id");
                idsRetiro.put(idRetiro, ""+idRetiroConsecutivoPorGrupo);
                idRetiroConsecutivoPorGrupo++;
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "Hashtable obtenerIdRetiroPorGrupo(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return idsRetiro;
    }
}
