/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.ser;

import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.Hashtable;
import java.util.logging.Level;

import javax.naming.NamingException;
import org.apache.log4j.Logger;
import sis.ejb.AccesoEJB;
import sis.ejb.EjbAportacionRemote;
import sis.neg.NegConstantes;
import sis.obj.ObjArchivoAportacion;
import sis.obj.ObjElementoPago;
import sis.obj.ObjParticipante;
import sis.obj.ObjPrepago;

/**
 *
 * @author Plurione
 */
public class AportacionBatchListenerPagos implements Runnable {

    public void run() {
        String plan = "3";
        int grupoActual = 0;
        EjbAportacionRemote ear = new AccesoEJB().inicializaEjbAportacion();
        try {
            ArrayList listaArchivosSolicitud = ear.traerArchivosParaRevisionDeSolicitudAportacion(NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION);
            for (int i = 0; i < listaArchivosSolicitud.size(); i++) {
                ObjArchivoAportacion objArchivoAportacion = (ObjArchivoAportacion) listaArchivosSolicitud.get(i);

//                if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION) {
//                    ear.cambiarEstatusArchivoAportacion(listaArchivosSolicitud, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ENPROCESO);
                if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION) {

                    grupoActual = objArchivoAportacion.getIdGrupo();
                    // Esta tabla contiene todos los participantes del grupo, para que no sea necesario buscar el participante en cada ciclo
                  
                    Hashtable participantesDelGrupo = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(grupoActual, plan, "1");
                 
                    ArrayList participantesNormal = new ArrayList();
                    ArrayList participantesExcedido = new ArrayList();
                    ArrayList participantesSinPrestamo = new ArrayList();
                    // Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objArchivoAportacion.getIdGrupo());
                    sis.ejb.EjbPrepagosRemote ejbMr = new sis.ejb.AccesoEJB().inicializaEjbPrepagos();
                    ArrayList elementosPago = ejbMr.traerElementosDeSolicitudPago(objArchivoAportacion.getIdArchivo(), objArchivoAportacion.getIdGrupo(), NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                    String errorEnValidacion = validaParticipantes(elementosPago, participantesDelGrupo);

                    if (errorEnValidacion != null) {
                        // TODO: Cambiar el estatus del archivo a ERROR, enviando a observaciones el mensaje que viene en la variable errorEnValidacion
                        ear.cambiarEstatusArchivoAportacion(listaArchivosSolicitud, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ERROR);
                    } else {
                        for (int j = 0; j < elementosPago.size(); j++) {

                            ObjElementoPago objElementoPago = (ObjElementoPago) elementosPago.get(j);
                           
                            //ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(objElementoPago.getClaveParticipante()));
                            //Cambiando la forma en la que se buscan los participantes para evitar que se haga una llamada en cada ciclo.
                            ObjParticipante objParticipante = (ObjParticipante) participantesDelGrupo.get(objElementoPago.getClaveParticipante());
                  
                            if (objParticipante != null) {
                                
                                double montoPrestamo = 0;
                                montoPrestamo = ejbMr.verificaPrestamosParticipanteLista(objParticipante.getClave(), objArchivoAportacion.getIdGrupo(), plan, 0, 0);
                                ObjPrepago objPrepago = new ObjPrepago();
                                objPrepago.setIdGrupo(objArchivoAportacion.getIdGrupo());
                                objPrepago.setIdCuenta(objParticipante.getIdCuenta());
                                objPrepago.setIdReferencia(objElementoPago.getIdPrestamo());
                                objPrepago.setNombre(objParticipante.getNombre()+" "+objParticipante.getApellidoPaterno()+" "+objParticipante.getApellidoMaterno());//TODO Revisar porqué es necesario el nombre
                                objPrepago.setClaveParticipante(objElementoPago.getClaveParticipante());
                                objPrepago.setFecha(objElementoPago.getFechaAplicacion());
                                objPrepago.setMontoCapital(objElementoPago.getPagoCapital());
                                objPrepago.setMontoIntereses(objElementoPago.getPagoInteres());
                                objPrepago.setSaldoPrestamo(montoPrestamo);
                                objPrepago.setIdParticipante(objParticipante.getIdParticipante());
                                objPrepago.setFechaIngresoAlPlan(objParticipante.getFechaIngreso());
                                if ((montoPrestamo > 0) & ((montoPrestamo - (objElementoPago.getPagoCapital() + objElementoPago.getPagoInteres())) >= 0)) {
                                    participantesNormal.add(objPrepago);
                                } else if ((montoPrestamo > 0) & ((montoPrestamo - (objElementoPago.getPagoCapital() + objElementoPago.getPagoInteres())) < 0)) {
                                    participantesExcedido.add(objPrepago);
                                } else {
                                    participantesSinPrestamo.add(objPrepago);
                                }
                                // TODO Cambiar estatus archivo a NegConstantes.SolicitudAportacion.ARCHIVO_ERROR
                                // TODO Cambiar estatus elementos de pagos
                                //return;
                            } 
                        }//Fin del ciclo de elementos Pago

                     
                        if (participantesSinPrestamo.size() > 0) {
                       
                            new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosSinPrestamoBatch(participantesSinPrestamo, objArchivoAportacion.getIdGrupo(), plan, objArchivoAportacion.getIdArchivo());
                        }

                        if (participantesNormal.size() > 0) {
                           
                            new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosExcedidoBatch(participantesNormal, objArchivoAportacion.getIdGrupo(), plan, objArchivoAportacion.getIdArchivo());
                            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosComoPagadosEnPrepagoBatch(participantesNormal);
                        }

                        if (participantesExcedido.size() > 0) {
                            new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosExcedidoBatch(participantesExcedido, objArchivoAportacion.getIdGrupo(), plan, objArchivoAportacion.getIdArchivo());
                            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosComoPagadosEnPrepagoBatch(participantesExcedido);
                        }
                        
                        if (participantesSinPrestamo.size()>0 || participantesNormal.size()>0 || participantesExcedido.size()>0) {
                            ear.cambiarEstatusArchivoAportacion(listaArchivosSolicitud, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO);
                        }
                    }//Si no hay error de validación
                }//Fin de la condición de en revisión
            }//FIN DEL FOR DE ARCHIVOS EN REVISION sout 
            
        } catch (Exception ex) {
            String mensajeDeError = "sis.ser.AportacionBatchListenerPagos";
            mensajeDeError += ex.getMessage() + "\n";
            StackTraceElement elements[] = ex.getStackTrace();
            for (int i = 0; i < elements.length; i++) {
                mensajeDeError += elements[i] + "\n";
            }
            try {
                sis.neg.NegBitacora.insertaBitacora(1, 106, 1, grupoActual, new Date().getTime(), -999, mensajeDeError, new Date().getTime(), new Date().getTime(), plan);
            } catch (RemoteException ex1) {
                Logger.getLogger(AportacionBatchListenerPagos.class).error("Error al guardar la bitacora en el proceso de pago por Batch", ex1);
            } catch (NamingException ex1) {
                Logger.getLogger(AportacionBatchListenerPagos.class).error("Error al guardar la bitacora en el proceso de pago por Batch", ex1);
            }

            Logger.getLogger(AportacionBatchListenerPagos.class).error("Error en el proceso de pago por Batch", ex);
        }
    }

    private String validaParticipantes(ArrayList elementosPago, Hashtable participantesDelGrupo) {

       
        for (int j = 0; j < elementosPago.size(); j++) {
            ObjElementoPago objElementoPago = (ObjElementoPago) elementosPago.get(j);
        

            ObjParticipante objParticipante = (ObjParticipante) participantesDelGrupo.get(objElementoPago.getClaveParticipante());
            

            if (objParticipante == null) {
             
                return "El participante con clave " + objElementoPago.getClaveParticipante() + ", no existe, favor de verificar su archivo";
            }
        }
        return null;
    }
}
