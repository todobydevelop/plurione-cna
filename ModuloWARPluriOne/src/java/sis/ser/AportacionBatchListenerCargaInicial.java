/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.ser;

import java.util.Date;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

import java.lang.reflect.*;
import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashSet;
import java.util.Hashtable;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.naming.NamingException;
import org.apache.log4j.Logger;
import sis.ejb.AccesoEJB;
import sis.ejb.EjbAportacionRemote;
import sis.neg.NegConstantes;
import sis.obj.ObjArchivoAportacion;
import sis.obj.ObjElementoArchivoAportacion;
import sis.obj.ObjElementoCargaInicial;
import sis.obj.ObjInsertaAportacion;

/**
 *
 * @author Plurione
 */
public class AportacionBatchListenerCargaInicial implements Runnable {

    ArrayList errroresDatos;
    ArrayList elementosValidados;
    ArrayList elementosConError;
    ArrayList elementosReingresos;
    ArrayList elementosNormales;
    ArrayList elementosNuevos;
    ArrayList elementosPrepago;
    ArrayList archivosConError;

    public void run() {

        EjbAportacionRemote ear = new AccesoEJB().inicializaEjbAportacion();
        String plan = "3";//Sólamente se podrá usar esta funcionalidad para cajas de ahorro por ahora.
        //TODO: De ser necesario incluir otro plan tendrá que enviarse de alguna manera al proceso.

        try {
//            InitialContext ic = new InitialContext();
//            TimerManager tm = (TimerManager) ic.lookup("java:comp/env/tm/TimerManager");
//            tm.scheduleAtFixedRate(new TestTimerListener(), 0, 10 * 1000);
//out.println("<h4>Timer scheduled! Check sysout</h4>");

            //Se obtienen todos los grupos que tengan solicitudes de aportacion
            ArrayList listaArchivosSolicitud = ear.traerArchivosParaRevisionDeSolicitudAportacion(NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION);

//             ArrayList listaArchivosEnProceso = ear.traerArchivosEnProcesoDeSolicitudAportacion(NegConstantes.SolicitudAportacion.ARCHIVO_ENPROCESO);
            for (int i = 0; i < listaArchivosSolicitud.size(); i++) {

                ObjArchivoAportacion objArchivoAportacion = (ObjArchivoAportacion) listaArchivosSolicitud.get(i);

                elementosValidados = new ArrayList();
                elementosConError = new ArrayList();
                errroresDatos = new ArrayList();
                archivosConError = new ArrayList();

                if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION) {

                    ear.cambiarEstatusArchivoAportacion(listaArchivosSolicitud, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ENPROCESO);

//                ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();
//                ObjElementoArchivoAportacion objElementoArchivoAportacion = new ObjElementoArchivoAportacion();
                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objArchivoAportacion.getIdGrupo());
                    long t1 = System.currentTimeMillis();

                    ArrayList elementosRepetidosCargaInicial = ear.consultaRepetidosCargaInicial(objArchivoAportacion.getIdArchivo(), objArchivoAportacion.getIdGrupo());
//                Hashtable parametrosEtiquetas = null;
//                if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {
//                    parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objArchivoAportacion.getIdGrupo());
//                }

                    long t2 = System.currentTimeMillis();

                    t1 = t2;
                    if (elementosRepetidosCargaInicial.size() > 0) {

                        String errorRepetidos = "HAY " + elementosRepetidosCargaInicial.size() + " ELEMENTOS REPETIDOS EN LA CARGA INICIAL";
                        //TODO: Cambiar el estatus al archivo por ARCHIVO_ERROR
                        archivosConError.add(objArchivoAportacion);
                        ear.cambiarEstatusArchivoAportacion(archivosConError, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ERROR);
                        ear.cambiarEstatusYObservacionesCargaInicial(errorRepetidos, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objArchivoAportacion.getIdArchivo(), elementosRepetidosCargaInicial);

                        t1 = t2;

                    } else {

                        ArrayList elementosRepetidosCargaInicialYParticipantes = ear.consultaRepetidosCargaInicialYParticipantes(objArchivoAportacion.getIdArchivo(), objArchivoAportacion.getIdGrupo());

                        t2 = System.currentTimeMillis();

                        t1 = t2;
                        if (elementosRepetidosCargaInicialYParticipantes.size() > 0) {

                            String errorRepetidosCargaYParticipantes = "HAY CLAVES REPETIDAS EN AMBAS TABLAS: PARTICIPANTES Y CARGA INICIAL";
                            archivosConError.add(objArchivoAportacion);
                            ear.cambiarEstatusArchivoAportacion(archivosConError, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ERROR);
                            ear.cambiarEstatusYObservacionesCargaInicial(errorRepetidosCargaYParticipantes, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objArchivoAportacion.getIdArchivo(), elementosRepetidosCargaInicialYParticipantes);
                            t2 = System.currentTimeMillis();

                            t1 = t2;
                        } else {

                            ArrayList listaElementosSolicitudCarga = ear.traerElementosParaRevisionDeCargaInicial(objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                            t2 = System.currentTimeMillis();
                            t1 = t2;

                            ear.aportarNormalCargaInicial(objArchivoAportacion.getIdGrupo(), objArchivoAportacion.getIdArchivo(), listaElementosSolicitudCarga, new Date(objArchivoAportacion.getFechaAplicacion()), plan, null);
                            t2 = System.currentTimeMillis();
                            t1 = t2;

                        }
                    }
                } //SI EL ARCHIVO ESTA EN REVISION
            }//FIN DEL FOR DE ARCHIVOS EN REVISION

            System.out.println("Sale de ciclo");
        } catch (SQLException ex) {
            Logger.getLogger(AportacionBatchListenerCargaInicial.class).error("Error en el proceso de carga inicial por batch", ex);
        } catch (RemoteException ex) {
            Logger.getLogger(AportacionBatchListenerCargaInicial.class).error("Error en el proceso de carga inicial por batch", ex);
        } catch (NamingException ex) {
            Logger.getLogger(AportacionBatchListenerCargaInicial.class).error("Error en el proceso de carga inicial por batch", ex);
        }
//        AportacionBatchListener objAportacionBatchListener = new AportacionBatchListener();
//      objAportacionBatchListener.validarElementoArchivoAportacion();
//        
    }

}
