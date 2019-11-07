package sis.ejb;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.rmi.*;
import java.sql.PreparedStatement;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.util.Date;
import java.util.ArrayList;
import java.util.HashMap;
import javax.naming.NamingException;
import java.util.Hashtable;
import java.util.List;
import sis.dat.*;
import sis.obj.ObjArchivo;
import sis.obj.ObjArchivoAportacion;
import sis.obj.ObjElementoCargaInicial;
import sis.obj.ObjElementoPago;
import sis.obj.ObjGrupo;
import sis.obj.ObjInsertaAportacion;

/**
 * <p>
 * Title: </p>
 * <p>
 * Description: </p>
 * <p>
 * Copyright: Copyright (c) 2006</p>
 * <p>
 * Company: </p>
 *
 * @author not attributable
 * @version 1.0
 */
public interface EjbAportacionRemote extends EJBObject {

    public Vector verificarParticipantesFaltantes(int idGrupo, String plan,
            Vector elementoAportacion) throws
            SQLException, NamingException, RemoteException;

    public ArrayList verificarParticipantesFaltantesArrayList(int idGrupo, String plan,
            ArrayList elementoAportacion) throws
            SQLException, NamingException, RemoteException;

    public void insertaAportacionesExtraordinarias(Vector movimientos,
            Hashtable parametros) throws SQLException, NamingException,
            RemoteException;

    public Hashtable verificarReingresos(int idGrupo, String plan,
            Vector elementosArchivo) throws
            SQLException, NamingException, RemoteException;

    public HashMap verificarReingresosArrayList(int idGrupo, String plan,
            ArrayList elementosArchivo) throws
            SQLException, NamingException, RemoteException;

   public void aportarNormal(int idGrupo, Vector normales, Vector reingresos, Vector nuevosTodo, java.util.Date fecha, String plan, String actualizarNombres) throws SQLException, NamingException, RemoteException;

    public void aportarNormalArrayList(int idGrupo, ArrayList normales, ArrayList reingresos,
            ArrayList nuevosTodo, Date fecha, String plan,
            String actualizarNombres) throws SQLException,
            NamingException, RemoteException;

    public void aportarInfonavit(int idGrupo, Vector elementosArchivo, Date fecha, String plan) throws SQLException,
            NamingException, RemoteException;

    public void actualizarInfonavit(int idGrupo, Vector elementosArchivo, Date fecha) throws SQLException,
            NamingException, RemoteException;

    public String actualizarInfonavit(DatAportacionInfonavit datAportacionInfonavit, int idParticipante) throws SQLException,
            NamingException, RemoteException;

    public void aportarConPrepago(Hashtable prepagos, ObjGrupo objGrupo,
            Date fecha, String plan) throws SQLException,
            NamingException, RemoteException;

    public void aportarConPrepagoArrayList(Hashtable prepagos, ObjGrupo objGrupo,
            Date fecha, String plan) throws SQLException,
            NamingException, RemoteException;

    public void aportarParticipanteNoIdentificado(Vector participantesNoIdentificados,
            int idGrupo, String plan) throws
            SQLException, NamingException, RemoteException;

    public String verificaParticipantesAportacionesPensionesPLSQL(final int ID_GRUPO, final String plan, final String NOMBRE_ARCHIVO) throws SQLException, RemoteException, NamingException;

    public void aportacionPensionesPLSQL(final int ID_GRUPO, final String plan, final String NOMBRE_ARCHIVO, long fecha) throws SQLException, RemoteException, NamingException;

    public boolean insertaArchivoTemporal(ObjArchivo objArchivo) throws NamingException, SQLException, FileNotFoundException, RemoteException;

    public ArrayList leerArchivo(String nombreArchivo) throws SQLException, NamingException, IOException, RemoteException;

    public void insertaClasificacionSeg(PreparedStatement ps2Clasif, int idParticipante, int idGrupo, String claveParticipante, Hashtable parametros) throws SQLException, RemoteException, NamingException;

