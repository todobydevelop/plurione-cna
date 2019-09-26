package sis.mbd;

import java.rmi.RemoteException;
import java.sql.*;
import java.util.*;
import javax.activation.DataHandler;
import javax.activation.FileDataSource;
import javax.mail.BodyPart;
import javax.mail.Message;
import javax.mail.Multipart;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import sis.dat.DatDescripcion;
import sis.dat.DatMaximoAPrestar;
import sis.neg.*;
import sis.obj.*;
import org.apache.log4j.Logger;
import sis.dat.DatInformacionPagos;
import sis.dat.DatInformacionTasa;


public class MbdPrestamos extends Mbd {

    private final String QUERY_DESCRIPCION_PRESTAMO="UPDATE prestamos SET id_descripcion = ? WHERE id = ?";
    private final String QUERY_DESCRIPCION_PRESTAMO_ID_ANTERIOR="UPDATE prestamos SET id_anterior = ? WHERE id = ?";
    private final String QUERY_FECHA_PRESTAMO = "UPDATE prestamos SET fechaAplicacion = fecha, numeroDePagos = ? WHERE id = ?";
    private final String QUERY_NUMPAGOS_PRESTAMO = "UPDATE prestamos SET numeroDePagos = ? WHERE id = ?";
    private final String QUERY_NUMPAGOS_PRESTAMOSEGMENTADOS = "UPDATE prestamosSegmentados SET NUMPAGOSNOMINA = ? WHERE id = ?";
    private final String QUERY_MODIFIICA_PRESTAMO="UPDATE prestamos SET TASA = ? WHERE IDCUENTA =? AND fecha =? ";
    private final String QUERY_ELIMINA_PRESTAMO="UPDATE prestamos SET estadoDeRegistro = 2 WHERE idCuenta = ? ";
    private final String QUERY_INSERTA_MOVIMIENTO="INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,?,?) ";
    private final String QUERY_INSERTA_MOVIMIENTO_OPTIMIZADO="INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?) ";
    private final String QUERY_INSERT_PRESTAMOS="INSERT INTO prestamos(idCuenta,fecha,direccionCorreo,telefono,monto,tasa,comision"+
												",numeroDePagos,formaDeposito,estatus,tipo, estadoDeRegistro,FOLIO,TIPONOMINA,id,ID_DESCRIPCION) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,null,?) ";
    private final String QUERY_INSERT_PRESTAMOS2="INSERT INTO prestamos(idCuenta,fecha,direccionCorreo,telefono,monto,tasa,comision"+
												",numeroDePagos,formaDeposito,estatus,tipo, estadoDeRegistro,FOLIO,TIPONOMINA,id,fechaAplicacion,ID_DESCRIPCION) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,null,?,?) ";
    private final String QUERY_INSERT_PRESTAMOS_COMPLEMENTO="INSERT INTO prestamosSegmentados(idCuenta,fecha,id,porNomina,porLiquidacion,numPagosNomina,estadoDeRegistro) VALUES (?,?,?,?,?,?,1)";
    private final String QUERY_UPDATE_PRESTAMOS_COMPLEMENTO="UPDATE prestamosSegmentados SET porNomina = ?, porLiquidacion = ?, numPagosNomina = ? WHERE id = ?";
    private final String QUERY_GET_PRESTAMOS_PARTICIPANTES="SELECT COUNT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE "+
															" participantes.idParticipante = ?  AND cuentas.plan = ? " +
															" AND cuentas.estadoDeRegistro = 1  AND participantes.idParticipante = cuentas.idParticipante " +
															" AND prestamos.estatus = ?  AND prestamos.estadoDeRegistro = 1 " +
															" AND prestamos.idCuenta = cuentas.idCuenta ";
    private final String QUERY_GET_FECHA_PRESTAMOS="SELECT prestamos.fecha FROM participantes,cuentas,prestamos WHERE "+
													" participantes.idParticipante = ? "+
													" AND participantes.estadoDeRegistro = 1 " +
													" AND cuentas.plan = ? " +
													" AND cuentas.estadoDeRegistro = 1 " +
													" AND participantes.idParticipante = cuentas.idParticipante " +
													" AND prestamos.estatus = ? " +
													" AND prestamos.estadoDeRegistro = 1 " +
													" AND prestamos.idCuenta = cuentas.idCuenta ";
    private final String QUERY_ESTATUS_PRESTAMO="SELECT COUNT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE "+
												 " participantes.idParticipante = ? "+
												 " AND participantes.estadoDeRegistro = 1 " +
												 " AND cuentas.plan = ? "+
												 " AND cuentas.estadoDeRegistro = 1 " +
												 " AND participantes.idParticipante = cuentas.idParticipante " +
												 " AND prestamos.estatus = 2 " +
												 " AND prestamos.estadoDeRegistro = 1 " +
												 " AND prestamos.idCuenta = cuentas.idCuenta ";
    private final String QUERY_ESTATUS_PRESTAMO_PORIDDESCRIPCION="SELECT COUNT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE "+
												 " participantes.idParticipante = ? "+
												 " AND participantes.estadoDeRegistro = 1 " +
												 " AND cuentas.plan = ? "+
												 " AND cuentas.estadoDeRegistro = 1 " +
												 " AND participantes.idParticipante = cuentas.idParticipante " +
												 " AND prestamos.estatus = 2 " +
												 " AND prestamos.estadoDeRegistro = 1 " +
												 " AND prestamos.idCuenta = cuentas.idCuenta AND prestamos.ID_DESCRIPCION = ?";
    private final String QUERY_ESTATUS_PRESTAMO_ESPERA="SELECT COUNT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE "+
												 " participantes.idParticipante = ? "+
												 " AND participantes.estadoDeRegistro = 1 " +
												 " AND cuentas.plan = ? "+
												 " AND cuentas.estadoDeRegistro = 1 " +
												 " AND participantes.idParticipante = cuentas.idParticipante " +
												 " AND (prestamos.estatus = 2 OR prestamos.estatus=1) " +
												 " AND prestamos.estadoDeRegistro = 1 " +
												 " AND prestamos.idCuenta = cuentas.idCuenta ";
     private final String QUERY_ESTATUS_PRESTAMO_ESPERA_Y_LIQUIDADO="SELECT COUNT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE "+
												 " participantes.idParticipante = ? "+
												 " AND participantes.estadoDeRegistro = 1 " +
												 " AND cuentas.plan = ? "+
												 " AND cuentas.estadoDeRegistro = 1 " +
												 " AND participantes.idParticipante = cuentas.idParticipante " +
												 " AND (prestamos.estatus = 2 OR prestamos.estatus=1 OR prestamos.estatus=5) " +
												 " AND prestamos.estadoDeRegistro = 1 " +
												 " AND prestamos.idCuenta = cuentas.idCuenta ";
     // QUERY_ESTATUS_PRESTAMO_ESPERA_Y_LIQUIDADO NUEVA VARIABLE PARA GENERAR CONSULTA PARA EL REQUERIMIENTO DE ICA EN DONDE TRAE EL ESTATUS DE PAGADO
    private final String QUERY_ESTATUS_PRESTAMO_ESPERA_PORIDDESCRIPCION="SELECT COUNT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE "+
												 " participantes.idParticipante = ? "+
												 " AND participantes.estadoDeRegistro = 1 " +
												 " AND cuentas.plan = ? "+
												 " AND cuentas.estadoDeRegistro = 1 " +
												 " AND participantes.idParticipante = cuentas.idParticipante " +
												 " AND (prestamos.estatus = 2 OR prestamos.estatus=1) " +
												 " AND prestamos.estadoDeRegistro = 1 " +
												 " AND prestamos.idCuenta = cuentas.idCuenta AND prestamos.ID_DESCRIPCION = ?";
    private final String QUERY_GET_IDCUENTA_PRESTAMO="SELECT DISTINCT (prestamos.idCuenta) " +
													  " FROM prestamos,cuentas,participantes WHERE " +
													  " prestamos.estatus = ? " +
													  " AND prestamos.estadoDeRegistro = 1 " +
													  " AND prestamos.idCuenta = cuentas.idCuenta " +
													  " AND cuentas.plan = ? " +
													  " AND cuentas.estadoDeRegistro = 1 " +
													  " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
													  " AND cuentas.idParticipante = participantes.idParticipante " +
													  " AND participantes.estadoDeRegistro = 1 " +
													  " AND participantes.idGrupo = ? ";
    private final String QUERY_GET_IDCUENTA_PRESTAMO_CON_IDREF="SELECT prestamos.idCuenta, prestamos.id, prestamos.tasa " +
													  " FROM prestamos,cuentas,participantes WHERE " +
													  " prestamos.estatus = ? " +
													  " AND prestamos.estadoDeRegistro = 1 " +
													  " AND prestamos.idCuenta = cuentas.idCuenta " +
													  " AND cuentas.plan = ? " +
													  " AND cuentas.estadoDeRegistro = 1 " +
													  " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
													  " AND cuentas.idParticipante = participantes.idParticipante " +
													  " AND participantes.estadoDeRegistro = 1 " +
													  " AND participantes.idGrupo = ? ";

private final String QUERY_GET_INFORMACION_PRESTAMO="SELECT prestamos.id, prestamos.idCuenta, prestamos.fecha " +
													  " FROM prestamos,cuentas,participantes WHERE " +
													  " prestamos.estadoDeRegistro = 1 " +
													  " AND prestamos.idCuenta = cuentas.idCuenta " +
                                                                                                          " AND prestamos.folio = ? " +
                                                                                                          " AND prestamos.monto = ? " +
                                                                                                          " AND prestamos.fecha >= ?  AND prestamos.fecha <=?" +
													  " AND cuentas.plan = ? " +
                                                                                                          " AND cuentas.idCuenta = ? " +
													  " AND cuentas.estadoDeRegistro = 1 " +
													  " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
													  " AND cuentas.idParticipante = participantes.idParticipante " +
													  " AND participantes.estadoDeRegistro = 1 " +
													  " AND participantes.idGrupo = ? ";
    
    private final String QUERY_GET_PRESTAMO="SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, prestamos.monto, prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, prestamos.estatus, prestamos.tipo, prestamos.id, prestamos.folio " +
											" FROM prestamos,cuentas,participantes WHERE " +
											" prestamos.estatus = ? "+
											" AND prestamos.estadoDeRegistro = 1 " +
											" AND prestamos.idCuenta = cuentas.idCuenta " +
											" AND cuentas.plan = ? " +
											" AND cuentas.estadoDeRegistro = 1 " +
											" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
											" AND cuentas.idParticipante = participantes.idParticipante " +
											" AND participantes.estadoDeRegistro = 1 " +
											" AND participantes.idGrupo = ? ";
    private final String QUERY_GET_PRESTAMO_CON_INFO_PARTICIPANTE="SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, prestamos.monto, prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, prestamos.estatus, prestamos.tipo,prestamos.tipoNomina,prestamos.fechaAplicacion,participantes.nombreParticipante,participantes.claveParticipante,participantes.idParticipante " +
											" FROM prestamos,cuentas,participantes WHERE " +
											" prestamos.estatus = ? "+
											" AND prestamos.estadoDeRegistro = 1 " +
											" AND prestamos.idCuenta = cuentas.idCuenta " +
											" AND cuentas.plan = ? " +
											" AND cuentas.estadoDeRegistro = 1 " +
											" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
											" AND cuentas.idParticipante = participantes.idParticipante " +
											" AND participantes.estadoDeRegistro = 1 " +
											" AND participantes.idGrupo = ? ";
    private final String QUERY_ACTUALIZA_PRESTAMO="UPDATE prestamos SET idCuenta= ?,fecha=? ,direccionCorreo=?,telefono=?,monto=?, " +
												  "tasa=?,comision=?,numeroDePagos=?,formaDeposito=?,estatus=?,tipo=?  WHERE idCuenta=? "+
												  "AND fecha =? ";

    private final String QUERY_NUM_PRESTAMOS_INTERNET="SELECT COUNT(prestamos.idCuenta) FROM prestamos,cuentas,participantes WHERE "+
														" prestamos.estatus = 1 AND prestamos.tipo = 3 " +
														" AND prestamos.idCuenta=cuentas.idCuenta " +
														" AND prestamos.estadoDeRegistro = 1 " +
														" AND participantes.idParticipante = cuentas.idParticipante " +
														" AND cuentas.estadoDeRegistro = 1 " +
														" AND participantes.idGrupo=? " +
														" AND participantes.estadoDeRegistro = 1 ";
    private final String QUERY_PRESTAMOS_SOLICITADOS="SELECT prestamos.idCuenta, prestamos.fecha, prestamos.DIRECCIONCORREO, prestamos.TELEFONO, prestamos.MONTO, "+
													" prestamos.TASA, prestamos.COMISION, prestamos.NUMERODEPAGOS, prestamos.FORMADEPOSITO, prestamos.ESTATUS, "+
													" prestamos.TIPO FROM prestamos,cuentas,participantes WHERE " +
													" prestamos.estatus = ? AND prestamos.estadoDeRegistro = 1 " +
													" AND prestamos.idCuenta = cuentas.idCuenta " +
													" AND cuentas.estadoDeRegistro = 1 " +
													" AND cuentas.plan = ?  AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
													" AND participantes.estadoDeRegistro = 1 " +
													" AND cuentas.idParticipante = participantes.idParticipante " +
													" AND participantes.idGrupo = ? ";
    
    private final String QUERY_FOLIO = "SELECT max(pr.folio) FROM participantes p, cuentas c, prestamos pr WHERE " +
                    " p.estadoderegistro = 1 AND " +
                    " p.idgrupo = ? AND " +
                    " p.idparticipante = c.idparticipante AND " +
                    " c.estadoderegistro = 1 AND " +
                    " c.idcuenta = pr.idcuenta AND " +
                    " pr.estadoderegistro = 1";
    
    private final String QUERY_ID_PRESTAMO = "SELECT id FROM prestamos WHERE " +
                    " idCuenta = ? " +
                    " AND fecha = ? " +
                    " AND monto = ? " +
                    " AND tasa = ? " +
                    " AND estadoDeRegistro = 1 ";
    
    public MbdPrestamos() {
        super();
    }