    public ArrayList traerSolicitudesAportacion(int idGrupo, long fechaAplicacion) throws SQLException, RemoteException, NamingException;

    public HashMap traerSolicitudAportacionPorStatus(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public ObjArchivoAportacion traerSolicitudAportacion(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public void enviarSolicitudesAportacionAProcesamiento(int idGrupo, int idArchivo, long fechaAportacion) throws SQLException, RemoteException, NamingException;

    public void rechazarSolicitudesAportacion(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public ArrayList traerArchivosParaRevisionDeSolicitudAportacion(int estatus) throws SQLException, RemoteException, NamingException;
    
    public ArrayList traerElementosParaRevisionDeSolicitudAportacion(int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;

    public void cambiarEstatusElementosAportacion(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;

    public void actualizarSolicitudesAportacion(int idGrupo, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;

    public ObjInsertaAportacion verificarReingresosPorSolicitud(int idGrupo, String plan, ArrayList elementosAportacion) throws SQLException, NamingException, RemoteException;

    public void aportarNormalBatch(int idGrupo, ObjInsertaAportacion objInsertaAportacion, java.util.Date fecha, String plan, String actualizarNombres,int idArchivo) throws SQLException, NamingException, RemoteException;

    public ObjArchivoAportacion sumaTotalArchivoAportacion(int idArchivo) throws SQLException, RemoteException, NamingException;

     // AQUI EMPIEZA LOS NUEVOS METODOS QUE APUNTEN A LA NUEVA TABLA CARGA_INICIAL
    public ObjElementoCargaInicial traerSolicitudAportacionCargaInicial(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public HashMap traerSolicitudAportacionPorStatusCargaInicial(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public ArrayList traerArchivosParaRevisionDeSolicitudCargaInicial(int estatus) throws SQLException, RemoteException, NamingException;

    public void cambiarEstatusElementosCargaInicial(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;

    public ArrayList traerElementosParaRevisionDeCargaInicial(int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;

//    public void aportarNormalCargaInicial(int idGrupo, ArrayList arrElementoCargaInicial, java.util.Date fecha, String plan, String actualizarNombres) throws SQLException, NamingException, RemoteException;
    public ArrayList consultaRepetidosCargaInicial(int idArchivo, int idGrupo) throws SQLException, RemoteException, NamingException;

    public ArrayList consultaRepetidosCargaInicialYParticipantes(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public String cambiarObservacionesCargaInicial(String observaciones, int idArchivo) throws SQLException, RemoteException, NamingException;

    public int cambiarEstatusYObservacionesCargaInicial(String observaciones, int estatus, int idArchivo, ArrayList elementos) throws SQLException, RemoteException, NamingException;

    public void cambiarEstatusArchivoAportacion(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;
    
     public void cambiarEstatusElementosPagos(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException;

    public void aportarNormalCargaInicial(int idGrupo, int idArchivo, ArrayList arrElementoCargaInicial, java.util.Date fecha, String plan, String actualizarNombres) throws SQLException, NamingException, RemoteException;

    public int cambiarEstatusYObservacionesVerificacionAportacion(String observaciones, int estatus, int idArchivo, ArrayList elementos) throws SQLException, RemoteException, NamingException;

    public int[] contarElementosAportados(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;

    public int[] contarElementosAportadosAntesDeFecha(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;
    
    public HashMap traerSolicitudAportacionPorStatusPago(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException;
    
    public void insertaVerificacionAportacionPorBatch(Vector elementosAportacion, String nombreArchivo, int idGrupo) throws SQLException, RemoteException, NamingException;
    
    public void insertaVerificacionCargaInicialPorBatch(Vector elementosAportacion, String nombreArchivo, int idGrupo) throws SQLException, RemoteException, NamingException;
    
    public void insertaVerificacionPagosPorBatch(Vector elementosAportacion, String nombreArchivo, int idGrupo) throws SQLException, RemoteException, NamingException;

}