    public void insertarPrestamos(ObjPrestamo objPrestamo) throws SQLException,	NamingException {
        getConexion();
	ps=conn.prepareStatement(QUERY_INSERT_PRESTAMOS);

        try{
            ps.setInt(1,objPrestamo.getIdCuenta());
            ps.setLong(2,objPrestamo.getFecha());
            ps.setString(3,objPrestamo.getDireccionCorreo());
            ps.setString(4,objPrestamo.getTelefono());
            ps.setDouble(5,objPrestamo.getMonto());
            ps.setDouble(6,objPrestamo.getTasa());
            ps.setDouble(7,objPrestamo.getComision());
            ps.setInt(8,Integer.parseInt(objPrestamo.getNumeroDePagos()));
            ps.setString(9,objPrestamo.getFormaDeposito());
            ps.setInt(10,objPrestamo.getEstatus());
            ps.setInt(11,objPrestamo.getTipo());
            ps.setInt(12,1);
            ps.setInt(13,0); //Sin Folio Asignado por el momento
            ps.setInt(14,-1);
            ps.setInt(15, objPrestamo.getIdDescripcion());
            ps.executeUpdate();

	}catch(SQLException e){
            System.out.println("Error metodo:insertarPrestamos(ObjPrestamo objPrestamo)cause: " + e.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    public int insertarSolicitudPrestamos(ObjPrestamo objPrestamo, int idGrupo) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps=conn.prepareStatement(QUERY_INSERT_PRESTAMOS);
        int folio = 1, countFolio = 0;
        boolean insertCorrecto = false;
        
        try{

            rst = stmt.executeQuery("SELECT max(pr.folio) FROM participantes p, cuentas c, prestamos pr WHERE " +
                       " p.estadoderegistro = 1 AND " +
                       " p.idgrupo = " + idGrupo + " AND " +
                       " p.idparticipante = c.idparticipante AND " +
                       " c.estadoderegistro = 1 AND " +
                       " c.idcuenta = pr.idcuenta AND " +
                       " pr.estadoderegistro = 1");

            if(rst.next()){
                folio = rst.getInt(1) + 1;
            }

            ps.setInt(1,objPrestamo.getIdCuenta());
            ps.setLong(2,objPrestamo.getFecha());
            ps.setString(3,objPrestamo.getDireccionCorreo());
            ps.setString(4,objPrestamo.getTelefono());
            ps.setDouble(5,objPrestamo.getMonto());
            ps.setDouble(6,objPrestamo.getTasa());
            ps.setDouble(7,objPrestamo.getComision());
            ps.setInt(8,Integer.parseInt(objPrestamo.getNumeroDePagos()));
            ps.setString(9,objPrestamo.getFormaDeposito());
            ps.setInt(10,objPrestamo.getEstatus());
            ps.setInt(11,objPrestamo.getTipo());
            ps.setInt(12,1);
            ps.setInt(13,folio);
            ps.setInt(14,objPrestamo.getTipoNomina());
            ps.setInt(15, objPrestamo.getIdDescripcion());
            ps.executeUpdate();
            
	}catch (SQLException e){
            e.printStackTrace();
            System.out.println("Error metodo:insertarPrestamos(ObjPrestamo objPrestamo)cause: " + e.getMessage());
            Logger.getLogger(MbdPrestamos.class).error("idCuenta : " + objPrestamo.getIdCuenta() + " - idGrupo : " + idGrupo + " monto : " + objPrestamo.getMonto() + " :: " + e.getCause().getMessage());
            Logger.getLogger(MbdPrestamos.class).error("idCuenta : " + objPrestamo.getIdCuenta() + " - idGrupo : " + idGrupo + " monto : " + objPrestamo.getMonto() + " :: " + e.getMessage());
            return folio = 0;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return folio;
    }

    public void insertarSolicitudPrestamosComplemento(ObjPrestamoComplemento objPrestamoComplemento) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps=conn.prepareStatement(QUERY_INSERT_PRESTAMOS_COMPLEMENTO);
        
        try{

            ps.setInt(1,objPrestamoComplemento.getIdCuenta());
            ps.setLong(2,objPrestamoComplemento.getFecha());
            ps.setInt(3,objPrestamoComplemento.getId());
            ps.setDouble(4,objPrestamoComplemento.getPorNomina());
            ps.setDouble(5,objPrestamoComplemento.getPorLiquidacion());
            ps.setInt(6,objPrestamoComplemento.getNumPagosNomina());
            ps.executeUpdate();
            
	}catch (SQLException e){
            ps=conn.prepareStatement(QUERY_UPDATE_PRESTAMOS_COMPLEMENTO);
            ps.setDouble(1,objPrestamoComplemento.getPorNomina());
            ps.setDouble(2,objPrestamoComplemento.getPorLiquidacion());
            ps.setInt(3,objPrestamoComplemento.getNumPagosNomina());
            ps.setInt(4,objPrestamoComplemento.getId());
            ps.executeUpdate();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }
    
    public Vector obtenerReporteDePrestamos(int idGrupo, long fechaInicial, long fechaFinal, int tipo, String estatus, String patronDeClasificacion) throws NamingException, SQLException{

        Vector resultado = new Vector();
        getConexion();
        stmt = conn.createStatement();

        try{
            
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " p.passwordOriginal LIKE '" + patronDeClasificacion + "%' AND ";
            }

            rst = stmt.executeQuery("SELECT pr.fecha, pr.folio, p.claveparticipante, p.nombreparticipante, pr.monto, pr.formadeposito, pr.estatus, pr.numeroDePagos, pr.ID_DESCRIPCION, p.idParticipante, pr.id AS IDPRESTAMO FROM participantes p, cuentas c, prestamos pr WHERE " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.idparticipante = c.idparticipante AND " + consultaConClasificacion +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estadoderegistro = 1 AND " +
                                    " pr.tipo = " + tipo + " AND " +
                                    " pr.estatus IN(" + estatus + ") AND " +
                                    " pr.fecha>=" + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial) + " AND pr.fecha<=" + sis.neg.HerramientasFecha.obtenFinDia(fechaFinal));
            while(rst.next()){
                ObjReporteSolicitudesPrestamos orsp = new ObjReporteSolicitudesPrestamos();
                orsp.setFecha(rst.getLong("FECHA"));
                orsp.setFolio(rst.getInt("FOLIO"));
                orsp.setClaveParticipante(rst.getString("CLAVEPARTICIPANTE"));
                orsp.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                orsp.setMonto(rst.getDouble("MONTO"));
                orsp.setFormaDePago(rst.getString("FORMADEPOSITO"));
                if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.APROBADA){
                    orsp.setEstatus("Aprobada");
                }else if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.RECHAZADA){
                    orsp.setEstatus("Rechazada");
                }else if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.PENDIENTE){
                    orsp.setEstatus("Pendiente");
                }
                orsp.setNumeroDePagos(rst.getInt("NUMERODEPAGOS"));
                orsp.setIdParticipante(rst.getInt("IDPARTICIPANTE"));
                orsp.setIdPrestamo(rst.getInt("IDPRESTAMO"));
                orsp.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
                resultado.addElement(orsp);
            }
        }catch(Exception e){
            e.printStackTrace();
            System.out.println("Vector obtenerReporteDePrestamos(" + idGrupo + "," + fechaInicial + "," + fechaFinal + ")cause: " + e.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }
    
    public Vector obtenerReporteDePrestamosDetalle(int idGrupo, long fechaInicial, long fechaFinal, int tipo, String estatus, String patronDeClasificacion) throws NamingException, SQLException{

        Vector resultado = new Vector();
        getConexion();
        stmt = conn.createStatement();

        try{
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " p.passwordOriginal LIKE '" + patronDeClasificacion + "%' AND ";
            }
            
            

            rst = stmt.executeQuery("SELECT pr.fecha, pr.folio, p.claveparticipante, p.nombreparticipante, pr.monto, pr.formadeposito, pr.estatus, "
                    + "pr.numeroDePagos, p.idParticipante,ps.porNomina, ps.porLiquidacion, ps.numPagosNomina, pr.id AS IDPRESTAMO, pr.ID_DESCRIPCION "
                    + "FROM participantes p, cuentas c, prestamos pr, prestamosSegmentados ps WHERE " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.idparticipante = c.idparticipante AND " + consultaConClasificacion +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estadoderegistro = 1 AND " +
                                    " pr.tipo = " + tipo + " AND " +
                                    " pr.estatus IN(" + estatus + ") AND " +
                                    " pr.fecha>=" + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial) + " AND pr.fecha<=" + sis.neg.HerramientasFecha.obtenFinDia(fechaFinal) +
                                    " AND ps.idCuenta = pr.idCuenta AND ps.id = pr.id AND ps.estadoDeRegistro = 1");
            while(rst.next()){
                ObjReporteSolicitudesPrestamos orsp = new ObjReporteSolicitudesPrestamos();
                ObjPrestamoComplemento objPrestamoComplemento = new ObjPrestamoComplemento();
                
                orsp.setFecha(rst.getLong("FECHA"));
                orsp.setFolio(rst.getInt("FOLIO"));
                orsp.setClaveParticipante(rst.getString("CLAVEPARTICIPANTE"));
                orsp.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                orsp.setMonto(rst.getDouble("MONTO"));
                orsp.setFormaDePago(rst.getString("FORMADEPOSITO"));
                if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.APROBADA){
                    orsp.setEstatus("Aprobada");
                }else if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.RECHAZADA){
                    orsp.setEstatus("Rechazada");
                }else if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.PENDIENTE){
                    orsp.setEstatus("Pendiente");
                }
                orsp.setNumeroDePagos(rst.getInt("NUMERODEPAGOS"));
                orsp.setIdParticipante(rst.getInt("IDPARTICIPANTE"));
                orsp.setIdPrestamo(rst.getInt("IDPRESTAMO"));
                orsp.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
                
                objPrestamoComplemento.setPorNomina(rst.getDouble("porNomina"));
                objPrestamoComplemento.setPorLiquidacion(rst.getDouble("porLiquidacion"));
                objPrestamoComplemento.setNumPagosNomina(rst.getInt("numPagosNomina"));
                orsp.setObjPrestamoComplemento(objPrestamoComplemento);
                
                resultado.addElement(orsp);
            }
        }catch(Exception e){
            e.printStackTrace();
            System.out.println("Vector obtenerReporteDePrestamosDetalle(" + idGrupo + "," + fechaInicial + "," + fechaFinal + ")cause: " + e.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

    public Vector obtenerReporteDePrestamos(int idGrupo, long fechaInicial, long fechaFinal, int tipo, String estatus, ArrayList idparticipantes, String patronDeClasificacion) throws NamingException, SQLException{

        Vector resultado = new Vector();
        getConexion();
        stmt = conn.createStatement();

        try{
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " p.passwordOriginal LIKE '" + patronDeClasificacion + "%' AND ";
            }
            
            StringBuffer ids = (new StringBuffer(idparticipantes.toString()));
            StringBuffer idsSinCorchetes = new StringBuffer(ids.substring(1,ids.length()-1));
            rst = stmt.executeQuery("SELECT pr.fecha, pr.folio, p.claveparticipante, p.nombreparticipante, pr.monto, pr.formadeposito, pr.estatus, "
                    + "pr.numeroDePagos, pr.ID_DESCRIPCION, p.idParticipante, pr.id AS IDPRESTAMO FROM participantes p, cuentas c, prestamos pr WHERE " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.idParticipante IN ("+ idsSinCorchetes.toString() + ") AND " + consultaConClasificacion +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estadoderegistro = 1 AND " +
                                    " pr.tipo = " + tipo + " AND " +
                                    " pr.estatus IN(" + estatus + ") AND " +
                                    " pr.fecha>=" + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial) + " AND pr.fecha<=" + sis.neg.HerramientasFecha.obtenFinDia(fechaFinal));
            while(rst.next()){
                ObjReporteSolicitudesPrestamos orsp = new ObjReporteSolicitudesPrestamos();
                orsp.setFecha(rst.getLong("FECHA"));
                orsp.setFolio(rst.getInt("FOLIO"));
                orsp.setClaveParticipante(rst.getString("CLAVEPARTICIPANTE"));
                orsp.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                orsp.setMonto(rst.getDouble("MONTO"));
                orsp.setFormaDePago(rst.getString("FORMADEPOSITO"));
                if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.APROBADA){
                    orsp.setEstatus("Aprobada");
                }else if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.RECHAZADA){
                    orsp.setEstatus("Rechazada");
                }else if(rst.getInt("ESTATUS") == sis.neg.NegConstantes.SolicitudPrestamos.PENDIENTE){
                    orsp.setEstatus("Pendiente");
                }
                orsp.setNumeroDePagos(rst.getInt("NUMERODEPAGOS"));
                orsp.setIdParticipante(rst.getInt("IDPARTICIPANTE"));
                orsp.setIdPrestamo(rst.getInt("IDPRESTAMO"));
                orsp.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
                resultado.addElement(orsp);
            }
        }catch (Exception e){
            e.printStackTrace();
            System.out.println("Vector obtenerReporteDePrestamos(" + idGrupo + "," + fechaInicial + "," + fechaFinal + ")cause: " + e.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

    public Vector obtenerReporteDePrestamos2(int idGrupo, long fechaInicial, long fechaFinal, String plan, String patronDeClasificacion) throws NamingException, SQLException{

        Vector resultado = new Vector();
        Hashtable pagos = new Hashtable();
        Hashtable adeudos = new Hashtable();
        Hashtable intPrestamo = new Hashtable();
        int idCuentaAnterior = 0;
        int idCuenta = 0;
        ResultSet rst2 = null;
        Statement stmt2 = null;
        getConexion();

        try{

            stmt = conn.createStatement();
            stmt2 = conn.createStatement();

            String v_par93 = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 93);
            String segmentos = "00000";
            String v_order_params = "";
            
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " p.passwordOriginal LIKE '" + patronDeClasificacion + "%' AND ";
            }

            if(!v_par93.equals("No")){
                segmentos = v_par93.substring(2, 7);
                if(segmentos.charAt(0)=='1'){
                    v_order_params += "region, ";
                }
                if(segmentos.charAt(1)=='1'){
                    v_order_params += "sucursal, ";
                }
                if(segmentos.charAt(2)=='1'){
                    v_order_params += "nomina, ";
                }
                if(segmentos.charAt(3)=='1'){
                    v_order_params += "contrato, ";
                }
                if(segmentos.charAt(4)=='1'){
                    v_order_params += "participante, ";
                }
            }

            rst = stmt.executeQuery("SELECT sum(m.monto) AS monto, m.idcuenta, m.tipo from movimientos m WHERE m.idCuenta IN ( " +
                                    " SELECT pr.idCuenta FROM prestamos pr, cuentas c, participantes p WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +  consultaConClasificacion +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " c.estatus = 1 AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial) + " AND pr.fecha <= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaFinal) + " AND " +
                                    " pr.estadoderegistro = 1 AND " +
                                    " pr.estatus = 2 " +
                                    ") AND (m.tipo = 1018 OR m.tipo = 1007 OR m.tipo = 1008) AND m.estadoderegistro = 1 GROUP BY m.tipo,m.idCuenta");
            while(rst.next()){
                if(rst.getInt("TIPO") == 1007){
                    adeudos.put(rst.getString("IDCUENTA"), rst.getString("MONTO"));
                }else if (rst.getInt("TIPO") == 1018){
                    pagos.put(rst.getString("IDCUENTA"), rst.getString("MONTO"));
                }else if (rst.getInt("TIPO") == 1008){
                    intPrestamo.put(rst.getString("IDCUENTA"), rst.getString("MONTO"));
                }
            }

            rst = stmt.executeQuery("SELECT max(cuentas.idCuenta) idCuenta, " +
                " max(p.claveParticipante) claveparticipante, " +
                " max(p.nombreParticipante) nombreParticipante, " +
                " max(Decode(c.tipo, 1, c.descripcion, '-')) AS region, " +
                " max(Decode(c.tipo, 2, c.descripcion, '-')) AS sucursal, " +
                " max(Decode(c.tipo, 3, c.descripcion, '-')) AS nomina, " +
                " max(Decode(c.tipo, 4, c.descripcion, '-')) AS contrato, " +
                " max(Decode(c.tipo, 5, c.descripcion, '-')) AS participante, " +
                " max(Decode(c.tipo, 6, c.descripcion, '-')) AS puesto " +
                " FROM cuentas,participantes p,clasificacionparticipante c, movimientos m " +
                " WHERE " +
                " p.idGrupo = " + idGrupo + " AND cuentas.plan = " + plan +
                " AND p.estadoDeRegistro = 1 AND " + consultaConClasificacion +
                " p.idParticipante = cuentas.idParticipante " +
                " AND p.idParticipante = c.idparticipante(+) " +
                " AND c.estadoderegistro(+) = 1 " +
                " AND cuentas.estadoDeRegistro = 1 " +
                " AND cuentas.estatus = 1 " +
                " AND m.idcuenta = cuentas.idcuenta " +
                " AND m.estadoderegistro = 1 " +
                " AND m.tipo = 1007 " +
                " group by cuentas.idparticipante ORDER BY " + v_order_params + " nombreParticipante ASC");
            
            while(rst.next()){
                idCuenta = rst.getInt("IDCUENTA");
 
                rst2 = stmt2.executeQuery("SELECT pr.idCuenta, pr.fecha, pr.formaDeposito, pr.monto FROM prestamos pr WHERE " +
                                          " pr.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial) + " AND pr.fecha <= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaFinal) + " AND " +
                                          " pr.estadoderegistro = 1 AND " +
                                          " pr.estatus = 2 AND " +
                                          " pr.idCuenta = " + idCuenta);

                while(rst2.next()){

                    ObjReportePrestamosTotales opt = new ObjReportePrestamosTotales();
                    opt.setIdCuenta(idCuenta);
                    opt.setRegion(rst.getString("region"));
                    opt.setSucursal(rst.getString("sucursal"));
                    opt.setNomina(rst.getString("nomina"));
                    opt.setContrato(rst.getString("contrato"));
                    opt.setPuesto(rst.getString("puesto"));
                    opt.setIdentificador(rst.getString("CLAVEPARTICIPANTE"));
                    opt.setNombre(rst.getString("NOMBREPARTICIPANTE"));

                    opt.setFechaSolicitud(rst2.getLong("FECHA"));
                    opt.setFormaDePago(rst2.getString("FORMADEPOSITO"));
                    opt.setMontoPrestamo(rst2.getDouble("MONTO"));

                    opt.setFechaAplicacion(opt.getFechaSolicitud());


                //Esta seccion sirve para colocar los saldos para un participante
                if(opt.getIdCuenta() != idCuentaAnterior){
                    if(null != (String)pagos.get(""+opt.getIdCuenta())){
                        opt.setTotalPrepagos(Double.parseDouble((String)pagos.get(""+opt.getIdCuenta())));
                    }else{
                        opt.setTotalPrepagos(0);
                    }
                     if(null != (String)adeudos.get(""+opt.getIdCuenta())){
                        opt.setTotalPrestamos(Double.parseDouble((String)adeudos.get(""+opt.getIdCuenta())));
                     }else{
                        opt.setTotalPrestamos(0);
                     }
                    if(null != (String)intPrestamo.get(""+opt.getIdCuenta())){
                        opt.setTotalInteresPrestamos(Double.parseDouble((String)intPrestamo.get(""+opt.getIdCuenta())));
                     }else{
                        opt.setTotalInteresPrestamos(0);
                     }
                }else{
                     opt.setTotalPrepagos(0);
                     opt.setTotalPrestamos(0);
                     opt.setTotalInteresPrestamos(0);
                }
                idCuentaAnterior = opt.getIdCuenta();
                resultado.addElement(opt);
                }
            }
        }catch (Exception e){
            e.printStackTrace();
            System.out.println("Vector obtenerReporteDePrestamos2(" + idGrupo + "," + fechaInicial + "," + fechaFinal + ")cause: " + e.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
            returnConexion(conn,ps,rst2,stmt2);
	}
        return resultado;
    }

    public void insertarPrestamos(Vector prestamos) throws SQLException,NamingException {
        String datos = null;
	try{
            for(int i =0; i< prestamos.size();i++){
                datos = new String();
		ObjPrestamo op = (ObjPrestamo)prestamos.elementAt(i);
		datos += op.getIdCuenta() + "," + op.getFecha() + "," + op.getDireccionCorreo() + "," + op.getTelefono() + "," + op.getMonto() + "," + op.getTasa() + "," + op.getComision() + "," + op.getNumeroDePagos() + "," + op.getFormaDeposito() + "," + op.getEstatus() + "," + op.getTipo();
		insertarPrestamos(op);
            }
	}catch(SQLException e){
            System.out.println("Error en sql: " + datos );
	}
    }

    public double convierteTasa(double valor, String tipo){
        double resultado = 0.0;
	//"Semanal","Quincenal","Mensual","Anual"
	if(tipo.equals("Semanal")) resultado = Math.pow(1+valor,52.0)-1;
	else if(tipo.equals("Quincenal")) resultado = Math.pow(1+valor,26.0)-1;
	else if(tipo.equals("Mensual")) resultado = Math.pow(1+valor,12.0)-1;
        else if(tipo.equals("Bimestral")) resultado = Math.pow(1+valor,6.0)-1;
	else resultado = valor;
	return resultado;
    }

    private void insertaMovimiento(long fecha, int idCuenta, int idTipoMovimiento, double monto, double saldo) throws SQLException {

        ps=conn.prepareStatement(QUERY_INSERTA_MOVIMIENTO);
	ps.setLong(1,fecha);
	ps.setInt(2,idCuenta);
	ps.setInt(3,idTipoMovimiento);
	ps.setDouble(4,monto);
	ps.setDouble(5,saldo);
	ps.setInt(6,1);
        ps.setLong(7,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
	ps.executeUpdate();
    }

    public boolean verificaPrestamosParticipante(int idParticipante, long fecha, int estatus, String plan) throws SQLException, NamingException {
        getConexion();
	boolean resultado = false;
	int numeroRegistros = 0, j = 0;

	try{
            ps = conn.prepareStatement(QUERY_GET_PRESTAMOS_PARTICIPANTES);
            ps.setInt(1, idParticipante);
            ps.setInt(2, Integer.parseInt(plan));
            ps.setInt(3, estatus);
            rst = ps.executeQuery();

            if(rst.next()){
                numeroRegistros = rst.getInt(1);
            }

            long[] fechas = new long[numeroRegistros];
            ps = conn.prepareStatement(QUERY_GET_FECHA_PRESTAMOS);
            ps.setInt(1, idParticipante);
            ps.setInt(2, Integer.parseInt(plan));
            ps.setInt(3, estatus);
            rst = ps.executeQuery();

            while(rst.next()){
                fechas[j] = rst.getLong(1);
                j++;
            }

            for(int i=0; i<fechas.length; i++){
                if(fechas[i] == fecha){
                    resultado = true;
                }
            }
        }catch(SQLException e){
            System.out.println("Error metodo: verificaPrestamosParticipante(int idParticipante, long fecha, int estatus, String plan) cause:" + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    	return resultado;
    }

    public int obtieneNumeroPrestamosTipo(ObjParticipante objParticipante,int estatus, String plan) throws SQLException, NamingException {
        getConexion();
	int resultado = 0;

        try{
            ps=conn.prepareStatement(QUERY_GET_PRESTAMOS_PARTICIPANTES);
            ps.setInt(1, objParticipante.getIdParticipante());
            ps.setInt(2, Integer.parseInt(plan));
            ps.setInt(3, estatus);
            rst = ps.executeQuery();
            if(rst.next()){
                resultado = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error metodo : obtieneNumeroPrestamosTipo(ObjParticipante objParticipante,int estatus, String plan) cause:" + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }

    public int obtieneNumeroPrestamosCondedidosOEnEspera(ObjParticipante objParticipante, String plan) throws SQLException, NamingException {
        getConexion();
	int resultado = 0;
	try{
            ps=conn.prepareStatement(QUERY_ESTATUS_PRESTAMO);
            ps.setInt(1,objParticipante.getIdParticipante());
            ps.setInt(2,Integer.parseInt(plan));
            rst=ps.executeQuery();
            if(rst.next()){
                resultado = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error metodo:obtieneNumeroPrestamosCondedidos(ObjParticipante objParticipante, String plan)cuase: " + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }

    public int obtieneNumeroPrestamosCondedidosOEnEspera(ObjParticipante objParticipante, String plan, int idDescripcion) throws SQLException, NamingException {
        getConexion();
	int resultado = 0;
	try{
            ps=conn.prepareStatement(QUERY_ESTATUS_PRESTAMO_PORIDDESCRIPCION);
            ps.setInt(1,objParticipante.getIdParticipante());
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idDescripcion);
            rst=ps.executeQuery();
            if(rst.next()){
                resultado = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error metodo:obtieneNumeroPrestamosCondedidos(ObjParticipante objParticipante, String plan)cuase: " + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }

    
    public int obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(ObjParticipante objParticipante, String plan) throws SQLException, NamingException {
        getConexion();
	int resultado = 0;
	try{
            ps=conn.prepareStatement(QUERY_ESTATUS_PRESTAMO_ESPERA);
            ps.setInt(1,objParticipante.getIdParticipante());
            ps.setInt(2,Integer.parseInt(plan));
            rst=ps.executeQuery();
            if(rst.next()){
                resultado = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error metodo:obtieneNumeroPrestamosCondedidos(ObjParticipante objParticipante, String plan)cuase: " + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }
    //NUEVO METODO QUE SE OCUPARÁ PARA EL REQUERIMIENTO DE ICA EL CUÁL CONSULTA DE ESTATUS PAGO 1,2 O 5 (PENDIENTE,APROBADO O LIQUIDADO)
     public int obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado(ObjParticipante objParticipante, String plan) throws SQLException, NamingException {
        getConexion();
	int resultado = 0;
	try{
            ps=conn.prepareStatement(QUERY_ESTATUS_PRESTAMO_ESPERA_Y_LIQUIDADO);
            ps.setInt(1,objParticipante.getIdParticipante());
            ps.setInt(2,Integer.parseInt(plan));
            rst=ps.executeQuery();
            if(rst.next()){
                resultado = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error metodo:obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado(ObjParticipante objParticipante, String plan)cuase: " + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }
                                                         //  CUANDO ES TRUE LA VALIDACION DE ID DESCRIPCION TRUE
    public int obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(ObjParticipante objParticipante, String plan, int idDescripcion) throws SQLException, NamingException {
        getConexion();
	int resultado = 0;
	try{
            ps=conn.prepareStatement(QUERY_ESTATUS_PRESTAMO_ESPERA_PORIDDESCRIPCION);
            ps.setInt(1,objParticipante.getIdParticipante());
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3, idDescripcion);
            rst=ps.executeQuery();
            if(rst.next()){
                resultado = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error metodo:obtieneNumeroPrestamosCondedidos(ObjParticipante objParticipante, String plan)cuase: " + e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }

    public Vector listaPrestamosSolicitados(int idGrupo, int estatus, String plan) throws SQLException, NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            ps=conn.prepareStatement(QUERY_GET_IDCUENTA_PRESTAMO);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(rst.getInt(1));
                objPrestamo.setTasa(rst.getDouble(1));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitados(int idGrupo, int estatus, String plan)cause: " +e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return lista;
    }

    public Vector listaPrestamosSolicitadosConRef(int idGrupo, int estatus, String plan) throws SQLException,NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            ps=conn.prepareStatement(QUERY_GET_IDCUENTA_PRESTAMO_CON_IDREF);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(rst.getInt(1));
                objPrestamo.setIdPrestamo(rst.getInt(2));
                objPrestamo.setTasa(rst.getDouble(3));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitados(int idGrupo, int estatus, String plan)cause: " +e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    	return lista;
    }
    
    public ObjPrestamo obtenerInformacionPrestamo(int idGrupo, String plan, int folio, int idCuenta, double monto, long fecha) throws SQLException,NamingException {
        getConexion();
	ObjPrestamo objPrestamo = null;

	try{
            ps=conn.prepareStatement(QUERY_GET_INFORMACION_PRESTAMO);
            ps.setInt(1,folio);
            ps.setDouble(2, monto);
            ps.setLong(3, sis.neg.HerramientasFecha.obtenInicioDia(fecha));
            ps.setLong(4, sis.neg.HerramientasFecha.obtenFinDia(fecha));
            ps.setInt(5,Integer.parseInt(plan));
            ps.setInt(6,idCuenta);
            ps.setInt(7,idGrupo);
            rst=ps.executeQuery();
            if(rst.next()){
                objPrestamo = new ObjPrestamo();
                objPrestamo.setIdPrestamo(rst.getInt(1));
                objPrestamo.setIdCuenta(rst.getInt(2));
                objPrestamo.setFecha(rst.getLong(3));
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitados(int idGrupo, int estatus, String plan)cause: " +e.getMessage());
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    	return objPrestamo;
    }

    public Vector listaPrestamosSolicitadosParticipantes(int idGrupo, int estatus, String plan, String patronDeClasificacion) throws SQLException,NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " participantes.passwordOriginal LIKE '" + patronDeClasificacion + "%' AND ";
            }
            
            String consulta = "SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, "
                    + "prestamos.monto, prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, "
                    + "prestamos.estatus, prestamos.tipo, prestamos.id, prestamos.folio, prestamos.ID_DESCRIPCION " +
			" FROM prestamos,cuentas,participantes WHERE " +
			" prestamos.estatus = ? "+
			" AND prestamos.estadoDeRegistro = 1 " +
			" AND prestamos.idCuenta = cuentas.idCuenta " +
			" AND cuentas.plan = ? " +
			" AND cuentas.estadoDeRegistro = 1 " +
			" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
			" AND cuentas.idParticipante = participantes.idParticipante " +
			" AND participantes.estadoDeRegistro = 1 AND " + consultaConClasificacion +
			" participantes.idGrupo = ?";

            ps=conn.prepareStatement(consulta);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(rst.getInt(1));
		objPrestamo.setFecha(rst.getLong(2));
		objPrestamo.setDireccionCorreo(rst.getString(3));
		objPrestamo.setTelefono(rst.getString(4));
		objPrestamo.setMonto(rst.getDouble(5));
		objPrestamo.setTasa(rst.getDouble(6));
		objPrestamo.setComision(rst.getDouble(7));
		objPrestamo.setNumeroDePagos(rst.getString(8));
		objPrestamo.setFormaDeposito(rst.getString(9));
		objPrestamo.setEstatus(rst.getInt(10));
		objPrestamo.setTipo(rst.getInt(11));
                objPrestamo.setIdPrestamo(rst.getInt(12));
                objPrestamo.setFolio(rst.getInt("folio"));
                objPrestamo.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitadosParticipantes(int idGrupo, int estatus, String plan, String patronDeClasificacion) cause: "+e.getMessage() );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return lista;
    }

    public Vector listaPrestamosSolicitadosParticipantesN1(int idGrupo, int estatus, String plan, String patronDeClasificacion) throws SQLException,NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " participantes.passwordOriginal LIKE '" + patronDeClasificacion + "%' AND ";
            }
            
            String consulta = "SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, "
                    + "prestamos.monto, prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, "
                    + "prestamos.estatus, prestamos.tipo, prestamos.id, prestamos.folio, prestamos.ID_DESCRIPCION " +
			" FROM prestamos,cuentas,participantes WHERE " +
			" prestamos.estatus = ? "+
			" AND prestamos.estadoDeRegistro = 1 " +
			" AND prestamos.idCuenta = cuentas.idCuenta " +
			" AND prestamos.id not in (select idPrestamo from autorizacionprestamos) " +
			" AND cuentas.plan = ? " +
			" AND cuentas.estadoDeRegistro = 1 " +
			" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
			" AND cuentas.idParticipante = participantes.idParticipante " +
			" AND participantes.estadoDeRegistro = 1 AND " + consultaConClasificacion +
			" participantes.idGrupo = ?";

            ps=conn.prepareStatement(consulta);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(rst.getInt(1));
		objPrestamo.setFecha(rst.getLong(2));
		objPrestamo.setDireccionCorreo(rst.getString(3));
		objPrestamo.setTelefono(rst.getString(4));
		objPrestamo.setMonto(rst.getDouble(5));
		objPrestamo.setTasa(rst.getDouble(6));
		objPrestamo.setComision(rst.getDouble(7));
		objPrestamo.setNumeroDePagos(rst.getString(8));
		objPrestamo.setFormaDeposito(rst.getString(9));
		objPrestamo.setEstatus(rst.getInt(10));
		objPrestamo.setTipo(rst.getInt(11));
                objPrestamo.setIdPrestamo(rst.getInt(12));
                objPrestamo.setFolio(rst.getInt("folio"));
                objPrestamo.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitadosParticipantesN1(int idGrupo, int estatus, String plan, String patronDeClasificacion) cause: "+e.getMessage() );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return lista;
    }
    
    public Vector listaPrestamosSolicitadosParticipantesN2(int idGrupo, int estatus, String plan, String patronDeClasificacion) throws SQLException,
    NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " AND participantes.passwordOriginal LIKE '" + patronDeClasificacion + "%'  ";
            }
            
            String consulta ="SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, prestamos.monto, prestamos.tasa, " +
                                    " prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, prestamos.estatus, "
                                + "prestamos.tipo, prestamos.id, prestamos.folio, prestamos.ID_DESCRIPCION " +
                                    " FROM prestamos,cuentas,participantes, AUTORIZACIONPRESTAMOS " +
                                    " WHERE prestamos.estatus = ? " +
                                    " AND prestamos.estadoDeRegistro = 1 " +
                                    " AND prestamos.idCuenta = cuentas.idCuenta " +
                                    " AND cuentas.plan = ? " +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND AUTORIZACIONPRESTAMOS.ESTADODEREGISTRO=1 " +
                                    " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
                                    " AND cuentas.idParticipante = participantes.idParticipante " +
                                    " AND participantes.estadoDeRegistro = 1 " + consultaConClasificacion +
                                    " AND participantes.idGrupo = ? " +
                                    " AND prestamos.ID = AUTORIZACIONPRESTAMOS.IDPRESTAMO ORDER BY prestamos.ID DESC";
            
            ps=conn.prepareStatement(consulta);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(rst.getInt(1));
		objPrestamo.setFecha(rst.getLong(2));
		objPrestamo.setDireccionCorreo(rst.getString(3));
		objPrestamo.setTelefono(rst.getString(4));
		objPrestamo.setMonto(rst.getDouble(5));
		objPrestamo.setTasa(rst.getDouble(6));
		objPrestamo.setComision(rst.getDouble(7));
		objPrestamo.setNumeroDePagos(rst.getString(8));
		objPrestamo.setFormaDeposito(rst.getString(9));
		objPrestamo.setEstatus(rst.getInt(10));
		objPrestamo.setTipo(rst.getInt(11));
                objPrestamo.setIdPrestamo(rst.getInt(12));
                objPrestamo.setFolio(rst.getInt("folio"));
                objPrestamo.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitadosParticipantesN2(int idGrupo, int estatus, String plan, String patronDeClasificacion) cause: "+e.getMessage() );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return lista;
    }
    
    
    public Vector listaPrestamosSolicitadosParticipantesN3(int idGrupo, int estatus, String plan, String patronDeClasificacion) throws SQLException,
    NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " AND participantes.passwordOriginal LIKE '" + patronDeClasificacion + "%' ";
            }
            
            String consulta ="SELECT distinct prestamos.id, prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, "
                    + "prestamos.monto, prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, "
                    + "prestamos.estatus, prestamos.tipo, prestamos.folio, prestamos.ID_DESCRIPCION " +
                        " FROM prestamos,cuentas,participantes " +
                        " WHERE prestamos.estatus = ? " +
                        " AND prestamos.estadoDeRegistro = 1 " +
                        " AND prestamos.idCuenta = cuentas.idCuenta " +
                        " AND cuentas.plan = ? " +
                        " AND cuentas.estadoDeRegistro = 1 " +
                        " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
                        " AND cuentas.idParticipante = participantes.idParticipante " +
                        " AND participantes.estadoDeRegistro = 1 " + consultaConClasificacion +
                        " AND participantes.idGrupo = ? " +
                        " AND prestamos.ID IN (select IDPRESTAMO from AUTORIZACIONPRESTAMOS where ESTATUSPRESTAMO_N2=1 and ESTATUSPRESTAMO_N3=0 and ESTADODEREGISTRO=1) " +
                        " ORDER BY prestamos.ID DESC";
            
            ps=conn.prepareStatement(consulta);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
                objPrestamo.setIdPrestamo(rst.getInt(1));
                objPrestamo.setIdCuenta(rst.getInt(2));
		objPrestamo.setFecha(rst.getLong(3));
		objPrestamo.setDireccionCorreo(rst.getString(4));
		objPrestamo.setTelefono(rst.getString(5));
		objPrestamo.setMonto(rst.getDouble(6));
		objPrestamo.setTasa(rst.getDouble(7 ));
		objPrestamo.setComision(rst.getDouble(8));
		objPrestamo.setNumeroDePagos(rst.getString(9));
		objPrestamo.setFormaDeposito(rst.getString(10));
		objPrestamo.setEstatus(rst.getInt(11));
		objPrestamo.setTipo(rst.getInt(12));               
                objPrestamo.setFolio(rst.getInt("folio"));
                objPrestamo.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitadosParticipantesN3(int idGrupo, int estatus, String plan, String patronDeClasificacion) cause: "+e.getMessage() );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return lista;
    }
    
    

    public Vector listaPrestamosSolicitadosParticipantesConInfo(int idGrupo, int estatus, String plan, String patronDeClasificacion) throws SQLException,NamingException {
        getConexion();
	Vector lista = new Vector();
	ObjPrestamoInfParticipante objPrestamo = null;
        
        String consultaConClasificacion = "";
            
        if(null != patronDeClasificacion){
            consultaConClasificacion = " AND participantes.passwordOriginal LIKE '" + patronDeClasificacion + "%' ";
        }

	try{
            String consulta = "SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, prestamos.monto, "
                    + "prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, prestamos.estatus, prestamos.tipo,"
                    + "prestamos.tipoNomina,prestamos.fechaAplicacion,participantes.nombreParticipante,participantes.claveParticipante,"
                    + "participantes.idParticipante, prestamos.folio, prestamos.ID_DESCRIPCION " +
			" FROM prestamos,cuentas,participantes WHERE " +
			" prestamos.estatus = ? "+
			" AND prestamos.estadoDeRegistro = 1 " +
			" AND prestamos.idCuenta = cuentas.idCuenta " +
			" AND cuentas.plan = ? " +
			" AND cuentas.estadoDeRegistro = 1 " +
			" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
			" AND cuentas.idParticipante = participantes.idParticipante " + consultaConClasificacion +
			" AND participantes.estadoDeRegistro = 1 " +
			" AND participantes.idGrupo = ? ";
            
            ps=conn.prepareStatement(consulta);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamoInfParticipante();
		objPrestamo.setIdCuenta(rst.getInt(1));
		objPrestamo.setFecha(rst.getLong(2));
		objPrestamo.setDireccionCorreo(rst.getString(3));
		objPrestamo.setTelefono(rst.getString(4));
		objPrestamo.setMonto(rst.getDouble(5));
		objPrestamo.setTasa(rst.getDouble(6));
		objPrestamo.setComision(rst.getDouble(7));
		objPrestamo.setNumeroDePagos(rst.getString(8));
		objPrestamo.setFormaDeposito(rst.getString(9));
		objPrestamo.setEstatus(rst.getInt(10));
		objPrestamo.setTipo(rst.getInt(11));
                objPrestamo.setTipoNomina(rst.getInt(12));
                objPrestamo.setFechaSolicitud(rst.getLong(13));
                objPrestamo.setNombreParticipante(rst.getString(14));
                objPrestamo.setClaveParticipante(rst.getString(15));
                objPrestamo.setIdParticipante(rst.getString(16));
                objPrestamo.setFolio(rst.getInt("folio"));
                objPrestamo.setIdDescripcion(rst.getInt("ID_DESCRIPCION"));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:listaPrestamosSolicitadosParticipantes(int idGrupo, int estatus, String plan) cause: "+e.getMessage() );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return lista;
    }

    public void actualizarPrestamo(ObjPrestamo objPrestamo) throws SQLException,NamingException {
        getConexion();
	try{
            ps=conn.prepareStatement(QUERY_ACTUALIZA_PRESTAMO);
            ps.setInt(1,objPrestamo.getIdCuenta());
            ps.setLong(2,objPrestamo.getFecha());
            ps.setString(3,objPrestamo.getDireccionCorreo());
            ps.setString(4,objPrestamo.getTelefono());
            ps.setDouble(5,objPrestamo.getMonto());
            ps.setDouble(6,objPrestamo.getTasa());
            ps.setDouble(7, objPrestamo.getComision());
            ps.setInt(8,Integer.parseInt(objPrestamo.getNumeroDePagos()));
            ps.setString(9,objPrestamo.getFormaDeposito());
            ps.setInt(10,objPrestamo.getEstatus());
            ps.setInt(11,objPrestamo.getTipo());
            ps.setInt(12,objPrestamo.getIdCuenta());
            ps.setLong(13,objPrestamo.getFecha());
            ps.executeUpdate();
	}catch(SQLException e){
            System.out.println("Error en metodo:actualizarPrestamo(ObjPrestamo objPrestamo)cause: "+e.getMessage() );
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    public int numeroPrestmosEnInternet(int idGrupo) throws SQLException,NamingException {
        getConexion();
	int numero = 0;

	try{
            //Conexion de la base de datos
            ps=conn.prepareStatement(QUERY_NUM_PRESTAMOS_INTERNET);
            ps.setInt(1,idGrupo);
            rst=ps.executeQuery();
            if(rst.next()){
                numero = rst.getInt(1);
            }
	}catch(SQLException e){
            System.out.println("Error en metodo:numeroPrestmosEnInternet(int idGrupo) cause: "+e.getMessage() );
            throw new SQLException("\nMet BD: " + consultaSQL + "\nError en la instruccion de consulta de SQL para la Base de Datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return numero;
    }

    public void modificarPrestamos(int idCuenta, double tasa,long fecha) throws SQLException, NamingException {
        getConexion();

        ps=conn.prepareStatement(QUERY_MODIFIICA_PRESTAMO);
	ps.setDouble(1,tasa);
	ps.setInt(2,idCuenta);
	ps.setLong(3,fecha);
	try{
            ps.executeUpdate();
	}catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    public void eliminarPrestamo(int idCuenta) throws SQLException, NamingException {
        getConexion();
	ps=conn.prepareStatement(QUERY_ELIMINA_PRESTAMO);
	ps.setInt(1,idCuenta);
	try{
            ps.executeUpdate();
	}catch(Exception e){
            System.out.println("void eliminarPrestamo(" + idCuenta + ")");
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    /**********************20/06/07*************************/
    public Vector listaObjPrestamosSolicitados(int idGrupo, int estatus, String plan) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();

	Vector lista = new Vector();
	ObjPrestamo objPrestamo = null;

	try{
            ps=conn.prepareStatement(QUERY_PRESTAMOS_SOLICITADOS);
            ps.setInt(1,estatus);
            ps.setInt(2,Integer.parseInt(plan));
            ps.setInt(3,idGrupo);
            rst=ps.executeQuery();
            while(rst.next()){
                objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(rst.getInt(1));
		objPrestamo.setFecha(rst.getLong(2));
		objPrestamo.setDireccionCorreo(rst.getString(3));
		objPrestamo.setTelefono(rst.getString(4));
		objPrestamo.setMonto(rst.getDouble(5));
		objPrestamo.setTasa(rst.getDouble(6));
		objPrestamo.setComision(rst.getDouble(7));
		objPrestamo.setNumeroDePagos(rst.getString(8));
		objPrestamo.setFormaDeposito(rst.getString(9));
		objPrestamo.setEstatus(rst.getInt(10));
		objPrestamo.setTipo(rst.getInt(11));
		lista.add(objPrestamo);
            }
	}catch(SQLException e){
            System.out.println("Error en sql: " );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return lista;
    }

    /**********************20/06/07*************************/
    public void enviarMail(String host, String from, String to, String cco, String subject, String message, String cc) throws Exception {
        try{
            InitialContext ic = new InitialContext();
            Session session = (Session) ic.lookup("pluriOneMail");
            session.setDebug(true);

            Message msg = new MimeMessage(session);
            msg.setFrom();

            //TO
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
            //CC
            if(cc.length()>1){
                msg.setRecipients(Message.RecipientType.CC, InternetAddress.parse(cc, false));
            }
            //CCO
            //msg.setRecipients(Message.RecipientType.BCC, InternetAddress.parse(cco, false));

            msg.setSubject(subject);
            msg.setSentDate(new java.util.Date());
            // Content is stored in a MIME multi-part message
            // with one body part
            MimeBodyPart mbp = new MimeBodyPart();
            mbp.setContent(message,"text/html");
            Multipart mp = new MimeMultipart();
            mp.addBodyPart(mbp);
            msg.setContent(mp);

            Transport.send(msg);
	}catch(Exception e){
            e.printStackTrace();
            throw e;
	}
    }
    
    public void enviarMail(String host, String from, String to, String cco, String subject, String message, String cc,String nombreArchivoConRuta,String nombreArchivoVisualizacion) throws Exception {
        try{
            InitialContext ic = new InitialContext();
            Session session = (Session) ic.lookup("pluriOneMail");
            session.setDebug(true);

            Message msg = new MimeMessage(session);
            msg.setFrom();

            //TO
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
            //CC
            if(cc.length()>1){
                msg.setRecipients(Message.RecipientType.CC, InternetAddress.parse(cc, false));
            }
            //CCO
            //msg.setRecipients(Message.RecipientType.BCC, InternetAddress.parse(cco, false));

            msg.setSubject(subject);
            msg.setSentDate(new java.util.Date());
            // Content is stored in a MIME multi-part message
            // with one body part
            
            MimeMultipart multiParte = new MimeMultipart();
            
            MimeBodyPart mbp = new MimeBodyPart();
            mbp.setContent(message,"text/html");
            Multipart mp = new MimeMultipart();
            
            BodyPart adjunto = new MimeBodyPart();
            adjunto.setDataHandler(new DataHandler(new FileDataSource(nombreArchivoConRuta)));
            adjunto.setFileName(nombreArchivoVisualizacion);
            
            multiParte.addBodyPart(mbp);
            multiParte.addBodyPart(adjunto);

            msg.setContent(multiParte);

            Transport.send(msg);
	}catch(Exception e){
            e.printStackTrace();
            throw e;
	}
    }    
    
    public void enviarMail(String host, String from, String to, String cco, String subject, String message, String cc,String nombreArchivoConRuta,String nombreArchivoVisualizacion,String nombreArchivoConRuta2,String nombreArchivoVisualizacion2) throws Exception {
        try{
            InitialContext ic = new InitialContext();
            Session session = (Session) ic.lookup("pluriOneMail");
            session.setDebug(true);

            Message msg = new MimeMessage(session);
            msg.setFrom();

            //TO
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
            //CC
            if(cc.length()>1){
                msg.setRecipients(Message.RecipientType.CC, InternetAddress.parse(cc, false));
            }
            //CCO
            //msg.setRecipients(Message.RecipientType.BCC, InternetAddress.parse(cco, false));

            msg.setSubject(subject);
            msg.setSentDate(new java.util.Date());
            // Content is stored in a MIME multi-part message
            // with one body part
            
            MimeMultipart multiParte = new MimeMultipart();
            
            MimeBodyPart mbp = new MimeBodyPart();
            mbp.setContent(message,"text/html");
            Multipart mp = new MimeMultipart();
            
            BodyPart adjunto = new MimeBodyPart();
            adjunto.setDataHandler(new DataHandler(new FileDataSource(nombreArchivoConRuta)));
            adjunto.setFileName(nombreArchivoVisualizacion);
            
            BodyPart adjunto2 = new MimeBodyPart();
            adjunto2.setDataHandler(new DataHandler(new FileDataSource(nombreArchivoConRuta2)));
            adjunto2.setFileName(nombreArchivoVisualizacion2);
            
            multiParte.addBodyPart(mbp);
            multiParte.addBodyPart(adjunto);
            multiParte.addBodyPart(adjunto2);

            msg.setContent(multiParte);

            Transport.send(msg);
	}catch(Exception e){
            e.printStackTrace();
            throw e;
	}
    }

    
    public void enviarMailLocal(String host, String from, String to, String cco, String subject, String message, String cc,String nombreArchivoConRuta,String nombreArchivoVisualizacion) throws Exception {
        try{
            java.util.Properties props = new java.util.Properties();
            props.put("mail.smtp.host", "smtp.7i.com.mx");
            props.put("mail.smtp.port", "35");
            props.put("mail.smtp.auth", "true");
            Session session = Session.getInstance(props, null);

            /*InitialContext ic = new InitialContext();
            Session session = (Session) ic.lookup("pluriOneMail");
            session.setDebug(true);*/
            
            Message msg = new MimeMessage(session);
            msg.setFrom();

            //TO
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
            //CC
            if(cc.length()>1){
                msg.setRecipients(Message.RecipientType.CC, InternetAddress.parse(cc, false));
            }
            //CCO
            //msg.setRecipients(Message.RecipientType.BCC, InternetAddress.parse(cco, false));

            msg.setSubject(subject);
            msg.setSentDate(new java.util.Date());
            // Content is stored in a MIME multi-part message
            // with one body part
            
            MimeMultipart multiParte = new MimeMultipart();
            
            MimeBodyPart mbp = new MimeBodyPart();
            mbp.setContent(message,"text/html");
            Multipart mp = new MimeMultipart();
            
            BodyPart adjunto = new MimeBodyPart();
            adjunto.setDataHandler(new DataHandler(new FileDataSource(nombreArchivoConRuta)));
            adjunto.setFileName(nombreArchivoVisualizacion);
            
            multiParte.addBodyPart(mbp);
            multiParte.addBodyPart(adjunto);

            msg.setContent(multiParte);
            //Transport.send(msg);
            
            Transport tr = session.getTransport("smtp");
            tr.connect("smtp.7i.com.mx", 35, "servicio@7i.com.mx", "s3rv7ic10");
            msg.saveChanges();
            tr.sendMessage(msg, msg.getAllRecipients());
            tr.close();
	}catch(Exception e){
            e.printStackTrace();
            throw e;
	}
    }

    public void enviarMailLocal(String host, String from, String to, String cco, String subject, String message, String cc,String nombreArchivoConRuta,String nombreArchivoVisualizacion,String nombreArchivoConRuta2,String nombreArchivoVisualizacion2) throws Exception {
        try{
            java.util.Properties props = new java.util.Properties();
            props.put("mail.smtp.host", "smtp.7i.com.mx");
            props.put("mail.smtp.port", "35");
            props.put("mail.smtp.auth", "true");
            Session session = Session.getInstance(props, null);

            /*InitialContext ic = new InitialContext();
            Session session = (Session) ic.lookup("pluriOneMail");
            session.setDebug(true);*/
            
            Message msg = new MimeMessage(session);
            msg.setFrom();

            //TO
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
            //CC
            if(cc.length()>1){
                msg.setRecipients(Message.RecipientType.CC, InternetAddress.parse(cc, false));
            }
            //CCO
            //msg.setRecipients(Message.RecipientType.BCC, InternetAddress.parse(cco, false));

            msg.setSubject(subject);
            msg.setSentDate(new java.util.Date());
            // Content is stored in a MIME multi-part message
            // with one body part
            
            MimeMultipart multiParte = new MimeMultipart();
            
            MimeBodyPart mbp = new MimeBodyPart();
            mbp.setContent(message,"text/html");
            Multipart mp = new MimeMultipart();
            
            BodyPart adjunto = new MimeBodyPart();
            adjunto.setDataHandler(new DataHandler(new FileDataSource(nombreArchivoConRuta)));
            adjunto.setFileName(nombreArchivoVisualizacion);
            
            BodyPart adjunto2 = new MimeBodyPart();
            adjunto2.setDataHandler(new DataHandler(new FileDataSource(nombreArchivoConRuta2)));
            adjunto2.setFileName(nombreArchivoVisualizacion2);
            
            multiParte.addBodyPart(mbp);
            multiParte.addBodyPart(adjunto);
            multiParte.addBodyPart(adjunto2);

            msg.setContent(multiParte);
            //Transport.send(msg);
            
            Transport tr = session.getTransport("smtp");
            tr.connect("smtp.7i.com.mx", 35, "servicio@7i.com.mx", "s3rv7ic10");
            msg.saveChanges();
            tr.sendMessage(msg, msg.getAllRecipients());
            tr.close();
	}catch(Exception e){
            e.printStackTrace();
            throw e;
	}
    }
    

    public void insertarPrestamosEnMovimientos(Vector prestamos, int idGrupo,long fecha,String plan) throws SQLException, NamingException, NumberFormatException, RemoteException,Exception {

	double interesPrestamo = 0.0;

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

	String periodicidad = (String)parametros.get("5");
	String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;
	double interesAnualizado = 0,tasaAnualizada = 0, tasaPeriodo = 0, anualidad = 0,totalInteresesPrestamo=0,totalInteresesPrestamo2=0;
	int tipoPrestamo = 0, tipoIntPrestamo = 0, tipoComision = 0, tipoMovTransito = 0, tipoMovPremioAlAhorro = 0;

	getConexion();
	stmt = conn.createStatement();
        ps=conn.prepareStatement(QUERY_INSERTA_MOVIMIENTO_OPTIMIZADO);
        
        
	String periodic = (String)parametros.get("69");
	double valorTasa = convierteTasa((Double.parseDouble((String) parametros.get("8")) / 100),periodic);
        double tasa = (Double.parseDouble((String) parametros.get("8")) / 100);

        String modoCalculoDias = (String)parametros.get("182");
        double tasaDiaria = 0;
        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));
        double tasaParametro = Double.parseDouble((String)parametros.get("8"));

        sis.ejb.EjbInteresesRemote eir = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
        sis.ejb.EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbCuentasRemote ejbCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
        
        tasaDiaria = eir.obtenerTasaDiaria((String)parametros.get("69"), tasaParametro, diasPorAnio);

	try{
            if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
                Hashtable saldosParticipantes = null;
                saldosParticipantes = ejbMovimientos.obtieneSaldosCuentasFA_2(fecha, idGrupo, plan,null);

		tipoPrestamo = 1007;
		tipoIntPrestamo = 1008;
		tipoComision = 1009;
		tipoMovTransito = 1011;
		tipoMovPremioAlAhorro = 1025;
                
                if("Tasa variable por anticipado".equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
                    interesAnualizado = eir.traerUltimoMontoIntereses(idGrupo, plan);
                }

		for(int i=0; i< prestamos.size();i++){
                    double interesPrestamoIndividual = 0;
                    ObjPrestamo objPrestamo = (ObjPrestamo)prestamos.elementAt(i);

                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"insolutos")||HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")) {
                        //System.out.println("objPrestamo.getIdPrestamo(): " + objPrestamo.getIdPrestamo());
                        insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoPrestamo,objPrestamo.getMonto(), objPrestamo.getIdPrestamo() );

                        //VERIFICA MODO INICIAL
                        if(modoCalculoDias.equals("0")){
                            if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija")){
                                if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija por préstamo")){

                                    tasaDiaria = eir.obtenerTasaDiaria((String)parametros.get("69"), objPrestamo.getTasa(), diasPorAnio);
                                    interesPrestamoIndividual = objPrestamo.getMonto() * tasaDiaria;

                                }else{
                                    interesPrestamoIndividual = objPrestamo.getMonto() * tasaDiaria;
                                }
                            }else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                                double interesTotalAnualizado = interesAnualizado + (Double.parseDouble((String)parametros.get("8"))/100);
                                tasaDiaria = interesTotalAnualizado / diasPorAnio;
                                interesPrestamoIndividual =objPrestamo.getMonto() * tasaDiaria;
                            }
                            if(interesPrestamoIndividual>0){
                                insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), 1008,interesPrestamoIndividual, objPrestamo.getIdPrestamo() );
                                totalInteresesPrestamo2 += interesPrestamoIndividual;
                            }
                        }
                    }else{
                        if("Tasa variable por anticipado".equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
                            //System.out.println("V: interesAnualizado: " + interesAnualizado);
                            tasaAnualizada = interesAnualizado + valorTasa;
                            //System.out.println("V: tasaAnualizada: " + tasaAnualizada);
                            tasaPeriodo = Math.pow(1 + tasaAnualizada, 1 / NegPrestamos.numeroPeriodos(periodicidad)) - 1;
                            //System.out.println("V: tasaPeriodo: " + tasaPeriodo);
                            anualidad = (1 - Math.pow(1 + tasaPeriodo, -Integer.parseInt(objPrestamo.getNumeroDePagos()))) / tasaPeriodo;
                            //System.out.println("V: anualidad: " + anualidad);
                            if(Double.isNaN(anualidad)){
                                interesPrestamo = 0;
                            }else if (anualidad > 0){
                                interesPrestamo = (objPrestamo.getMonto() + objPrestamo.getComision()) * (1 - anualidad / Integer.parseInt(objPrestamo.getNumeroDePagos())) * (Integer.parseInt(objPrestamo.getNumeroDePagos()) / anualidad);
                            }else{
                                interesPrestamo = 0;
                            }
			}else if("Tasa fija por anticipado".equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Tasa fija por préstamo por anticipado".equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
                            if("Tasa fija por anticipado".equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
                                interesPrestamo = tasa * objPrestamo.getMonto();
                                //System.out.println("1");
				if("Interes Diferente por Prestamo".equals((String) parametros.get("49"))){
                                    interesPrestamo = (objPrestamo.getTasa() / 100) * objPrestamo.getMonto();
                                    //System.out.println("2");
				}
                            }else{
                                interesPrestamo = (objPrestamo.getTasa() / 100) * objPrestamo.getMonto();
                                //System.out.println("3");
                            }
			}else if("Monto por préstamo por anticipado".equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
                            interesPrestamo = objPrestamo.getTasa();
			}
                        
                        
                        //Condición: si se quitará el monto del interés / comisión al monto inicial por anticipado
                        if(((String)(parametros.get("27"))).equals("Si") && ((String)(parametros.get("26"))).equals("Si")){
                            insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoPrestamo, objPrestamo.getMonto() - interesPrestamo - objPrestamo.getComision(), objPrestamo.getIdPrestamo() );  
                        }
                        else if(((String)(parametros.get("27"))).equals("Si") && ((String)(parametros.get("26"))).equals("No")){
                            insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoPrestamo, objPrestamo.getMonto() - interesPrestamo, objPrestamo.getIdPrestamo() );  
                        }
                        else if(((String)(parametros.get("27"))).equals("No") && ((String)(parametros.get("26"))).equals("Si")){
                            insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoPrestamo, objPrestamo.getMonto() - objPrestamo.getComision(), objPrestamo.getIdPrestamo() );  
                        }
                        else {
                            insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoPrestamo, objPrestamo.getMonto(), objPrestamo.getIdPrestamo() );  
                        }
                        
//                        insertaMovimiento(stmt, fecha, objPrestamo.getIdCuenta(), tipoPrestamo, objPrestamo.getMonto() - interesPrestamo, objPrestamo.getIdPrestamo() );
			insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoIntPrestamo, interesPrestamo, objPrestamo.getIdPrestamo());
                    }
                    if(objPrestamo.getComision() > 0){
                        insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoComision,objPrestamo.getComision(), 0);
                    }
                    //System.out.println("saldoPrestamos: " + saldoPrestamos);
                     //Condición (movimiento en tránsito): si se quitará el monto del interés / comisión al monto inicial por anticipado
                     if(((String)(parametros.get("27"))).equals("Si") && ((String)(parametros.get("26"))).equals("Si")){
                         insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoMovTransito, objPrestamo.getMonto() - interesPrestamo - objPrestamo.getComision(), 0);  
                     }
                     else if(((String)(parametros.get("27"))).equals("Si") && ((String)(parametros.get("26"))).equals("No")){
                         insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoMovTransito, objPrestamo.getMonto() - interesPrestamo, 0);  
                     }
                     else if(((String)(parametros.get("27"))).equals("No") && ((String)(parametros.get("26"))).equals("Si")){
                         insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoMovTransito, objPrestamo.getMonto() - objPrestamo.getComision(), 0);  
                     }
                     else {
                         insertaMovimientoOptimizado(ps, fecha, objPrestamo.getIdCuenta(), tipoMovTransito, objPrestamo.getMonto(), 0);  
                     }
                    totalInteresesPrestamo += interesPrestamo;
                    
                    //Como se inserta más de un préstamo por participante es necesario ponerle fechas diferentes.
                    fecha=fecha+1;
		}

                if(!HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"insolutos")||HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")){
                    
                    Hashtable saldosCuentas = ejbMovimientos.obtieneSaldosCuentasFA(fecha,idGrupo,plan,null);
                    
                    Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
                    double saldoTotalCuentasSinPrestamo = ((Double)saldosCuentas.get("saldoTotalCuentasSinPrestamo")).doubleValue();

                    double porcentaje = Double.parseDouble((String) parametros.get("84"))/100;
                    double restoParaRepartirPAh=porcentaje*totalInteresesPrestamo;
                    
                    totalInteresesPrestamo=(1-porcentaje)*totalInteresesPrestamo;
                    
                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                        if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                            ejbCuentas.insertarMovimientoCuentaEmpresa(idGrupo,5,restoParaRepartirPAh,"Premio al Ahorro. Parametro se reparte al final del fondo.",fecha);
			}else{
                            //Repartir de manera proporcional a los participantes que no han pedido prestamo
                            for(int i = 0; i<cuentasPositivas.size(); i++){
                                ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasPositivas.elementAt(i);
				if(osmfa.prestamo == 0){
                                    double totalInteresParaRepartirPAh = restoParaRepartirPAh * osmfa.getSaldo() / (saldoTotalCuentasSinPrestamo);
                                    if(totalInteresParaRepartirPAh != 0.0){
                                        insertaMovimientoOptimizado(ps, fecha,osmfa.identificador,tipoMovPremioAlAhorro,totalInteresParaRepartirPAh,0);
                                    }
				}
                            }
			}
                    }
                    if(((String) parametros.get("86")).equals("Si")){
                        //System.out.println("totalInteresesPrestamo: " + totalInteresesPrestamo);
			reparteInteresDePrestamosFA(totalInteresesPrestamo,fecha,idGrupo,plan,saldosParticipantes);
                    }
                }
                if(modoCalculoDias.equals("0")){
                    reparteInteresDePrestamosFA(totalInteresesPrestamo2,fecha+1,idGrupo,plan,saldosParticipantes);
                }
            }
	}catch(SQLException e){
            System.out.println("Error en MbdPrestamos.insertarPrestamosEnMovimientos : " + e.getMessage());
            e.printStackTrace();
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    public void reparteInteresDePrestamosFA(double totalInteresesPrestamo,long fecha, int idGrupo, String plan, Hashtable saldosParticipantes) throws SQLException, NamingException, RemoteException {

        double valorInteresPrestamo = 0.0;
	/*double saldoIntPrestamos = 0.0;*/
	//Vector identificadoresDeCuentas = new Vector();
	//identificadoresDeCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos(idGrupo,plan);
	/*double acumulados = 0.0;*/
	int tipoMovIntRecPrestamo = 1022;
        
        sis.ejb.EjbCuentasRemote ejbCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

        try{
            getConexion();
            stmt = conn.createStatement();
            ps=conn.prepareStatement(QUERY_INSERTA_MOVIMIENTO_OPTIMIZADO);

            Vector cuentasPositivas = (Vector) saldosParticipantes.get("cuentasPositivas");
            double saldoTotalCuentasPositivas = ((Double)saldosParticipantes.get("saldoTotalCuentasPositivas")).doubleValue();
            double saldoAcumuladoSoloAportaciones = ((Double)saldosParticipantes.get("saldoAcumuladoSoloAportaciones")).doubleValue();
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            /*Se separa una sección de los intereses Recibidos por préstamos para el Fondo de Contingencia*/
            double interesesParaFondoDeContingencia = 0;
            if(Double.parseDouble((String)parametros.get("152")) > 0 ){
                interesesParaFondoDeContingencia = totalInteresesPrestamo * (Double.parseDouble((String)parametros.get("152"))/100.00) ;
                totalInteresesPrestamo -= interesesParaFondoDeContingencia;
                ejbCuentas.insertarMovimientoCuentaEmpresa(idGrupo, 4, interesesParaFondoDeContingencia, "De Intereses recibidos por préstamos", fecha);
            }

            if(((String) parametros.get("72")).equals("Si")){
                ejbCuentas.insertarMovimientoCuentaEmpresa(idGrupo,2,totalInteresesPrestamo,"Calculo de intereses por anticipado. Parametro interes de prestamo se reparte al final del fondo.",fecha);
            }else{
                for(int j = 0; j<cuentasPositivas.size(); j++){
                    //String idCuentaP = (String)cuentasPositivas.elementAt(j);
                    ObjSaldosMovimientosFA saldosParticipante =(ObjSaldosMovimientosFA)cuentasPositivas.elementAt(j);
                    //ObjSaldosMovimientosFA saldosParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha(osmfa.identificador,0,fecha);
                    if(((String) parametros.get("71")).equals("Si")){
                        valorInteresPrestamo = (totalInteresesPrestamo ) / cuentasPositivas.size();
                    }else if(((String) parametros.get("76")).equals("Si")){
                        valorInteresPrestamo = (totalInteresesPrestamo * (saldosParticipante.getSaldoAportaciones() - saldosParticipante.getSaldoRetiro() ) ) / saldoAcumuladoSoloAportaciones;
                    }else{
                        valorInteresPrestamo = (totalInteresesPrestamo * saldosParticipante.getSaldoConLiquidacion() ) / saldoTotalCuentasPositivas;
                    }
                    /*
                    acumulados += saldosParticipante.getSaldoConLiquidacion();
                    rst = stmt.executeQuery("SELECT saldo FROM movimientos WHERE tipo = " + tipoMovIntRecPrestamo + " AND idCuenta = " + saldosParticipante.identificador + " AND estadoDeRegistro = 1");
                    if(rst.next()){
                        saldoIntPrestamos = rst.getDouble(1);
                    }
                    saldoIntPrestamos += valorInteresPrestamo;
                    */
                    
                    //NUEVO 03/30/2014
                    ps.setLong(1, fecha);
                    ps.setInt(2, saldosParticipante.identificador);
                    ps.setInt(3, tipoMovIntRecPrestamo);
                    ps.setDouble(4, valorInteresPrestamo);
                    ps.setDouble(5, 0);
                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
                    //NUEVO 03/30/2014
                    
                    //ASI ESTABA 03/30/2014
                    //ASI ESTABA 03/30/2014 insertaMovimientoOptimizado(ps, fecha, saldosParticipante.identificador, tipoMovIntRecPrestamo,valorInteresPrestamo, 0);
		}
                //NUEVO 03/30/2014
                ps.executeBatch();
                //NUEVO 03/30/2014
            }
	}catch(Exception e){
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    private void insertaMovimiento(Statement stmt, long fecha, int idCuenta, int idTipoMovimiento, double monto, double saldo) throws SQLException {
        stmt.executeUpdate("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES" +
                        "('" + fecha + "'," +
			"'" + idCuenta + "'," +
			"'" + idTipoMovimiento + "'," +
			"'" + monto + "'," +
			"'" + saldo + "',1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
    }
    
    private void insertaMovimientoOptimizado(PreparedStatement ps, long fecha, int idCuenta, int idTipoMovimiento, double monto, double saldo) throws SQLException {
        /*
        stmt.executeUpdate("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES" +
                        "('" + fecha + "'," +
			"'" + idCuenta + "'," +
			"'" + idTipoMovimiento + "'," +
			"'" + monto + "'," +
			"'" + saldo + "',1,"++")");
        */
        ps.setLong(1, fecha);
        ps.setInt(2, idCuenta);
        ps.setInt(3, idTipoMovimiento);
        ps.setDouble(4, monto);
        ps.setDouble(5, saldo);
        ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
        ps.executeUpdate();
    }

    public void maximoAPrestarPorCSV(int idGrupo, Vector elementos) throws SQLException, NamingException, RemoteException {
        try{
            getConexion();
            stmt = conn.createStatement();

            String consultaSelect = "SELECT * FROM INFORMACIONPARTICIPANTES WHERE idParticipante = ? AND ID_TIPO=? AND estadoDeRegistro = 1 ";
            String consultaInsert = "INSERT INTO INFORMACIONPARTICIPANTES (IDPARTICIPANTE, ID_TIPO, VALOR, ESTADODEREGISTRO) VALUES (?,?,?,1)";
            String consultaUpdate = "UPDATE INFORMACIONPARTICIPANTES SET valor = ? WHERE idParticipante = ? AND ID_TIPO=?";

            String numeroEmpleado = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo,82);
            String idParticipante = "";

            for(int i=0;i<elementos.size();i++){
                DatMaximoAPrestar datMaximoAPrestar = (DatMaximoAPrestar)elementos.elementAt(i);
                if(numeroEmpleado.equals("idParticipante")){
                    idParticipante = datMaximoAPrestar.getClave();
                }else{
                    consultaSQL = "SELECT MAX(participantes.idParticipante) FROM participantes " +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.claveParticipante = '" + datMaximoAPrestar.getClave() + "'" +
								  " AND participantes.idGrupo = " + idGrupo;
                    rst = stmt.executeQuery(consultaSQL);
                    if(rst.next()){
                        idParticipante = rst.getString(1);
                    }
                }
                insertaOActualizaInformacionParticipante(consultaSelect,consultaInsert,consultaUpdate,ps,idParticipante,sis.neg.NegConstantes.InformacionParticipante.MAXIMO_A_PRESTAR,""+datMaximoAPrestar.getMonto());
            }
        }catch(Exception e){
            e.printStackTrace();
            System.out.println("Error Consulta : "+ consultaSQL );
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
    }

    public void insertaInformacionParticipante(PreparedStatement ps, PreparedStatement ps2, String idParticipante,int idTipoInformacion, double maximoAPrestar) throws SQLException{
        try{
            ps.setInt(1,Integer.parseInt(idParticipante));
            ps.setInt(2,idTipoInformacion);
            ps.setString(3,"" + maximoAPrestar);
            ps.executeUpdate();

        }catch(Exception e){

            ps2.setString(1,"" + maximoAPrestar);
        	ps2.setString(2,idParticipante);
            ps2.executeUpdate();
        }
    }

    public String eliminarMontosMaximos(int idGrupo) throws SQLException, NamingException, RemoteException{
        String resultado = "";
            try{
                getConexion();
		stmt = conn.createStatement();

                consultaSQL = "UPDATE informacionParticipantes SET estadoDeRegistro = 2 " +
                          " WHERE idParticipante IN(" +
                          " SELECT DISTINCT(idParticipante) FROM participantes WHERE " +
                          " idGrupo = " + idGrupo + " AND estadoDeRegistro = 1)";

                stmt.executeUpdate(consultaSQL);
            }catch(Exception e){
                e.printStackTrace();
		System.out.println("Error Consulta : "+ consultaSQL);
                resultado = "Error";
            }finally{
                returnConexion(conn,ps,rst,stmt);
            }
        return resultado;
    }

    public void procesaSolicitudesDePrestamo(Vector objPrestamos,int estatus) throws SQLException, NamingException {

        getConexion();
        ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=?, FECHAAPLICACION = ? WHERE IDCUENTA=? AND FECHA=?");

        try{
            for(int i=0; i<objPrestamos.size(); i++ ){
                ObjPrestamo objPrestamo = (ObjPrestamo)objPrestamos.elementAt(i);
                ps.setInt(1, estatus);
                ps.setLong(2, objPrestamo.getFecha());
                ps.setInt(3, objPrestamo.getIdCuenta());
                ps.setLong(4, objPrestamo.getFechaSolicitud());
                ps.addBatch();
            }

            ps.executeBatch();
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }

     public void obtenerMontoPrestamosXParticipante(Vector objPrestamos,int estatus) throws SQLException, NamingException {

        getConexion();
        ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=?, FECHAAPLICACION = ? WHERE IDCUENTA=? AND FECHA=?");

        try{
            for(int i=0; i<objPrestamos.size(); i++ ){
                ObjPrestamo objPrestamo = (ObjPrestamo)objPrestamos.elementAt(i);
                ps.setInt(1, estatus);
                ps.setLong(2, objPrestamo.getFecha());
                ps.setInt(3, objPrestamo.getIdCuenta());
                ps.setLong(4, objPrestamo.getFechaSolicitud());
                ps.addBatch();
            }
            ps.executeBatch();
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }

     public Vector obtenerInfPrestamoParticipante(int idGrupo,int idParticipante, int estatus) throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.tasa,pr.comision,pr.numeroDePagos FROM prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " p.idparticipante = " + idParticipante + " AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + estatus + " AND " +
                                    " pr.estadoderegistro = 1");

            while(rst.next()){
                ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

     public Vector obtenerInfPrestamoPorNominaLiquidacion(int idGrupo,int idParticipante, int estatus) throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.fechaAplicacion,pr.tasa,pr.comision,pr.numeroDePagos,pr.id, ps.porNomina, ps.porLiquidacion, ps.numPagosNomina, ps.fecha AS fecha2 FROM prestamosSegmentados ps, prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " p.idparticipante = " + idParticipante + " AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + estatus + " AND " +
                                    " pr.estadoderegistro = 1  AND " +
                                    " ps.id = pr.id AND " +
                                    " ps.estadoderegistro = 1");

            while(rst.next()){
                ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                ObjPrestamoComplemento objPrestamoComplemento = new ObjPrestamoComplemento();
                
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setFechaAplicacion(rst.getLong("fechaAplicacion"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                oip.setId(rst.getInt("id"));
                
                objPrestamoComplemento.setPorNomina(rst.getDouble("porNomina"));
                objPrestamoComplemento.setPorLiquidacion(rst.getDouble("porLiquidacion"));
                objPrestamoComplemento.setNumPagosNomina(rst.getInt("numPagosNomina"));
                objPrestamoComplemento.setFecha(rst.getLong("fecha2"));
                
                oip.setObjPrestamoComplemento(objPrestamoComplemento);
                
                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
     
     public ObjInformacionPrestamo obtenerInfPrestamoPorNominaLiquidacion(int idGrupo,int idParticipante, int estatus, int id) throws SQLException, NamingException {
        
        ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
        ObjPrestamoComplemento objPrestamoComplemento = new ObjPrestamoComplemento();
        
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.fechaAplicacion,pr.tasa,pr.comision,pr.numeroDePagos,pr.id, ps.porNomina, ps.porLiquidacion, ps.numPagosNomina, ps.fecha AS fecha2 FROM prestamosSegmentados ps, prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " p.idparticipante = " + idParticipante + " AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + estatus + " AND " +
                                    " pr.estadoderegistro = 1  AND " +
                                    " ps.id = " + id + " AND " +
                                    " ps.estadoderegistro = 1");

            if(rst.next()){
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setFechaAplicacion(rst.getLong("fechaAplicacion"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                oip.setId(rst.getInt("id"));
                
                objPrestamoComplemento.setPorNomina(rst.getDouble("porNomina"));
                objPrestamoComplemento.setPorLiquidacion(rst.getDouble("porLiquidacion"));
                objPrestamoComplemento.setNumPagosNomina(rst.getInt("numPagosNomina"));
                objPrestamoComplemento.setFecha(rst.getLong("fecha2"));
                
                oip.setObjPrestamoComplemento(objPrestamoComplemento);
                
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return oip;
    }
     
     public ObjInformacionPrestamo obtenerInfPrestamoParticipantePorId(int idGrupo,int idParticipante, int estatus,int idPrestamo) throws SQLException, NamingException {
        ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.tasa,pr.comision,pr.numeroDePagos FROM prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " p.idparticipante = " + idParticipante + " AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + estatus + " AND " +
                                    " pr.estadoderegistro = 1 AND pr.id = " + idPrestamo);

            if(rst.next()){
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return oip;
    }

     public ObjInformacionPrestamo obtenerInfPrestamoParticipantePorId(int idGrupo,int idParticipante, int idPrestamo) throws SQLException, NamingException {
        ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.tasa,pr.comision,pr.numeroDePagos,pr.id_anterior FROM prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " p.idparticipante = " + idParticipante + " AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estadoderegistro = 1 AND pr.id = " + idPrestamo);

            if(rst.next()){
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                oip.setIdAnterior(rst.getString("id_anterior"));
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return oip;
    }
     

     public Vector obtenerInfPrestamoParticipanteCuenta(int idGrupo,int idCuenta, int estatus) throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.tasa,pr.comision,pr.numeroDePagos FROM prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " c.idCuenta = " + idCuenta + " AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + estatus + " AND " +
                                    " pr.estadoderegistro = 1");

            while(rst.next()){
                ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Vector obtenerPrestamosNivelAut(int idGrupo, long fechaSelecc1,long fechaSelecc2) throws SQLException, NamingException, RemoteException{
        Vector listaPrestamos = new Vector();
        ObjPrestamoNivelAut prestamo = null;
        try {
            getConexion();
            ps = conn.prepareStatement("SELECT par.CLAVEPARTICIPANTE, pr.ID, pr.ID_DESCRIPCION,aut.ID_USUARIOCLIENTE_N1, aut.MOTIVO_N1," +
                    " aut.ID_USUARIOCLIENTE_N2, aut.MOTIVO_N2, aut.ID_USUARIOCLIENTE_N3, aut.MOTIVO_N3, pr.FECHA" +
                    "      FROM AUTORIZACIONPRESTAMOS aut JOIN PRESTAMOS pr ON (aut.IDPRESTAMO = pr.ID)" +
                    "      JOIN CUENTAS cu ON(pr.IDCUENTA = cu.IDCUENTA)" +
                    "      JOIN PARTICIPANTES par ON(cu.IDPARTICIPANTE = par.IDPARTICIPANTE)" +
                    "      WHERE cu.ESTATUS = 1 AND par.IDGRUPO = ? AND cu.ESTADODEREGISTRO = 1" +
                    "      AND pr.ESTADODEREGISTRO = 1 AND par.ESTADODEREGISTRO = 1" +
                    "      AND pr.FECHA BETWEEN ? AND ?");
            ps.setInt(1, idGrupo);
            ps.setLong(2, fechaSelecc1);
            ps.setLong(3, fechaSelecc2);
            rst = ps.executeQuery();
            while(rst.next()){
                prestamo = new ObjPrestamoNivelAut();
                prestamo.setClaveParticipante(rst.getString(1));
                prestamo.setIdprestamo(rst.getInt(2));
                prestamo.setIdTipoPrestamo(rst.getString(3));
                prestamo.setIdUsuarioN1(rst.getInt(4));
                prestamo.setMotivo_N1(rst.getString(5));
                prestamo.setIdUsuarioN2(rst.getInt(6));
                prestamo.setMotivo_N2(rst.getString(7));
                prestamo.setIdUsuarioN3(rst.getInt(8));
                prestamo.setMotivo_N3(rst.getString(9));
                prestamo.setFechaSolicitud(rst.getLong(10));       
                listaPrestamos.add(prestamo);
            }
        } catch (Exception ex) {
            
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return listaPrestamos;
    }
 
    public Vector obtenerInfGralPrestamos(int idGrupo,int estatus,String plan,String seleccionTipo,long fechaSeleccionada,long fechaSeleccionada2) throws SQLException, NamingException {
        Vector resultado = new Vector();
        ResultSet rst2 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        int tipo = 0;

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement ("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND saldo = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            String consulta = "SELECT participantes.claveparticipante,participantes.nombreparticipante, prestamos.idcuenta, prestamos.fecha, " +
                                    " prestamos.monto,prestamos.tasa,prestamos.numerodepagos,prestamos.id,prestamos.id_anterior,prestamos.id_descripcion,prestamos.fechaaplicacion, participantes.idParticipante FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + " AND prestamos.id_descripcion IN(" + seleccionTipo + ") " +
                                    " AND ((prestamos.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaSeleccionada) + " AND prestamos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada2) + ") OR (prestamos.fechaAplicacion >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaSeleccionada) + " AND prestamos.fechaAplicacion <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada2) + "))"+
                                    " order by participantes.nombreparticipante ASC";

            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                oip.setClaveParticipante(rst.getString("claveparticipante"));
                oip.setNombreParticipante(rst.getString("nombreparticipante"));
                oip.setIdCuenta(rst.getInt("idcuenta"));
                oip.setFecha(rst.getLong("fecha"));
                oip.setMonto(rst.getDouble("monto"));
                oip.setTasa(rst.getDouble("tasa"));
                oip.setNumeroDePagos(rst.getInt("numerodepagos"));
                oip.setIdPrestamo(rst.getInt("id"));
                oip.setIdPrestamoAnterior(rst.getString("id_anterior"));
                oip.setIdTipoPrestamo(rst.getInt("id_descripcion"));
                oip.setFechaAplicacion(rst.getLong("fechaaplicacion"));
                oip.setIdParticipante(rst.getInt("idParticipante"));

                ps.setInt(1, oip.getIdCuenta());
                ps.setInt(2, oip.getIdPrestamo());
                rst2 = ps.executeQuery();

                while(rst2.next()){
                    tipo = rst2.getInt("tipo");
                    switch(tipo){
                                case 1008: oip.setSaldoIntPrestamo(rst2.getDouble(1));break;
                                case 1018: oip.setMontoPagoCapital(rst2.getDouble(1));break;
                                case 1019: oip.setMontoPagoInteres(rst2.getDouble(1));break;
                                case 1020: oip.setMontoPagoExcedidoCapital(rst2.getDouble(1));break;
                                case 1021: oip.setMontoPagoExcedidoInteres(rst2.getDouble(1));break;
                                default: break;
                    }
                    
                }
                ps.clearParameters();
                resultado.addElement(oip);
            }
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
        }
        return resultado;
    }

    public Vector obtenerInfGralPrestamos(int idGrupo,int estatus,int idParticipante,String plan,String orden,String tipoPrestamo) throws SQLException, NamingException {
        Vector resultado = new Vector();
        ResultSet rst2 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND saldo = ? AND tipo IN (1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");
            rst = stmt.executeQuery("SELECT participantes.claveparticipante,participantes.nombreparticipante, prestamos.idcuenta, prestamos.fecha, " +
                                    " prestamos.monto,prestamos.tasa,prestamos.numerodepagos,prestamos.id,prestamos.id_descripcion,prestamos.id_anterior FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.idParticipante = " + idParticipante +  " AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + " AND prestamos.id_descripcion IN(" + tipoPrestamo + ") order by " + orden);

            while(rst.next()){
                ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                oip.setClaveParticipante(rst.getString("claveparticipante"));
                oip.setNombreParticipante(rst.getString("nombreparticipante"));
                oip.setIdCuenta(rst.getInt("idcuenta"));
                oip.setFecha(rst.getLong("fecha"));
                oip.setMonto(rst.getDouble("monto"));
                oip.setTasa(rst.getDouble("tasa"));
                oip.setNumeroDePagos(rst.getInt("numerodepagos"));
                oip.setIdPrestamo(rst.getInt("id"));
                oip.setIdTipoPrestamo(rst.getInt("id_descripcion"));
                oip.setIdPrestamoAnterior(rst.getString("id_anterior") );

                ps.setInt(1, oip.getIdCuenta());
                ps.setInt(2, oip.getIdPrestamo());
                rst2 = ps.executeQuery();
                int tipo = 0;
                while(rst2.next()){
                    tipo = rst2.getInt(2);
                    switch(tipo){
                        case 1008: oip.setSaldoIntPrestamo(rst2.getDouble(1));break;
                        case 1018: oip.setMontoPagoCapital(rst2.getDouble(1));break;
                        case 1019: oip.setMontoPagoInteres(rst2.getDouble(1));break;
                        case 1020: oip.setMontoPagoExcedidoCapital(rst2.getDouble(1));break;
                        case 1021: oip.setMontoPagoExcedidoInteres(rst2.getDouble(1));break;
                        default: break;
                    }
                    
                }
                ps.clearParameters();
                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
        }
        return resultado;
    }
    
    public Vector obtenerInfGralPrestamosTodos(int idGrupo,int estatus,int idParticipante,String plan,String orden) throws SQLException, NamingException {
        Vector resultado = new Vector();
        ResultSet rst2 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT participantes.claveparticipante,participantes.nombreparticipante, prestamos.idcuenta, prestamos.fecha, " +
                                    " prestamos.monto,prestamos.tasa,prestamos.numerodepagos,prestamos.id,prestamos.id_descripcion,prestamos.folio FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.idParticipante = " + idParticipante +  " AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + " order by " + orden);

            while(rst.next()){
                ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                oip.setClaveParticipante(rst.getString("claveparticipante"));
                oip.setNombreParticipante(rst.getString("nombreparticipante"));
                oip.setIdCuenta(rst.getInt("idcuenta"));
                oip.setFecha(rst.getLong("fecha"));
                oip.setMonto(rst.getDouble("monto"));
                oip.setTasa(rst.getDouble("tasa"));
                oip.setNumeroDePagos(rst.getInt("numerodepagos"));
                oip.setIdPrestamo(rst.getInt("id"));
                oip.setIdTipoPrestamo(rst.getInt("id_descripcion"));
                oip.setFolio(rst.getInt("folio"));

                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
        }
        return resultado;
    }

    public Vector obtenerInfGralPrestamosSeg(int idGrupo,int estatus,String plan,String seleccionTipo,long fechaSeleccionada,long fechaSeleccionada2,String patronClasificacion) throws SQLException, NamingException {
        Vector resultado = new Vector();
        ResultSet rst2 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        int tipo = 0;

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement ("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND saldo = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            String consulta = "SELECT participantes.claveparticipante,participantes.nombreparticipante, prestamos.idcuenta, prestamos.fecha, " +
                                    " prestamos.monto,prestamos.tasa,prestamos.numerodepagos,prestamos.id,prestamos.id_anterior,prestamos.id_descripcion, prestamos.fechaAplicacion, participantes.idParticipante FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND "+
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + " AND prestamos.id_descripcion IN(" + seleccionTipo + ") " +
                                    " AND ((prestamos.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaSeleccionada) + " AND prestamos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada2) + ") OR (prestamos.fechaAplicacion >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaSeleccionada) + " AND prestamos.fechaAplicacion <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada2) + "))"+
                                    " order by participantes.nombreparticipante ASC";

            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                oip.setClaveParticipante(rst.getString("claveparticipante"));
                oip.setNombreParticipante(rst.getString("nombreparticipante"));
                oip.setIdCuenta(rst.getInt("idcuenta"));
                oip.setFecha(rst.getLong("fecha"));
                oip.setMonto(rst.getDouble("monto"));
                oip.setTasa(rst.getDouble("tasa"));
                oip.setNumeroDePagos(rst.getInt("numerodepagos"));
                oip.setIdPrestamo(rst.getInt("id"));
                oip.setIdPrestamoAnterior(rst.getString("id_anterior"));
                oip.setIdTipoPrestamo(rst.getInt("id_descripcion"));
                oip.setFechaAplicacion(rst.getLong("fechaAplicacion"));
                oip.setIdParticipante(rst.getInt("idParticipante"));

                ps.setInt(1, oip.getIdCuenta());
                ps.setInt(2, oip.getIdPrestamo());
                rst2 = ps.executeQuery();

                while(rst2.next()){
                    tipo = rst2.getInt("tipo");
                    switch(tipo){
                                case 1008: oip.setSaldoIntPrestamo(rst2.getDouble(1));break;
                                case 1018: oip.setMontoPagoCapital(rst2.getDouble(1));break;
                                case 1019: oip.setMontoPagoInteres(rst2.getDouble(1));break;
                                case 1020: oip.setMontoPagoExcedidoCapital(rst2.getDouble(1));break;
                                case 1021: oip.setMontoPagoExcedidoInteres(rst2.getDouble(1));break;
                                default: break;
                    }

                }
                ps.clearParameters();
                resultado.addElement(oip);
            }
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
        }
        return resultado;
    }

     /*
      * Se agregará el Id a los prestamos de la Tasa diferente por préstamo debido a que es necesario
      * para poder identificar los movimientos relacionados a un préstamo - CORRECCION
      * 
      */
     public void asignarIdDePrestamos() throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            //Se verifica cual es el máximo idPrestamo y se continua actualizando la secuencia
            stmt.executeUpdate("UPDATE prestamos SET id = null");
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void asignarIdDePrestamosAMovs(int idGrupo,int estatus,String plan) throws SQLException, NamingException {
        Vector resultado = new Vector();

        try{
            getConexion();

            stmt = conn.createStatement();
            ps=conn.prepareStatement("UPDATE movimientos SET saldo = ? WHERE idCuenta = ? AND monto = ? AND tipo = 1007 AND fecha = ? AND estadoDeRegistro = 1");
            rst = stmt.executeQuery("SELECT cuentas.idCuenta," +
                                    " prestamos.monto,prestamos.fecha,prestamos.id FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + " order by participantes.nombreparticipante ASC");

            while(rst.next()){
                ps.setInt(1,rst.getInt("id"));
                ps.setInt(2,rst.getInt("idCuenta"));
                ps.setDouble(3,rst.getDouble("monto"));
                ps.setLong(4,rst.getLong("fecha"));
                ps.execute();
                ps.clearParameters();
            }
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }

     public boolean actualizarInfoPrestamos(Vector prestamos) throws SQLException, NamingException {
        boolean resultado = false;
        try {
            getConexion();
            ps = conn.prepareStatement("UPDATE prestamos SET formaDeposito = ? WHERE idcuenta = ? AND fecha = ? AND monto = ?");

            for(int i=0; i<prestamos.size(); i++ ){
                ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamos.elementAt(i);
                ps.setString(1, oip.getFormaDeposito());
                ps.setInt(2, oip.getIdCuenta());
                ps.setLong(3, oip.getFecha());
                ps.setDouble(4, oip.getMonto());
                ps.addBatch();
            }
            ps.executeBatch();
            resultado = true;
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Vector obtenPrestamosPorParticipanteYTipo(long fechaInicio, long fechaFin, double montoMinimo, double montoMaximo, double saldoMinimo, double saldoMaximo, double tasaMinima, double tasaMaxima, int pagos, String formaDeposito, String estatus, String tipoNomina, int idGrupo, String plan, String claveParticipante) throws SQLException, RemoteException, NumberFormatException, NamingException {
        getConexion();

        stmt = conn.createStatement();
        String query = "";
        Vector cuentas = new Vector();
        Vector totalPrestamos = new Vector();

        double total = 0;
        
        String consultaPagos = "";
        if(pagos>0) consultaPagos = " AND prestamos.numerodepagos=" + pagos + " ";
        
        String consultaFormaDeposito = "";
        if(!formaDeposito.equals("1000")) consultaFormaDeposito = " AND prestamos.formadeposito='" + formaDeposito + "' ";
        
        String consultaEstatus = "";
        if(!estatus.equals("1000")) consultaEstatus = " AND prestamos.estatus='" + estatus + "' ";
        
        String consultaTipoNomina = "";
        if(!tipoNomina.equals("1000")) consultaTipoNomina = " AND prestamos.tiponomina='" + tipoNomina + "' ";

        try{
            query = "SELECT cuentas.idCuenta, participantes.nombreParticipante, participantes.claveParticipante, SUM (prestamos.monto) " +
                    "FROM participantes,cuentas,prestamos WHERE " +
                    "participantes.idGrupo ='" + idGrupo + "'" +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante" +
                    " AND cuentas.plan = '" + plan + "'" +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = prestamos.idCuenta" +
                    " AND prestamos.monto> " + montoMinimo +
                    " AND prestamos.monto< " + montoMaximo +
                    " AND prestamos.tasa> " + tasaMinima +
                    " AND prestamos.tasa< " + tasaMaxima +
                    consultaPagos + consultaFormaDeposito + consultaEstatus + consultaTipoNomina +
                    " AND prestamos.fecha >= '" + fechaInicio + "'" +
                    " AND prestamos.fecha <= '" + fechaFin + "'" +
                    " AND prestamos.estadoDeRegistro = 1 " +
                    " GROUP BY cuentas.idCuenta, participantes.nombreParticipante, participantes.claveParticipante";
            rst = stmt.executeQuery(query);
            while (rst.next()) {
                if (rst.getDouble(4) > saldoMinimo && rst.getDouble(4) < saldoMaximo) {
                    String[] datosCuenta = new String[3];
                    datosCuenta[0] = rst.getString(1);
                    datosCuenta[1] = rst.getString(2);
                    datosCuenta[2] = rst.getString(3);
                    cuentas.add(datosCuenta);
                }
            }

            //Consultas par las cuentas seleccionadas
            for(int i = 0; i < cuentas.size(); i++){
                String[] datosCuenta = (String[]) cuentas.elementAt(i);
                String[] filaParticipante = new String[3];
                filaParticipante[0] = datosCuenta[2];
                filaParticipante[1] = datosCuenta[1];
                query = "SELECT sum(prestamos.monto)  " +
                        "FROM cuentas,prestamos WHERE " +
                        " cuentas.plan = '" + plan + "'" +
                        " AND cuentas.estadoDeRegistro = 1 " +
                        " AND cuentas.idCuenta = prestamos.idCuenta" +
                        " AND cuentas.idCuenta = " + datosCuenta[0] +
                        " AND prestamos.monto> " + montoMinimo +
                        " AND prestamos.monto< " + montoMaximo +
                        " AND prestamos.tasa> " + tasaMinima +
                        " AND prestamos.tasa< " + tasaMaxima +
                        consultaPagos + consultaFormaDeposito + consultaEstatus + consultaTipoNomina +
                        " AND prestamos.estadoDeRegistro = 1 " +
                        " AND prestamos.fecha >= '" + fechaInicio + "'" +
                        " AND prestamos.fecha <= '" + fechaFin + "'";  
                rst = stmt.executeQuery(query);
                if(rst.next()){
                    double monto = rst.getDouble(1);
                    total += monto;
                    String cadMonto = HerramientasFormato.formatoNumero(monto);
                    filaParticipante[2] = cadMonto;
                }

                totalPrestamos.add(filaParticipante);
            }
            
            if(totalPrestamos.size()>0){
                String[] totalFormateado = new String[3];
                totalFormateado[2] = HerramientasFormato.formatoNumero(total);
                totalPrestamos.add(totalFormateado);
            }

        }catch(SQLException e){
            System.out.println("Error en sql: " + query);
            throw e;
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return totalPrestamos;
    }

    public int insertarPrestamos(ObjPrestamo objPrestamo, int idGrupo) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_INSERT_PRESTAMOS);
        int folio = 1;
        try{

            rst = stmt.executeQuery("SELECT max(pr.folio) FROM participantes p, cuentas c, prestamos pr WHERE " +
                    " p.estadoderegistro = 1 AND " +
                    " p.idgrupo = " + idGrupo + " AND " +
                    " p.idparticipante = c.idparticipante AND " +
                    " c.estadoderegistro = 1 AND " +
                    " c.idcuenta = pr.idcuenta AND " +
                    " pr.estadoderegistro = 1");

            if (rst.next()) {
                folio = rst.getInt(1) + 1;
            }
            ps.setInt(1, objPrestamo.getIdCuenta());
            ps.setLong(2, objPrestamo.getFecha());
            ps.setString(3, objPrestamo.getDireccionCorreo());
            ps.setString(4, objPrestamo.getTelefono());
            ps.setDouble(5, objPrestamo.getMonto());
            ps.setDouble(6, objPrestamo.getTasa());
            ps.setDouble(7, objPrestamo.getComision());
            ps.setInt(8, Integer.parseInt(objPrestamo.getNumeroDePagos()));
            ps.setString(9, objPrestamo.getFormaDeposito());
            ps.setInt(10, objPrestamo.getEstatus());
            ps.setInt(11, objPrestamo.getTipo());
            ps.setInt(12, 1);
            ps.setInt(13, folio); //Con Folio Asignado CesarORG 151209
            ps.setInt(14, -1);
            ps.setInt(15, objPrestamo.getIdDescripcion());
            ps.executeUpdate();
        }catch(SQLException e){
            e.printStackTrace();
            System.out.println("Error metodo:insertarPrestamos(ObjPrestamo objPrestamo, int idGrupo)cause: " + e.getMessage());
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return folio;
    }

    public void insertarPrestamos(Vector prestamos, int idGrupo) throws SQLException,NamingException {
        String datos = null;
        try{
            for(int i = 0; i<prestamos.size(); i++){
                datos = new String();
                ObjPrestamo op = (ObjPrestamo) prestamos.elementAt(i);
                datos += op.getIdCuenta() + "," + op.getFecha() + "," + op.getDireccionCorreo() + "," + op.getTelefono() + "," + op.getMonto() + "," + op.getTasa() + "," + op.getComision() + "," + op.getNumeroDePagos() + "," + op.getFormaDeposito() + "," + op.getEstatus() + "," + op.getTipo();
                insertarPrestamos(op, idGrupo);
            }
        }catch(SQLException e){
            System.out.println("Error en sql: " + datos);
        }
    }

    public Vector insertarPrestamos2(Vector prestamos, int idGrupo) throws SQLException,NamingException {
        Vector resultados = new Vector();

        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_INSERT_PRESTAMOS);
        
        PreparedStatement ps2=null;
        PreparedStatement ps3=null;
        
        ps2 = conn.prepareStatement(QUERY_FOLIO);
        ps3 = conn.prepareStatement(QUERY_ID_PRESTAMO);

        int idPrestamo = 0;
        long fecha = 0;
        Hashtable idHash = new Hashtable(); 
        
        try{
            for(int i=0; i<prestamos.size(); i++){
                
                ObjPrestamo op = (ObjPrestamo) prestamos.elementAt(i);

                if(i == 0){
                    fecha = op.getFecha();
                }
                
                ps.setInt(1, op.getIdCuenta());
                ps.setLong(2, op.getFecha());
                ps.setString(3, op.getDireccionCorreo());
                ps.setString(4, op.getTelefono());
                ps.setDouble(5, op.getMonto());
                ps.setDouble(6, op.getTasa());
                ps.setDouble(7, op.getComision());
                ps.setInt(8, Integer.parseInt(op.getNumeroDePagos()));
                ps.setString(9, op.getFormaDeposito());
                ps.setInt(10, op.getEstatus());
                ps.setInt(11, op.getTipo());
                ps.setInt(12, 1);
                ps.setInt(13, 0); //No necesita folio puesto que no es una solicitud
                ps.setInt(14, -1);
                ps.setInt(15, op.getIdDescripcion());
                ps.addBatch();
            }
            ps.executeBatch();
            
            rst = stmt.executeQuery("SELECT prestamos.id, prestamos.idCuenta FROM prestamos,cuentas,participantes WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante "+
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.estatus = 1 " +
                    " AND cuentas.idCuenta = prestamos.idCuenta " +
                    " AND prestamos.estadoDeRegistro = 1 " +
                    " AND prestamos.estatus = 2 " +
                    " AND prestamos.fecha = " + fecha);
            
            while(rst.next()){
                idHash.put(rst.getString(2), rst.getString(1));
            } 
            
            for(int i=0; i<prestamos.size(); i++){
                ObjPrestamo op = (ObjPrestamo) prestamos.elementAt(i);
                idPrestamo = Integer.parseInt((String)idHash.get(""+op.getIdCuenta()));
                op.setIdPrestamo(idPrestamo);
                resultados.addElement(op);
            }
            
        }catch (Exception e){
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
        }
        return resultados;
    }

    public Vector insertarPrestamos3(Vector prestamos, int idGrupo, long fechaAplicacion) throws SQLException,NamingException {
        Vector resultados = new Vector();

        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_INSERT_PRESTAMOS2);
        
        PreparedStatement ps2=null;
        PreparedStatement ps3=null;
        
        ps2 = conn.prepareStatement(QUERY_FOLIO);
        ps3 = conn.prepareStatement(QUERY_ID_PRESTAMO);

        int idPrestamo = 0;
        long fecha = 0;
        Hashtable idHash = new Hashtable(); 
        
        try{
            for(int i=0; i<prestamos.size(); i++){
                
                ObjPrestamo op = (ObjPrestamo) prestamos.elementAt(i);

                if(i == 0){
                    fecha = op.getFecha();
                }
                
                ps.setInt(1, op.getIdCuenta());
                ps.setLong(2, op.getFecha());
                ps.setString(3, op.getDireccionCorreo());
                ps.setString(4, op.getTelefono());
                ps.setDouble(5, op.getMonto());
                ps.setDouble(6, op.getTasa());
                ps.setDouble(7, op.getComision());
                ps.setInt(8, Integer.parseInt(op.getNumeroDePagos()));
                ps.setString(9, op.getFormaDeposito());
                ps.setInt(10, op.getEstatus());
                ps.setInt(11, op.getTipo());
                ps.setInt(12, 1);
                ps.setInt(13, 0); //No necesita folio puesto que no es una solicitud
                ps.setInt(14, -1);
                ps.setLong(15, fechaAplicacion);
                ps.setInt(16, op.getIdDescripcion());
                ps.addBatch();
            }
            ps.executeBatch();
            
            rst = stmt.executeQuery("SELECT prestamos.id, prestamos.idCuenta FROM prestamos,cuentas,participantes WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante "+
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.estatus = 1 " +
                    " AND cuentas.idCuenta = prestamos.idCuenta " +
                    " AND prestamos.estadoDeRegistro = 1 " +
                    " AND prestamos.estatus = 2 " +
                    " AND prestamos.fecha = " + fecha);
            
            while(rst.next()){
                idHash.put(rst.getString(2), rst.getString(1));
            } 
            
            for(int i=0; i<prestamos.size(); i++){
                ObjPrestamo op = (ObjPrestamo) prestamos.elementAt(i);
                idPrestamo = Integer.parseInt((String)idHash.get(""+op.getIdCuenta()));
                op.setIdPrestamo(idPrestamo);
                resultados.addElement(op);
            }
            
        }catch (Exception e){
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
        }
        return resultados;
    }

    
    public int insertarPrestamos2(ObjPrestamo objPrestamo, int idGrupo) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_INSERT_PRESTAMOS);
        int idPrestamo = 0,folio = 1;
        try{

            rst = stmt.executeQuery("SELECT max(pr.folio) FROM participantes p, cuentas c, prestamos pr WHERE " +
                    " p.estadoderegistro = 1 AND " +
                    " p.idgrupo = " + idGrupo + " AND " +
                    " p.idparticipante = c.idparticipante AND " +
                    " c.estadoderegistro = 1 AND " +
                    " c.idcuenta = pr.idcuenta AND " +
                    " pr.estadoderegistro = 1");

            if(rst.next()){
                folio = rst.getInt(1) + 1;
            }

            ps.setInt(1, objPrestamo.getIdCuenta());
            ps.setLong(2, objPrestamo.getFecha());
            ps.setString(3, objPrestamo.getDireccionCorreo());
            ps.setString(4, objPrestamo.getTelefono());
            ps.setDouble(5, objPrestamo.getMonto());
            ps.setDouble(6, objPrestamo.getTasa());
            ps.setDouble(7, objPrestamo.getComision());
            ps.setInt(8, Integer.parseInt(objPrestamo.getNumeroDePagos()));
            ps.setString(9, objPrestamo.getFormaDeposito());
            ps.setInt(10, objPrestamo.getEstatus());
            ps.setInt(11, objPrestamo.getTipo());
            ps.setInt(12, 1);
            ps.setInt(13, folio); //Con Folio Asignado CesarORG 151209
            ps.setInt(14, -1);
            ps.setInt(15, objPrestamo.getIdDescripcion());
            ps.executeUpdate();
            
            rst = stmt.executeQuery("SELECT id FROM prestamos WHERE " +
                    " idCuenta =" + objPrestamo.getIdCuenta() +
                    " AND fecha = " + objPrestamo.getFecha() +
                    " AND monto = " + objPrestamo.getMonto() + 
                    " AND tasa = " + objPrestamo.getTasa() + 
                    " AND estadoDeRegistro = 1 "
                    );

            if(rst.next()){
                idPrestamo = rst.getInt("id");
            }

        }catch(SQLException e){
            e.printStackTrace();
            System.out.println("Error metodo:insertarPrestamos(ObjPrestamo objPrestamo, int idGrupo)cause: " + e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return idPrestamo;
    }

    public int actualizaInformacionDescripciones(ArrayList prestamos) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_DESCRIPCION_PRESTAMO);
        int idPrestamo = 0,folio = 1;

        try{
            for(int i=0; i<prestamos.size(); i++){
                DatDescripcion dd = (DatDescripcion)prestamos.get(i);
                ps.setInt(1, dd.getIdDescripcion() );
                ps.setInt(2, dd.getIdPrestamo());
                ps.addBatch();
            }
            ps.executeBatch();
            ps.clearParameters();

        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return idPrestamo;
    }

    public int actualizaInformacionDescripcionesIDAnterior(ArrayList prestamos) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_DESCRIPCION_PRESTAMO_ID_ANTERIOR);
        int idPrestamo = 0;

        try{
            for(int i=0; i<prestamos.size(); i++){
                DatDescripcion dd = (DatDescripcion)prestamos.get(i);
                ps.setString(1, dd.getIdPrestamoAnterior() );
                ps.setInt(2, dd.getIdPrestamo());
                ps.addBatch();
            }
            ps.executeBatch();
            ps.clearParameters();

        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return idPrestamo;
    }

    public void actualizaInformacionFecha(int id, int numPagosNomina) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_FECHA_PRESTAMO);

        try{

                ps.setInt(1, (numPagosNomina+1));
                ps.setInt(2, id );
                ps.execute();

        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public void actualizaInformacionNumPagosPrestamos(int id, int numPagos) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_NUMPAGOS_PRESTAMO);

        try{

                ps.setInt(1, numPagos);
                ps.setInt(2, id );
                ps.execute();

        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public void actualizaInformacionNumPagosPrestamosSegmentados(int id, int numPagos) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement(QUERY_NUMPAGOS_PRESTAMOSEGMENTADOS);

        try{

                ps.setInt(1, numPagos);
                ps.setInt(2, id );
                ps.execute();

        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public Hashtable obtenerIdentificadoresDePrestamos(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();
        Hashtable resultado = new Hashtable();
        ps = conn.prepareStatement("SELECT prestamos.id FROM participantes,cuentas,prestamos WHERE " +
        " participantes.idgrupo = ? AND " +
        " participantes.estadoderegistro = 1 AND " +
        " participantes.idparticipante = cuentas.idparticipante AND " +
        " cuentas.estatus = 1 AND " +
        " cuentas.plan = ? AND " +
        " cuentas.estadoderegistro = 1 AND " +
        " cuentas.idcuenta = prestamos.idcuenta AND " +
        " prestamos.estadoderegistro = 1 AND " +
        " prestamos.estatus = 2");

        try{
            ps.setInt(1, idGrupo);
            ps.setInt(2, Integer.parseInt(plan));
            rst = ps.executeQuery();
            String valor = "";
            while(rst.next()){
                valor = rst.getString("id");
                resultado.put(valor, valor);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    public Hashtable obtenerIdentificadoresDePrestamosTodos(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();
        Hashtable resultado = new Hashtable();
        ps = conn.prepareStatement("SELECT prestamos.id FROM participantes,cuentas,prestamos WHERE " +
        " participantes.idgrupo = ? AND " +
        " participantes.estadoderegistro = 1 AND " +
        " participantes.idparticipante = cuentas.idparticipante AND " +
        " cuentas.estatus = 1 AND " +
        " cuentas.plan = ? AND " +
        " cuentas.estadoderegistro = 1 AND " +
        " cuentas.idcuenta = prestamos.idcuenta AND " +
        " prestamos.estadoderegistro = 1");

        try{
            ps.setInt(1, idGrupo);
            ps.setInt(2, Integer.parseInt(plan));
            rst = ps.executeQuery();
            String valor = "";
            while(rst.next()){
                valor = rst.getString("id");
                resultado.put(valor, valor);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    public Hashtable obteneDatDescripcionDePrestamos(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();
        Hashtable resultado = new Hashtable();
        ps = conn.prepareStatement("SELECT prestamos.id,participantes.claveparticipante FROM participantes,cuentas,prestamos WHERE " +
        " participantes.idgrupo = ? AND " +
        " participantes.estadoderegistro = 1 AND " +
        " participantes.idparticipante = cuentas.idparticipante AND " +
        " cuentas.estatus = 1 AND " +
        " cuentas.plan = ? AND " +
        " cuentas.estadoderegistro = 1 AND " +
        " cuentas.idcuenta = prestamos.idcuenta AND " +
        " prestamos.estadoderegistro = 1 AND " +
        " prestamos.estatus = 2");

        try{
            ps.setInt(1, idGrupo);
            ps.setInt(2, Integer.parseInt(plan));
            rst = ps.executeQuery();
            while(rst.next()){
                int idPrestamo = rst.getInt("id");
                String claveparticipante = rst.getString("claveparticipante");
                DatDescripcion datDescripcion = new DatDescripcion();
                datDescripcion.setIdPrestamo(idPrestamo);
                datDescripcion.setClaveParticipante(claveparticipante);
                resultado.put(""+idPrestamo, datDescripcion);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Vector obtenerIdsParticipantesConPrestamo(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();
        Vector resultado = new Vector();
        ps = conn.prepareStatement("SELECT DISTINCT(participantes.idParticipante) FROM participantes,cuentas,prestamos WHERE " +
        " participantes.estadoderegistro = 1 AND " +
        " participantes.idgrupo = ? AND " +
        " participantes.idparticipante = cuentas.idparticipante AND " +
        " cuentas.estadoderegistro = 1 AND " +
        " cuentas.estatus = 1 AND " +
        " cuentas.plan = ? AND " +
        " cuentas.idcuenta = prestamos.idcuenta AND " +
        " prestamos.estadoderegistro = 1 AND " +
        " prestamos.estatus = 2  order by participantes.idParticipante ASC");

        try{
            ps.setInt(1, idGrupo);
            ps.setInt(2, Integer.parseInt(plan));
            rst = ps.executeQuery();
            while(rst.next()){
                resultado.addElement(rst.getString(1));
            }
        }catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Hashtable obtenerIdParticipantesConPrestamo(int idGrupo, String plan) throws SQLException, NamingException,RemoteException {
        //System.out.println("Con acceso");
        getConexion();
        Hashtable resultado = new Hashtable();

        ps = conn.prepareStatement("SELECT participantes.idParticipante,prestamos.id FROM participantes,cuentas,prestamos WHERE " +
        " participantes.idgrupo = ? AND " +
        " participantes.estadoderegistro = 1 AND " +
        " participantes.idparticipante = cuentas.idparticipante AND " +
        " cuentas.estatus = 1 AND " +
        " cuentas.plan = ? AND " +
        " cuentas.estadoderegistro = 1 AND " +
        " cuentas.idcuenta = prestamos.idcuenta AND " +
        " prestamos.estadoderegistro = 1 AND " +
        " prestamos.estatus = 2 ORDER BY idParticipante ASC");

        try{
            ps.setInt(1, idGrupo);
            ps.setInt(2, Integer.parseInt(plan));
            rst = ps.executeQuery();
            String valor = "";
            String id = "";
            String valorAnterior = "";
            int i= 0;

            Vector infoParticipante = null;

            while(rst.next()){

                valor = rst.getString("idParticipante");
                id = rst.getString("id");
                /////System.out.println("SuValor " + i + ":" + valor);

                if(i==0){
                    /////System.out.println("Acceso0: " + i);
                    valorAnterior = new String(valor);
                    infoParticipante = new Vector();
                    /////System.out.println("Vector creado: " + i);

                    ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                    oip.setIdParticipante(Integer.parseInt(valor));
                    oip.setId(Integer.parseInt(id));
                    //System.out.println("oip.setIdParticipante0: " + oip.getIdParticipante());
                    //System.out.println("oip.setId0: " + oip.getId());
                    
                    infoParticipante.add(oip);
                }else{
                    /////System.out.println("AccesoZ: " + i);

                    //System.out.println("valorAnterior: " + valorAnterior);
                    //System.out.println("valor: " + valor);

                    if(!valorAnterior.equals(valor)){
                        //System.out.println("Entro")
                        /////System.out.println("valor: " + valorAnterior);
                        resultado.put(valorAnterior, infoParticipante);
                        infoParticipante = new Vector();
                                            ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                    oip.setIdParticipante(Integer.parseInt(valor));
                    oip.setId(Integer.parseInt(id));
                    //System.out.println("oip.setIdParticipante: " + oip.getIdParticipante());
                    //System.out.println("oip.setId: " + oip.getId());

                    infoParticipante.add(oip);

                    //if(i==)
                        //resultado.put(valor, infoParticipante);
                        
                        //resultado.put(valor, infoParticipante);
                        /////System.out.println("Vector creado: " + i);

                        
                    }else{
                        /////System.out.println("AccesoR: " + i);
                        ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                        oip.setIdParticipante(Integer.parseInt(valor));
                        oip.setId(Integer.parseInt(id));
                        //System.out.println("oip.setIdParticipante: " + oip.getIdParticipante());
                        //System.out.println("oip.setId: " + oip.getId());

                        infoParticipante.add(oip);

                    }
                }

                valorAnterior = new String(valor);
                i++;
            }
            /////System.out.println("valor: " + valor);
            if(null != resultado){
                if(null != infoParticipante){
                    resultado.put(valor, infoParticipante);
                }
            }

        }catch(SQLException e){
            System.out.println("Fin");
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Hashtable obtenerCronoPagoDePrestamos(int idParticipante, int idGrupo, Vector cronograma) throws NamingException, SQLException, RemoteException {
        Hashtable resultado = new Hashtable();
        Vector resultados = new Vector();
        ObjDefinicionPagos defPagosResultado = new ObjDefinicionPagos();

        double totalPagoTrabajador = 0, totalAportacionPatron = 0, totalDiferenciaEnPagos = 0, totalMoratorios = 0;
        long fechaPago = 0;

        long fechaLimiteIni = 0,fechaLimiteFin = 0;
        double desc = 0, pagoDelPeriodo = 0, acumuladoSobrante = 0;
        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        int j=cronograma.size()-1;
        int estadoDelPago = 0;

        for(int i=0; i<cronograma.size(); i++){
            ObjDefinicionPagos objDefinicionPagos = new ObjDefinicionPagos();
            String[] renglonCrono = (String[])(cronograma.elementAt(i));
            fechaLimiteFin = (HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong(renglonCrono[0])),75)).getTime();
            //System.out.println("renglonCrono[3]: " + renglonCrono[3]);
            desc = Double.parseDouble(renglonCrono[3]);

            //El pago es exigible
            if(sis.neg.HerramientasFecha.obtenFinDia(new java.util.Date().getTime()) > fechaLimiteFin){
                objDefinicionPagos.setExigible("Si");
            }else{
                objDefinicionPagos.setExigible("No");
            }

            //Obtener la cantidad que se ha pagado
            ObjSaldosMovimientosFA osmfa = emr.obtenSaldosParticipantePorPeriodoFA(idParticipante, idGrupo, fechaLimiteIni, fechaLimiteFin);
            objDefinicionPagos.setMoratorios(osmfa.intPrestamo);
            pagoDelPeriodo = osmfa.prepagoCapital + osmfa.prepagoIntereses;

            //Obtener pago del periodo
            //System.out.println("Long.parseLong(renglonCrono[0]): " + Long.parseLong(renglonCrono[0]));
            //System.out.println("fechaLimiteFin: " + fechaLimiteFin);
            //System.out.println("idParticipante: " + idParticipante);
            //System.out.println("idGrupo: " + idGrupo);
            fechaPago = emr.obtenerFechaMovEnPeriodo(Long.parseLong(renglonCrono[0]),fechaLimiteFin,idParticipante,idGrupo,1018);
            //System.out.println("fechaPago: " + fechaPago);

            objDefinicionPagos.setFechaPago(fechaPago);

            if(pagoDelPeriodo<=desc){
                objDefinicionPagos.setPagosTrabajador(osmfa.prepagoCapital + osmfa.prepagoIntereses);
            }else{
                objDefinicionPagos.setPagosTrabajador(desc);
                pagoDelPeriodo -= desc;

                if(pagoDelPeriodo>0){
                    acumuladoSobrante += pagoDelPeriodo;
                }
            }

            objDefinicionPagos.setDiferenciaEnPagos(desc-objDefinicionPagos.getPagosTrabajador());

            if(objDefinicionPagos.getPagosTrabajador() > 0 ){
                //System.out.println("desc: " + desc);
                //System.out.println("objDefinicionPagos.getPagosTrabajador(): " + objDefinicionPagos.getPagosTrabajador());
                if(desc == objDefinicionPagos.getPagosTrabajador()){
                    objDefinicionPagos.setEstadoDelPago("Completo");
                }else{
                    objDefinicionPagos.setEstadoDelPago("Incompleto");
                    estadoDelPago--;
                }
            }else{
                objDefinicionPagos.setEstadoDelPago("Sin realizar");
                estadoDelPago--;
            }

            fechaLimiteIni = fechaLimiteFin;

            totalPagoTrabajador     += osmfa.prepagoCapital + osmfa.prepagoIntereses;
            totalAportacionPatron   += objDefinicionPagos.getAportacionPatron();
            totalDiferenciaEnPagos  += objDefinicionPagos.getDiferenciaEnPagos();
            totalMoratorios         += objDefinicionPagos.getMoratorios();
            resultados.addElement(objDefinicionPagos);
        }

        if(acumuladoSobrante>0){
            for(int i=(resultados.size()-1); i>0; i--){
                ObjDefinicionPagos objDefinicionPagos = (ObjDefinicionPagos)resultados.get(i) ;

                if(acumuladoSobrante>0){
                    if(acumuladoSobrante > desc){
                        objDefinicionPagos.setPagosTrabajador(desc);
                        objDefinicionPagos.setEstadoDelPago("Completo");
                        acumuladoSobrante -= desc;
                    }else{
                        objDefinicionPagos.setPagosTrabajador(acumuladoSobrante);
                        objDefinicionPagos.setEstadoDelPago("Incompleto");
                        acumuladoSobrante = 0;
                    }
                }
                resultados.set(i, objDefinicionPagos);
                if(acumuladoSobrante<=0)break;
            }
        }

        defPagosResultado.setPagosTrabajador(totalPagoTrabajador);
        defPagosResultado.setAportacionPatron(totalAportacionPatron);
        defPagosResultado.setDiferenciaEnPagos(totalDiferenciaEnPagos);
        defPagosResultado.setMoratorios(totalMoratorios);

        if(estadoDelPago>=0){
            defPagosResultado.setEstadoDelPago("Completos");
        }else{
            defPagosResultado.setEstadoDelPago("Inompletos");
        }

        resultado.put("detalleObjDefinicionPagos", resultados);
        resultado.put("totalObjDefinicionPagos", defPagosResultado);

        return resultado;
    }
    
    public Vector obtenerInfPrestamoUltimosRegistros(int idGrupo,int idPlan, int cantidad) throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            String query = "SELECT * FROM (SELECT participantes.nombreparticipante, prestamos.* FROM participantes,cuentas,prestamos WHERE "+
            "participantes.idGrupo = "+idGrupo+" AND "+
            "participantes.estadoderegistro = 1 AND "+
            "participantes.idparticipante = cuentas.idParticipante AND "+
            "cuentas.plan = "+idPlan+" AND "+
            "cuentas.estatus = 1 AND "+
            "cuentas.idcuenta = prestamos.idcuenta AND "+
            "prestamos.estatus = 2 AND "+
            "prestamos.estadoderegistro = 1 "+
            "ORDER BY prestamos.ID DESC) WHERE ROWNUM <= " + cantidad;

            rst = stmt.executeQuery(query);

            while(rst.next()){
                ObjPrestamo oip = new ObjPrestamo();
                oip.setIdPrestamo(rst.getInt("ID"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setDireccionCorreo(rst.getString("NOMBREPARTICIPANTE"));
                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    public int getNumeroDePagos(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException
    {

        int resultado = 0;
        try
        {

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT prestamos.numerodepagos FROM prestamos WHERE "
                    + " prestamos.idCuenta = " + idCuenta
                    + " AND prestamos.id = " + idPrestamo 
                    + " AND prestamos.estadoDeRegistro = 1");

            if (rst.next())
            {
                resultado = rst.getInt(1);
            }

        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    public void cancelarSolicitudPrestamo(int idCuenta, int folio, int idPrestamo, long fecha) throws SQLException, NamingException, RemoteException{

        try{
            getConexion();
            stmt = conn.createStatement();
            
            stmt.executeUpdate("UPDATE prestamos SET estatus = " + sis.neg.NegConstantes.EstatusPrestamo.Cancelado.getValor() + " WHERE idCuenta = " + idCuenta + " AND folio = " + folio + " AND id = " + idPrestamo + " AND fecha = " + fecha );
        }
        catch (Exception e){
            e.printStackTrace();
        }
        finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public Vector getDescuentosProximoPago(int idGrupo, long aFecha) throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT p.nombreparticipante,p.claveParticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.fechaAplicacion,pr.tasa,pr.comision,pr.numeroDePagos,pr.id,pr.folio,p.idParticipante, ps.porNomina, ps.porLiquidacion, ps.numPagosNomina FROM prestamosSegmentados ps, prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " c.estatus = 1 AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + sis.neg.NegConstantes.EstatusPrestamo.Aplicado.getValor() + " AND " +
                                    " pr.estadoderegistro = 1  AND " +
                                    " ps.id = pr.id AND " +
                                    " ps.estadoderegistro = 1 AND pr.fechaAplicacion <= "+ sis.neg.HerramientasFecha.obtenFinDia(aFecha));

            while(rst.next()){
                ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                ObjPrestamoComplemento objPrestamoComplemento = new ObjPrestamoComplemento();
                
                oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                oip.setClaveParticipante(rst.getString("CLAVEPARTICIPANTE"));
                oip.setIdCuenta(rst.getInt("IDCUENTA"));
                oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                oip.setMonto(rst.getDouble("MONTO"));
                oip.setFecha(rst.getLong("FECHA"));
                oip.setTasa(rst.getString("tasa"));
                oip.setComision(rst.getString("comision"));
                oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                oip.setId(rst.getInt("id"));
                oip.setFolio(rst.getString("folio"));
                oip.setIdParticipante(rst.getInt("idParticipante"));
                oip.setFechaAplicacion(rst.getLong("fechaAplicacion"));
                
                objPrestamoComplemento.setPorNomina(rst.getDouble("porNomina"));
                objPrestamoComplemento.setPorLiquidacion(rst.getDouble("porLiquidacion"));
                objPrestamoComplemento.setNumPagosNomina(rst.getInt("numPagosNomina"));
                
                //Obtener el descuento actual
                //Primero se obtiene el numero de pago a presentar
                
                
                
                oip.setObjPrestamoComplemento(objPrestamoComplemento);
                
                resultado.addElement(oip);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    /**
     * El reporte de descuentos para el caso de Tasa Variable
     * @param idGrupo
     * @param aFecha
     * @return
     * @throws SQLException
     * @throws NamingException 
     */
    
    public Vector getDescuentosProximoPagoTV(int idGrupo, long aFecha) throws SQLException, NamingException {
        Vector resultado = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            
            //Obtener que prestamos se encuentran ya en la tabla movimientos para que sean sujetos a
            //pagar un interes
            int idPrestamo = 0;
            
            Hashtable pestamosEnMovimientos = new Hashtable();
            String consulta = "SELECT m.monto,m.saldo FROM participantes p, cuentas c, movimientos m " +
                                " WHERE p.idGrupo = " + idGrupo + " AND p.estadoDeRegistro = 1 AND p.idParticipante = c.idParticipante " +
                                " AND c.estatus = 1 AND c.estadoDeRegistro = 1 AND c.idCuenta = m.idCuenta AND m.estadoDeRegistro = 1 " +
                                " AND m.tipo = 1007 AND m.monto > 0 AND m.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(aFecha) ;
            rst = stmt.executeQuery(consulta);
            
            while(rst.next()){
                pestamosEnMovimientos.put(""+rst.getInt("saldo"),""+rst.getDouble("monto"));
            }
            
            consulta = "SELECT p.nombreparticipante,p.claveParticipante,c.idcuenta,pr.formadeposito,pr.monto,pr.fecha,pr.fechaAplicacion,pr.tasa,pr.comision,pr.numeroDePagos,pr.id,pr.folio,p.idParticipante FROM prestamos pr,participantes p,cuentas c WHERE " +
                                    " p.idgrupo = " + idGrupo + " AND " +
                                    " p.estadoderegistro = 1 AND " +
                                    " p.idparticipante = c.idparticipante AND " +
                                    " c.estatus = 1 AND " +
                                    " c.estadoderegistro = 1 AND " +
                                    " c.idcuenta = pr.idcuenta AND " +
                                    " pr.estatus = " + sis.neg.NegConstantes.EstatusPrestamo.Aplicado.getValor() + " AND " +
                                    " pr.estadoderegistro = 1";
            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                
                idPrestamo = rst.getInt("id");
                
                if( null != pestamosEnMovimientos.get(""+idPrestamo) ){
                
                    ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                
                    oip.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                    oip.setClaveParticipante(rst.getString("CLAVEPARTICIPANTE"));
                    oip.setIdCuenta(rst.getInt("IDCUENTA"));
                    oip.setFormaDeposito(rst.getString("FORMADEPOSITO"));
                    oip.setMonto(Double.parseDouble((String)pestamosEnMovimientos.get(""+idPrestamo)));
                    oip.setFecha(rst.getLong("FECHA"));
                    oip.setTasa(rst.getString("tasa"));
                    oip.setComision(rst.getString("comision"));
                    oip.setNumeroDePagos(rst.getString("numeroDePagos"));
                    oip.setId(idPrestamo);
                    oip.setFolio(rst.getString("folio"));
                    oip.setIdParticipante(rst.getInt("idParticipante"));
                    oip.setFechaAplicacion(rst.getLong("fechaAplicacion"));
                
                    resultado.addElement(oip);
                }
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public boolean insertarAutorizacionPrestamos(ObjAutorizacionPrestamos objAutPrestamosAux) throws SQLException,NamingException {
		getConexion();

		stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("insert into AUTORIZACIONPRESTAMOS values ("
                                                        + objAutPrestamosAux.getIdPrestamo()
                                                        +", "+ objAutPrestamosAux.getFecha() 
                                                        +", "+ objAutPrestamosAux.getIdUsuarioClienteN1()
                                                        +", "+ objAutPrestamosAux.getEstatusPrestamoN1()
                                                        +", '"+objAutPrestamosAux.getMotivoN1() +"'"
                                                        +", "+ objAutPrestamosAux.getIdUsuarioClienteN2()
                                                        +", "+ objAutPrestamosAux.getEstatusPrestamoN2()
                                                        +", '"+objAutPrestamosAux.getMotivoN2() +"'"
                                                        +", "+ objAutPrestamosAux.getIdUsuarioClienteN3()
                                                        +", "+ objAutPrestamosAux.getEstatusPrestamoN3()
                                                        +", '"+objAutPrestamosAux.getMotivoN3() +"', 1)");
			exito = true;
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}
    
    public boolean actualizaAutorizacionPrestamosN2(ObjAutorizacionPrestamos objAutPrestamosAux) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();  

	boolean exito = false;
        try {
            stmt.executeUpdate("update AUTORIZACIONPRESTAMOS set "
                    + "ID_USUARIOCLIENTE_N2="+objAutPrestamosAux.getIdUsuarioClienteN2() +", "
                    + "ESTATUSPRESTAMO_N2="+objAutPrestamosAux.getEstatusPrestamoN2()  +", "
                    + "MOTIVO_N2='"+ objAutPrestamosAux.getMotivoN2() +"' "
                    + "where IDPRESTAMO="+ objAutPrestamosAux.getIdPrestamo() +" and ESTADODEREGISTRO=1");
                        exito=true;
            } catch (Exception e) {
            e.printStackTrace();
            } finally {
		returnConexion(conn,ps,rst,stmt);
            }
            return exito;
    }
    
    public boolean actualizaAutorizacionPrestamosN3(ObjAutorizacionPrestamos objAutPrestamosAux) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();  

	boolean exito = false;
        try {
            stmt.executeUpdate("update AUTORIZACIONPRESTAMOS set "
                    + "ID_USUARIOCLIENTE_N3="+objAutPrestamosAux.getIdUsuarioClienteN3() +", "
                    + "ESTATUSPRESTAMO_N3="+objAutPrestamosAux.getEstatusPrestamoN3()  +", "
                    + "MOTIVO_N3='"+ objAutPrestamosAux.getMotivoN3() +"' "
                    + "where IDPRESTAMO="+ objAutPrestamosAux.getIdPrestamo() +" and ESTADODEREGISTRO=1");
                        exito=true;
            } catch (Exception e) {
            e.printStackTrace();
            } finally {
		returnConexion(conn,ps,rst,stmt);
            }
            return exito;
    }
    public int obtieneEstatusPretamos(int idPrestamo, String estatusPrestamo) throws SQLException, NamingException, RemoteException{
        int resultado = 0;
        try
        {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("select "+ estatusPrestamo +" from AUTORIZACIONPRESTAMOS where IDPRESTAMO="+ idPrestamo +" and ESTADODEREGISTRO=1");
            if (rst.next())
            {
                resultado = rst.getInt(1);
            }

        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
  
    public boolean actualizarSobretasaPrestamo(Vector datArchivoSobretasa) throws SQLException, NamingException {
        boolean resultado = false;
        try{
            getConexion();
            ps = conn.prepareStatement("UPDATE PRESTAMOS SET TASA = ? WHERE id = ? and estadoDeRegistro = 1");
            for (int i=0; i<datArchivoSobretasa.size(); i++){
                DatInformacionTasa oip = (DatInformacionTasa)datArchivoSobretasa.elementAt(i);
                ps.setDouble(1, oip.getTasa());
                ps.setInt(2, oip.getIdPrestamo());
                ps.addBatch();
            }
            ps.executeBatch();
            resultado = true;   
        }catch(Exception e){
            e.printStackTrace();
            System.out.println("Error Consulta : "+ consultaSQL );
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
         return resultado;
    }
    
    public boolean actualizarPagosPrestamo(Vector datArchivoPagos) throws SQLException, NamingException {
        boolean resultado = false;
        try{
            getConexion();
            ps = conn.prepareStatement("UPDATE PRESTAMOS SET NUMERODEPAGOS = ? WHERE id = ? and estadoDeRegistro = 1");
            for (int i=0; i<datArchivoPagos.size(); i++){
                DatInformacionPagos oip = (DatInformacionPagos)datArchivoPagos.elementAt(i);
                ps.setInt(1, oip.getPagos());
                ps.setInt(2, oip.getIdPrestamo());
                ps.addBatch();
            }
            ps.executeBatch();
            resultado = true;   
        }catch(Exception e){
            e.printStackTrace();
            System.out.println("Error Consulta : "+ consultaSQL );
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
         return resultado;
    }

    public void marcarPrestamosComoPagadosEnPrepago(Vector datArchivoPagos) throws SQLException, NamingException {

        Vector infoPrestamos = new Vector();
        Vector infoPrestamosConSaldo = new Vector();
        try {
            getConexion();

            ps = conn.prepareStatement("SELECT monto,id from prestamos WHERE idcuenta=? AND estadoderegistro=1");

            for (int i = 0; i < datArchivoPagos.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) datArchivoPagos.elementAt(i);
                ps.setInt(1, objPrepago.getIdCuenta());
                rst = ps.executeQuery();

                while (rst.next()) {
                    ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                    oip.setMonto(rst.getDouble("monto"));
                    oip.setIdPrestamo(rst.getInt("id"));
                    oip.setIdCuenta(objPrepago.getIdCuenta());
                    infoPrestamos.addElement(oip);
                }
                ps.clearParameters();
            }

            int tipo = 0;
            ps = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND saldo = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            for (int i = 0; i < infoPrestamos.size(); i++) {
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) infoPrestamos.elementAt(i);
                ps.setInt(1, oip.getIdCuenta());
                ps.setInt(2, oip.getIdPrestamo());
                rst = ps.executeQuery();

                while (rst.next()) {
                    tipo = rst.getInt("tipo");
                    switch (tipo) {
                        case 1008:
                            oip.setSaldoIntPrestamo(rst.getDouble(1));
                            break;
                        case 1018:
                            oip.setMontoPagoCapital(rst.getDouble(1));
                            break;
                        case 1019:
                            oip.setMontoPagoInteres(rst.getDouble(1));
                            break;
                        case 1020:
                            oip.setMontoPagoExcedidoCapital(rst.getDouble(1));
                            break;
                        case 1021:
                            oip.setMontoPagoExcedidoInteres(rst.getDouble(1));
                            break;
                        default:
                            break;
                    }

                }
                infoPrestamosConSaldo.addElement(oip);
                ps.clearParameters();
            }

            ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=? WHERE ID=?");
            for (int i = 0; i < infoPrestamosConSaldo.size(); i++) {
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) infoPrestamosConSaldo.elementAt(i);
                double saldoPrestamo = oip.getMonto() + oip.getSaldoIntPrestamo() - oip.getSaldoPrepagos();
                //La actualización del préstamos a PAGADO sólamente se dará si está liquidado
                if (saldoPrestamo <= 0.01) {
                    ps.setInt(1, NegConstantes.SolicitudPrestamos.PAGADA);
                    ps.setInt(2, oip.getIdPrestamo());
                    ps.addBatch();
                }
            }

            ps.executeBatch();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void marcarPrestamosComoPagados(Vector prestamosPagados) throws SQLException, NamingException {

        getConexion();
        ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=? WHERE ID=?");

        try{
            for(int i=0; i<prestamosPagados.size(); i++ ){
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)prestamosPagados.elementAt(i);
                ps.setInt(1, NegConstantes.SolicitudPrestamos.PAGADA);
                ps.setInt(2, oip.getIdPrestamo());
                ps.addBatch();
            }

            ps.executeBatch();
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }
 
    public Vector obtenerInfGralPrestamos(int idGrupo,int estatus,String plan) throws SQLException, NamingException {
        Vector resultado = new Vector();
        ResultSet rst2 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        int tipo = 0;

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement ("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND saldo = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            String consulta = "SELECT participantes.claveparticipante,participantes.nombreparticipante, prestamos.idcuenta, prestamos.fecha, " +
                                    " prestamos.monto,prestamos.tasa,prestamos.numerodepagos,prestamos.id,prestamos.id_anterior,prestamos.id_descripcion,"+
                                    "prestamos.fechaaplicacion, participantes.idParticipante FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + 
                                    " order by participantes.nombreparticipante ASC";

            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                oip.setClaveParticipante(rst.getString("claveparticipante"));
                oip.setNombreParticipante(rst.getString("nombreparticipante"));
                oip.setIdCuenta(rst.getInt("idcuenta"));
                oip.setFecha(rst.getLong("fecha"));
                oip.setMonto(rst.getDouble("monto"));
                oip.setTasa(rst.getDouble("tasa"));
                oip.setNumeroDePagos(rst.getInt("numerodepagos"));
                oip.setIdPrestamo(rst.getInt("id"));
                oip.setIdPrestamoAnterior(rst.getString("id_anterior"));
                oip.setIdTipoPrestamo(rst.getInt("id_descripcion"));
                oip.setFechaAplicacion(rst.getLong("fechaaplicacion"));
                oip.setIdParticipante(rst.getInt("idParticipante"));

                ps.setInt(1, oip.getIdCuenta());
                ps.setInt(2, oip.getIdPrestamo());
                rst2 = ps.executeQuery();

                while(rst2.next()){
                    tipo = rst2.getInt("tipo");
                    switch(tipo){
                                case 1008: oip.setSaldoIntPrestamo(rst2.getDouble(1));break;
                                case 1018: oip.setMontoPagoCapital(rst2.getDouble(1));break;
                                case 1019: oip.setMontoPagoInteres(rst2.getDouble(1));break;
                                case 1020: oip.setMontoPagoExcedidoCapital(rst2.getDouble(1));break;
                                case 1021: oip.setMontoPagoExcedidoInteres(rst2.getDouble(1));break;
                                default: break;
                    }
                    
                }
                ps.clearParameters();
                resultado.addElement(oip);
            }
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
        }
        return resultado;
    }

    public void marcarPrestamosComoPagadosEnPrepagoBatch(ArrayList prepagos) throws SQLException, NamingException {

        Vector infoPrestamos = new Vector();
        Vector infoPrestamosConSaldo = new Vector();
        try {
            getConexion();

            ps = conn.prepareStatement("SELECT monto,id from prestamos WHERE idcuenta=? AND estadoderegistro=1");

            for (int i=0; i<prepagos.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) prepagos.get(i);
                ps.setInt(1, objPrepago.getIdCuenta());
                rst = ps.executeQuery();

                while (rst.next()) {
                    ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                    oip.setMonto(rst.getDouble("monto"));
                    oip.setIdPrestamo(rst.getInt("id"));
                    oip.setIdCuenta(objPrepago.getIdCuenta());
                    infoPrestamos.addElement(oip);
                }
                ps.clearParameters();
            }

            int tipo = 0;
            ps = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND saldo = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            for (int i = 0; i < infoPrestamos.size(); i++) {
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) infoPrestamos.elementAt(i);
                ps.setInt(1, oip.getIdCuenta());
                ps.setInt(2, oip.getIdPrestamo());
                rst = ps.executeQuery();

                while (rst.next()) {
                    tipo = rst.getInt("tipo");
                    switch (tipo) {
                        case 1008:
                            oip.setSaldoIntPrestamo(rst.getDouble(1));
                            break;
                        case 1018:
                            oip.setMontoPagoCapital(rst.getDouble(1));
                            break;
                        case 1019:
                            oip.setMontoPagoInteres(rst.getDouble(1));
                            break;
                        case 1020:
                            oip.setMontoPagoExcedidoCapital(rst.getDouble(1));
                            break;
                        case 1021:
                            oip.setMontoPagoExcedidoInteres(rst.getDouble(1));
                            break;
                        default:
                            break;
                    }

                }
                infoPrestamosConSaldo.addElement(oip);
                ps.clearParameters();
            }

            ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=? WHERE ID=?");
            for (int i = 0; i < infoPrestamosConSaldo.size(); i++) {
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) infoPrestamosConSaldo.elementAt(i);
                double saldoPrestamo = oip.getMonto() + oip.getSaldoIntPrestamo() - oip.getSaldoPrepagos();
                //La actualización del préstamos a PAGADO sólamente se dará si está liquidado
                if (saldoPrestamo <= 0.01) {
                    ps.setInt(1, NegConstantes.SolicitudPrestamos.PAGADA);
                    ps.setInt(2, oip.getIdPrestamo());
                    ps.addBatch();
                }
            }
            
            ps.executeBatch();
        } catch (SQLException e) {
            Logger.getLogger(MbdPrestamos.class).error("Error en metodo: marcarPrestamosComoPagadosEnPrepagoBatch(ArrayList prepagos) cause:" + e.getMessage(), e);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    //MONEXCAMBIOS8 NUEVO MÉTODO EN DONDE VA A TOMAR LOS PAGOS QUE NO ESTÁN REFERENCIADOS PARA EL TEMA E LA LIQUIDACIÓN DE LOS PRÉSTAMOS 12/10/18 PCC
    public void marcarPrestamosNoIdentificadosComoPagadosEnPrepago (Vector prepagos) throws SQLException, NamingException {

        Vector infoPrestamos = new Vector();
        Vector infoPrestamosConSaldo = new Vector();
        try {
            getConexion();

            ps = conn.prepareStatement("SELECT monto,id from prestamos WHERE idcuenta=? AND estadoderegistro=1");

            for (int i=0; i<prepagos.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) prepagos.get(i);
                ps.setInt(1, objPrepago.getIdCuenta());
                rst = ps.executeQuery();

                while (rst.next()) {
                    ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                    oip.setMonto(rst.getDouble("monto"));
                    oip.setIdPrestamo(rst.getInt("id"));
                    oip.setIdCuenta(objPrepago.getIdCuenta());
                    infoPrestamos.addElement(oip);
                }
                ps.clearParameters();
            }

            int tipo = 0;
            ps = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            for (int i = 0; i < infoPrestamos.size(); i++) {
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) infoPrestamos.elementAt(i);
                ps.setInt(1, oip.getIdCuenta());
                
                rst = ps.executeQuery();

                while (rst.next()) {
                    tipo = rst.getInt("tipo");
                    switch (tipo) {
                        case 1008:
                            oip.setSaldoIntPrestamo(rst.getDouble(1));
                            break;
                        case 1018:
                            oip.setMontoPagoCapital(rst.getDouble(1));
                            break;
                        case 1019:
                            oip.setMontoPagoInteres(rst.getDouble(1));
                            break;
                        case 1020:
                            oip.setMontoPagoExcedidoCapital(rst.getDouble(1));
                            break;
                        case 1021:
                            oip.setMontoPagoExcedidoInteres(rst.getDouble(1));
                            break;
                        default:
                            break;
                    }

                }
                infoPrestamosConSaldo.addElement(oip);
                ps.clearParameters();
            }

            ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=? WHERE idCuenta=?");
            for (int i = 0; i < infoPrestamosConSaldo.size(); i++) {
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) infoPrestamosConSaldo.elementAt(i);
                double saldoPrestamo = oip.getMonto() + oip.getSaldoIntPrestamo() - oip.getSaldoPrepagos();
                //La actualización del préstamos a PAGADO sólamente se dará si está liquidado
                if (saldoPrestamo <= 0.01) {
                    ps.setInt(1, NegConstantes.SolicitudPrestamos.PAGADA);
                    ps.setInt(2, oip.getIdCuenta());
                    ps.addBatch();
                }
            }
            
            ps.executeBatch();
        } catch (SQLException e) {
            Logger.getLogger(MbdPrestamos.class).error("Error en metodo: marcarPrestamosComoPagadosEnPrepago(ArrayList prepagos) cause:" + e.getMessage(), e);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public void insertaOActualizaInformacionParticipante(String consultaSelect, String consultaInsert, String consultaUpdate, PreparedStatement ps, String idParticipante,int idTipoInformacion, String maximoAPrestar) throws SQLException{
        ps = conn.prepareStatement(consultaSelect);
        ps.setString(1, idParticipante);
        ps.setInt(2, idTipoInformacion);
        rst = ps.executeQuery();
        boolean existe = rst.next();
        
        if(existe){
            ps = conn.prepareStatement(consultaUpdate);
            ps.setString(1, maximoAPrestar);
            ps.setString(2, idParticipante);
            ps.setInt(3, idTipoInformacion);
            ps.executeUpdate();
        }else{
            ps = conn.prepareStatement(consultaInsert);
            ps.setInt(1,Integer.parseInt(idParticipante));
            ps.setInt(2,idTipoInformacion);
            ps.setString(3,maximoAPrestar);
            ps.executeUpdate();
        }
    }
 
    public Vector obtenerInfGralPrestamosNoIdentificados(int idGrupo,int estatus,String plan) throws SQLException, NamingException {
        Vector resultado = new Vector();
        ResultSet rst2 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        int tipo = 0;

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement ("SELECT SUM(monto),tipo FROM movimientos WHERE idCuenta = ? AND tipo IN(1008,1018,1019,1020,1021) AND estadoDeRegistro = 1 GROUP BY tipo");

            String consulta = "SELECT participantes.claveparticipante,participantes.nombreparticipante, prestamos.idcuenta, prestamos.fecha, " +
                                    " prestamos.monto,prestamos.tasa,prestamos.numerodepagos,prestamos.id,prestamos.id_anterior,prestamos.id_descripcion,"+
                                    "prestamos.fechaaplicacion, participantes.idParticipante FROM participantes,cuentas,prestamos WHERE " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.plan = '" + plan + "' AND " +
                                    " cuentas.idcuenta = prestamos.idcuenta AND " +
                                    " prestamos.estadoderegistro = 1 AND " +
                                    " prestamos.estatus = " + estatus + 
                                    " order by participantes.nombreparticipante ASC";

            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                ObjInfoGralPrestamo oip = new ObjInfoGralPrestamo();
                oip.setClaveParticipante(rst.getString("claveparticipante"));
                oip.setNombreParticipante(rst.getString("nombreparticipante"));
                oip.setIdCuenta(rst.getInt("idcuenta"));
                oip.setFecha(rst.getLong("fecha"));
                oip.setMonto(rst.getDouble("monto"));
                oip.setTasa(rst.getDouble("tasa"));
                oip.setNumeroDePagos(rst.getInt("numerodepagos"));
                oip.setIdPrestamo(rst.getInt("id"));
                oip.setIdPrestamoAnterior(rst.getString("id_anterior"));
                oip.setIdTipoPrestamo(rst.getInt("id_descripcion"));
                oip.setFechaAplicacion(rst.getLong("fechaaplicacion"));
                oip.setIdParticipante(rst.getInt("idParticipante"));

                ps.setInt(1, oip.getIdCuenta());
                rst2 = ps.executeQuery();

                while(rst2.next()){
                    tipo = rst2.getInt("tipo");
                    switch(tipo){
                                case 1008: oip.setSaldoIntPrestamo(rst2.getDouble(1));break;
                                case 1018: oip.setMontoPagoCapital(rst2.getDouble(1));break;
                                case 1019: oip.setMontoPagoInteres(rst2.getDouble(1));break;
                                case 1020: oip.setMontoPagoExcedidoCapital(rst2.getDouble(1));break;
                                case 1021: oip.setMontoPagoExcedidoInteres(rst2.getDouble(1));break;
                                default: break;
                    }
                    
                }
                ps.clearParameters();
                resultado.addElement(oip);
            }
        }catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
        }
        return resultado;
    }

    public void marcarPrestamosNoIdentificadosComoPagados(Vector prestamosPagados) throws SQLException, NamingException {

        getConexion();
        ps = conn.prepareStatement("UPDATE PRESTAMOS SET ESTATUS=? WHERE IDCUENTA=?");

        try{
            for(int i=0; i<prestamosPagados.size(); i++ ){
                ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)prestamosPagados.elementAt(i);
                ps.setInt(1, NegConstantes.SolicitudPrestamos.PAGADA);
                ps.setInt(2, oip.getIdCuenta());
                ps.addBatch();
            }

            ps.executeBatch();
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    }

    /**
     * Este método es una alternativa al método existente que guardará en un
     * arreglo los elementos que deban de ser actualizados y en otro los que
     * deban de ser insertados para que se procesen por separado
     */
    public void actualizarMaximoAPrestarPorCSV(int idGrupo, Vector elementos) throws SQLException, NamingException, RemoteException {
        try {
            getConexion();
            stmt = conn.createStatement();

            String numeroEmpleado = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 82);
            String idParticipante = "";

            Vector elementosAActualizar = new Vector();
            Vector elementosAInsertar = new Vector();

            ps = conn.prepareStatement("SELECT * FROM INFORMACIONPARTICIPANTES WHERE idParticipante = ? AND ID_TIPO=? AND estadoDeRegistro = 1 ");
            for (int i = 0; i < elementos.size(); i++) {
                DatMaximoAPrestar datMaximoAPrestar = (DatMaximoAPrestar) elementos.elementAt(i);
                if (numeroEmpleado.equals("idParticipante")) {
                    idParticipante = datMaximoAPrestar.getClave();
                } else {
                    consultaSQL = "SELECT MAX(participantes.idParticipante) FROM participantes "
                            + " WHERE participantes.estadoDeRegistro = 1"
                            + " AND participantes.claveParticipante = '" + datMaximoAPrestar.getClave() + "'"
                            + " AND participantes.idGrupo = " + idGrupo;
                    rst = stmt.executeQuery(consultaSQL);
                    if (rst.next()) {
                        idParticipante = rst.getString(1);
                    }
                }
                ps.setString(1, idParticipante);
                ps.setInt(2, sis.neg.NegConstantes.InformacionParticipante.MAXIMO_A_PRESTAR);
                rst = ps.executeQuery();
                if (rst.next()) {
                    DatMaximoAPrestar datMaximoAPrestarActualizar = new DatMaximoAPrestar();
                    datMaximoAPrestarActualizar.setClave(idParticipante);
                    datMaximoAPrestarActualizar.setMonto(datMaximoAPrestar.getMonto());
                    elementosAActualizar.add(datMaximoAPrestarActualizar);
                } else {
                    DatMaximoAPrestar datMaximoAPrestarInsertar = new DatMaximoAPrestar();
                    datMaximoAPrestarInsertar.setClave(idParticipante);
                    datMaximoAPrestarInsertar.setMonto(datMaximoAPrestar.getMonto());
                    elementosAInsertar.add(datMaximoAPrestarInsertar);
                }
            }
            
            // Se separa en 2 consultas, no porque sea más óptimo sino porque esta consulta estaba teniendo problemas para cambiar los montos.
            // Supusimos que es porque se terminaba las conexiones al estar reutilizando la misma conexión.
            ps = conn.prepareStatement("UPDATE INFORMACIONPARTICIPANTES SET valor = ? WHERE idParticipante = ? AND ID_TIPO=?");
            for (int i = 0; i < elementosAActualizar.size(); i++) {
                DatMaximoAPrestar datMaximoAPrestar = (DatMaximoAPrestar) elementosAActualizar.elementAt(i);
                ps.setString(1, ""+datMaximoAPrestar.getMonto());
                ps.setString(2, datMaximoAPrestar.getClave());
                ps.setInt(3, sis.neg.NegConstantes.InformacionParticipante.MAXIMO_A_PRESTAR);
                ps.addBatch();
            }
            ps.executeBatch();
            
            ps = conn.prepareStatement("INSERT INTO INFORMACIONPARTICIPANTES (IDPARTICIPANTE, ID_TIPO, VALOR, ESTADODEREGISTRO) VALUES (?,?,?,1)");
            for (int i = 0; i < elementosAInsertar.size(); i++) {
                DatMaximoAPrestar datMaximoAPrestar = (DatMaximoAPrestar) elementosAInsertar.elementAt(i);
                ps.setString(1,datMaximoAPrestar.getClave());
                ps.setInt(2,sis.neg.NegConstantes.InformacionParticipante.MAXIMO_A_PRESTAR);
                ps.setString(3,""+datMaximoAPrestar.getMonto());
                ps.addBatch();
            }
            ps.executeBatch();
            
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
}
