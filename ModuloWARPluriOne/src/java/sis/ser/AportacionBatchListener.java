/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.ser;

import java.util.Date;

import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Hashtable;

import javax.naming.NamingException;
import org.apache.log4j.Logger;
import sis.ejb.AccesoEJB;
import sis.ejb.EjbAportacionRemote;
import sis.neg.NegConstantes;
import sis.obj.ObjArchivoAportacion;
import sis.obj.ObjElementoArchivoAportacion;
import sis.obj.ObjInsertaAportacion;
// Implementing NotificationListener

public final class AportacionBatchListener implements Runnable {

    ArrayList errroresDatos;
    ArrayList elementosValidados;
    ArrayList elementosConError;
    ArrayList elementosReingresos;
    ArrayList elementosNormales;
    ArrayList elementosNuevos;
    ArrayList elementosPrepago;
    ArrayList archivosConError;
    HashSet hashNombre = new HashSet();
    HashSet hashRfc = new HashSet();

    public void run() {

        EjbAportacionRemote ear = new AccesoEJB().inicializaEjbAportacion();
        String plan = "3";//Sólamente se podrá usar esta funcionalidad para cajas de ahorro por ahora.
        //TODO: De ser necesario incluir otro plan tendrá que enviarse de alguna manera al proceso.

        try {

            //Se obtienen todos los grupos que tengan solicitudes de aportacion
            ArrayList listaArchivosSolicitud = ear.traerArchivosParaRevisionDeSolicitudAportacion(NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION);
            for (int i = 0; i < listaArchivosSolicitud.size(); i++) {
                ObjArchivoAportacion objArchivoAportacion = (ObjArchivoAportacion) listaArchivosSolicitud.get(i);
                elementosValidados = new ArrayList();
                elementosConError = new ArrayList();
                errroresDatos = new ArrayList();
                archivosConError = new ArrayList();

               if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION) {

                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objArchivoAportacion.getIdGrupo());

                    Hashtable parametrosEtiquetas = null;
                    if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {
                        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objArchivoAportacion.getIdGrupo());
                    }

                    ArrayList listaElementosSolicitudAportacion = ear.traerElementosParaRevisionDeSolicitudAportacion(objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                    
                    System.out.println("AportacionBatchListener listaElementosSolicitudAportacion.size()="+listaElementosSolicitudAportacion.size());
                    //TODO: Para cada grupo se obtienen todas las solicitudes de Aportacion

                    for (int k = 0; k < listaElementosSolicitudAportacion.size(); k++) {
                        ObjElementoArchivoAportacion objElementoArchivoAportacion = (ObjElementoArchivoAportacion) listaElementosSolicitudAportacion.get(k);
                        //TODO: Se verifica que cumplan con las validaciones para cada elemento

                        boolean valido = this.validarElementoArchivoAportacion(objElementoArchivoAportacion, parametros, parametrosEtiquetas);

                        if (valido) {
                             System.out.println("ELEMENTOS validados: "+elementosValidados.size());
                            System.out.println("ENTRA A ELEMENTOS VALIDOS");
                            elementosValidados.add(objElementoArchivoAportacion);
                        } else {
                            System.out.println("ELEMENTOS CON ERROR: "+archivosConError.size());
                            System.out.println("ENTRA A ELEMENTOS CON ERROR");
                            archivosConError.add(objArchivoAportacion);

                            elementosConError.add(objElementoArchivoAportacion);
                            break;
                        }

                    }

                    if (archivosConError.size() > 0) {

                        ear.cambiarEstatusArchivoAportacion(archivosConError, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ERROR);
                        break;
                    }
                    if (elementosValidados.size() > 0) {
                        System.out.println("ELEMENTOS SIN ERROR");
                        ear.cambiarEstatusElementosAportacion(elementosValidados, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ELEMENTO_VALIDADO);
                    } else {
                        System.out.println("ELEMENTOS CON ERROR");
                        ear.cambiarEstatusElementosAportacion(elementosConError, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ELEMENTO_ERROR);
                    }
                    //TODO: Actualizar el estatus de cada elemento del archivo para revisión.
                    // TODO: Se actualiza el estatus de la solicitud a Aportada
                    //select * from movimientos where ROWNUM <= 20;

               } //SI EL ARCHIVO ESTA EN REVISION
            }//FIN DEL FOR DE ARCHIVOS EN REVISION
            //En este proceso de distinguirán los elementos que serán aportaciones normales, nuevos, reingresos y prepagos
System.out.println("****TERMINA EL IF NUEVO*******");
            ArrayList listaArchivosAnalizadosAportacion = ear.traerArchivosParaRevisionDeSolicitudAportacion(NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION);

            for (int i = 0; i < listaArchivosAnalizadosAportacion.size(); i++) {
                System.out.println("*********ENTRA AL FOR*******");
                ObjArchivoAportacion objArchivoAportacion = (ObjArchivoAportacion) listaArchivosAnalizadosAportacion.get(i);

                ArrayList listaElementosSolicitudRevision = ear.traerElementosParaRevisionDeSolicitudAportacion(objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ELEMENTO_VALIDADO);
            System.out.println("AportacionBatchListener listaElementosSolicitudRevision.size()="+listaElementosSolicitudRevision.size());
                
               
                System.out.println("=====ELEMENTOS PARA REVISIÓN====" +listaElementosSolicitudRevision.size());
                 if (listaElementosSolicitudRevision.size()<=0) {
                System.out.println("LA LISTA ES MENOR A 0 O 0");
            } else{
                System.out.println("LA LISTA SI TIENE ELEMENTOS "+listaElementosSolicitudRevision.size());
            }
                System.out.println("ANTES DEL METODO VERIFICAREINGRESOS");
                ObjInsertaAportacion objInsertaAportacion = ear.verificarReingresosPorSolicitud(objArchivoAportacion.getIdGrupo(), plan, listaElementosSolicitudRevision);

//             
                //En este proceso se aportarán los elementos que serán aportaciones normales, nuevos, reingresos y prepagos
                if (elementosConError.size() > 0) {
                    System.out.println("HAY ERRORES Y EL PROCESO SE DETUVO"); 
//                    String elementosError = "Hay elementos con error y el proceso se detuvo";
                  ear.cambiarEstatusArchivoAportacion(elementosConError, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_ERROR); // MONEXCAMBIOS8 Se agregó para que se muestre el esttus correcto del archvio / Si hay errores
                    break;
                } else {

                    ear.aportarNormalBatch(objArchivoAportacion.getIdGrupo(), objInsertaAportacion, new Date(objArchivoAportacion.getFechaAplicacion()), plan, null, objArchivoAportacion.getIdArchivo());
                    //TODO: Crear un método aportarConPrepago que sea una copia del proceso que existe para hacer la inserción.
                   // ear.cambiarEstatusArchivoAportacion(elementosValidados, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO);
                    // ear.cambiarEstatusElementosAportacion(elementosConError, objArchivoAportacion.getIdArchivo(), NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);

                }
            }
            System.out.println("Sale de ciclo");
        } catch (SQLException ex) {
            System.out.println("Primera Excepcion");
            ex.printStackTrace();
        } catch (RemoteException ex) {
            System.out.println("Segunda Excepcion");
            ex.printStackTrace();
        } catch (NamingException ex) {
            System.out.println("Tercera Excepcion");
            ex.printStackTrace();
        }
//        AportacionBatchListener objAportacionBatchListener = new AportacionBatchListener();
//      objAportacionBatchListener.validarElementoArchivoAportacion();
//        
    }

    private boolean validarElementoArchivoAportacion(ObjElementoArchivoAportacion objElementoArchivoAportacion, Hashtable parametros, Hashtable parametrosEtiquetas) {

        EjbAportacionRemote ear = new AccesoEJB().inicializaEjbAportacion();

        try {
            if (!hashNombre.add(objElementoArchivoAportacion.getIdParticipante())) {

                String participanteRepetido = "\n\tPARTICIPANTE REPETIDO repetido(Clabe): '" + objElementoArchivoAportacion.getIdParticipante() + "'";
                errroresDatos.add("\n\tPARTICIPANTE REPETIDO repetido(Clabe): '" + objElementoArchivoAportacion.getIdParticipante() + "'");
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(participanteRepetido, NegConstantes.SolicitudAportacion.ARCHIVO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;

            }
//            if (!hashRfc.add(objElementoArchivoAportacion.getRfc())) {
//                String participanteRfcRepetido = "\n\tPARTICIPANTE REPETIDO repetido (RFC): '" + objElementoArchivoAportacion.getRfc() + "'";
//                errroresDatos.add("\n\tPARTICIPANTE REPETIDO repetido (RFC): '" + objElementoArchivoAportacion.getRfc() + "'");
//                elementosConError.add(objElementoArchivoAportacion);
//                ear.cambiarEstatusYObservacionesVerificacionAportacion(participanteRfcRepetido, NegConstantes.SolicitudAportacion.ARCHIVO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
//                return false;
//            }
//        if (objElementoArchivoAportacion.getSpei() != 18) {
//            System.out.println("> Error: el SPEI debe contener 18 digitos: " + objElementoArchivoAportacion.getSpei());
//            errroresDatos.add("> Error: el SPEI debe contener 18 digitos: " + objElementoArchivoAportacion.getSpei());
//            elementosConError.add(objElementoArchivoAportacion);
//            return false;
//        }

            double minimopctj = 0, maximopctj = 0, minimo = 0, maximo = 0, inc = 0;
            minimo = Double.parseDouble((String) parametros.get("103"));
            maximo = Double.parseDouble((String) parametros.get("101"));

            minimopctj = (Double.parseDouble((String) parametros.get("102")) / 100) * objElementoArchivoAportacion.getSueldo();

            maximopctj = (Double.parseDouble((String) parametros.get("100")) / 100) * objElementoArchivoAportacion.getSueldo();
            inc = (Double.parseDouble((String) parametros.get("104")) / 100) * objElementoArchivoAportacion.getSueldo();

            if (objElementoArchivoAportacion.getSueldo() != 0) {

                if (objElementoArchivoAportacion.getAportacionPatrimonial() > maximopctj) {
                    String excedeAportacion = "> Se excede el Máximo para Aportación 1" + (String) (parametrosEtiquetas.get("1001")) + " (" + parametros.get("100") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionPatrimonial();
                    errroresDatos.add("> Se excede el Máximo para Aportación 1" + (String) (parametrosEtiquetas.get("1001")) + " (" + parametros.get("100") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionPatrimonial());
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(excedeAportacion, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError); // MONEXCAMBIOS8 SE CAMBIÓ EL ESTATUS, ANTES DECÍA ARCHIVO_ERROR Y ERA INCORRECTO
                    return false;                                                                                                                                                                                  //YA QUE ES EL ESTATUS DE ELEMENTO, ESTO APLICA A TODAS LAS REGLAS DE VALIDACIÓN
                    
                }
                if (objElementoArchivoAportacion.getAportacionPatrimonial() < minimopctj) {
                    String minimoAportarBajo = "> Se esta bajo el Mínimo para Aportación 1" + (String) (parametrosEtiquetas.get("1001")) + " (" + parametros.get("102") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionPatrimonial();
                    errroresDatos.add("> Se esta bajo el Mínimo para Aportación 1" + (String) (parametrosEtiquetas.get("1001")) + " (" + parametros.get("102") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionPatrimonial());
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(minimoAportarBajo, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                    return false;

                }
                if (inc>0 &&(objElementoArchivoAportacion.getAportacionPatrimonial() - minimopctj) % inc != 0) {
                    String cantidadNoValida = "> La cantidad $" + objElementoArchivoAportacion.getAportacionPatrimonial() + " no cumple con los incrementos requeridos de Aportación " + (String) (parametrosEtiquetas.get("1001")) + " " + parametros.get("104") + "% del objElementoArchivoAportacion.getSueldo() ($" + inc + ")";
                    errroresDatos.add("> La cantidad $" + objElementoArchivoAportacion.getAportacionPatrimonial() + " no cumple con los incrementos requeridos de Aportación " + (String) (parametrosEtiquetas.get("1001")) + " " + parametros.get("104") + "% del objElementoArchivoAportacion.getSueldo() ($" + inc + ")");
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(cantidadNoValida, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                    return false;
                }
            }
            if (objElementoArchivoAportacion.getAportacionPatrimonial() > maximo) {
                String maximoAportar = "> Se excede el Máximo para Aportación 1A" + (String) (parametrosEtiquetas.get("1001")) + " ($" + parametros.get("101") + " Monto) con $" + objElementoArchivoAportacion.getAportacionPatrimonial();
                errroresDatos.add("> Se excede el Máximo para Aportación 1A" + (String) (parametrosEtiquetas.get("1001")) + " ($" + parametros.get("101") + " Monto) con $" + objElementoArchivoAportacion.getAportacionPatrimonial());
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(maximoAportar, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;
            }
            if (objElementoArchivoAportacion.getAportacionPatrimonial() < minimo) {
                String minimoAportar = "> Se esta bajo el Mínimo para Aportación 1A" + (String) (parametrosEtiquetas.get("1001")) + " ($" + parametros.get("103") + " Monto) con $" + objElementoArchivoAportacion.getAportacionPatrimonial();
                errroresDatos.add("> Se esta bajo el Mínimo para Aportación 1A " + (String) (parametrosEtiquetas.get("1001")) + " ($" + parametros.get("103") + " Monto) con $" + objElementoArchivoAportacion.getAportacionPatrimonial());
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(minimoAportar, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;
            }

            minimopctj = 0;
            maximopctj = 0;
            minimo = 0;
            maximo = 0;
            minimo = Double.parseDouble((String) parametros.get("108"));
            maximo = Double.parseDouble((String) parametros.get("106"));
            minimopctj = (Double.parseDouble((String) parametros.get("107")) / 100) * objElementoArchivoAportacion.getSueldo();

            maximopctj = (Double.parseDouble((String) parametros.get("105")) / 100) * objElementoArchivoAportacion.getSueldo();

            if (objElementoArchivoAportacion.getSueldo() != 0) {
                if (objElementoArchivoAportacion.getAportacionOrdinaria() > maximopctj) {
                    String maximoAportar2 = "> Se excede el Máximo para Aportación 2 " + (String) (parametrosEtiquetas.get("1002")) + " (" + parametros.get("105") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionOrdinaria();
                    errroresDatos.add("> Se excede el Máximo para Aportación 2 " + (String) (parametrosEtiquetas.get("1002")) + " (" + parametros.get("105") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionOrdinaria());
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(maximoAportar2, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                    return false;
                }
                if (objElementoArchivoAportacion.getAportacionOrdinaria() < minimopctj) {
                    String minimoAportar2 = "> Se esta bajo el Mínimo para Aportación 2" + (String) (parametrosEtiquetas.get("1002")) + " (" + parametros.get("107") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionOrdinaria();
                    errroresDatos.add("> Se esta bajo el Mínimo para Aportación 2" + (String) (parametrosEtiquetas.get("1002")) + " (" + parametros.get("107") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionOrdinaria());
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(minimoAportar2, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                    return false;
                }
            }
            if (objElementoArchivoAportacion.getAportacionOrdinaria() > maximo) {
                String excedeMaximoAportar = "> Se excede el Máximo para Aportación 2A" + (String) (parametrosEtiquetas.get("1002")) + " ($" + parametros.get("106") + " Monto) con $" + objElementoArchivoAportacion.getAportacionOrdinaria();
                errroresDatos.add("> Se excede el Máximo para Aportación 2A" + (String) (parametrosEtiquetas.get("1002")) + " ($" + parametros.get("106") + " Monto) con $" + objElementoArchivoAportacion.getAportacionOrdinaria());
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(excedeMaximoAportar, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;
            }
            if (objElementoArchivoAportacion.getAportacionOrdinaria() < minimo) {
                String minimoAportar = "> Se esta bajo el Mínimo para Aportación 2A" + (String) (parametrosEtiquetas.get("1002")) + " ($" + parametros.get("108") + " Monto) con $" + objElementoArchivoAportacion.getAportacionOrdinaria();
                errroresDatos.add("> Se esta bajo el Mínimo para Aportación 2A" + (String) (parametrosEtiquetas.get("1002")) + " ($" + parametros.get("108") + " Monto) con $" + objElementoArchivoAportacion.getAportacionOrdinaria());
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(minimoAportar, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;
            }

            minimopctj = 0;
            maximopctj = 0;
            minimo = 0;
            maximo = 0;
            minimo = Double.parseDouble((String) parametros.get("112"));
            maximo = Double.parseDouble((String) parametros.get("110"));
            minimopctj = (Double.parseDouble((String) parametros.get("111")) / 100) * objElementoArchivoAportacion.getSueldo();

            maximopctj = (Double.parseDouble((String) parametros.get("109")) / 100) * objElementoArchivoAportacion.getSueldo();

            if (objElementoArchivoAportacion.getSueldo() != 0) {
                if (objElementoArchivoAportacion.getAportacionUniversitaria() > maximopctj) {

                    String maximoAportar4 = "> Se excede el Máximo para Aportación 3" + (String) (parametrosEtiquetas.get("1003")) + " (" + parametros.get("109") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionUniversitaria();
                    errroresDatos.add("> Se excede el Máximo para Aportación 3" + (String) (parametrosEtiquetas.get("1003")) + " (" + parametros.get("109") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionUniversitaria());
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(maximoAportar4, NegConstantes.SolicitudAportacion.ARCHIVO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);

                    return false;
                }
                if (objElementoArchivoAportacion.getAportacionUniversitaria() < minimopctj) {
                    String minimoAportar3 = "> Se esta bajo el Mínimo para Aportación 3" + (String) (parametrosEtiquetas.get("1003")) + " (" + parametros.get("111") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionUniversitaria();
                    errroresDatos.add("> Se esta bajo el Mínimo para Aportación 3" + (String) (parametrosEtiquetas.get("1003")) + " (" + parametros.get("111") + "% del Salario) con $" + objElementoArchivoAportacion.getAportacionUniversitaria());
                    elementosConError.add(objElementoArchivoAportacion);
                    ear.cambiarEstatusYObservacionesVerificacionAportacion(minimoAportar3, NegConstantes.SolicitudAportacion.ARCHIVO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                    return false;
                }
            }
            if (objElementoArchivoAportacion.getAportacionUniversitaria() > maximo) {
                String maximoAportar3 = "> Se excede el Máximo para Aportación 3A" + (String) (parametrosEtiquetas.get("1003")) + " ($" + parametros.get("110") + " Monto) con $" + objElementoArchivoAportacion.getAportacionUniversitaria();
                errroresDatos.add("> Se excede el Máximo para Aportación 3A" + (String) (parametrosEtiquetas.get("1003")) + " ($" + parametros.get("110") + " Monto) con $" + objElementoArchivoAportacion.getAportacionUniversitaria());
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(maximoAportar3, NegConstantes.SolicitudAportacion.ARCHIVO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;
            }

            if (objElementoArchivoAportacion.getAportacionUniversitaria() < minimo) {
                String bajoAportacion = "> Se esta bajo el Mínimo para Aportación 3A" + (String) (parametrosEtiquetas.get("1003")) + " ($" + parametros.get("112") + " Monto) con $" + objElementoArchivoAportacion.getAportacionUniversitaria();
                errroresDatos.add("> Se esta bajo el Mínimo para Aportación 3A" + (String) (parametrosEtiquetas.get("1003")) + " ($" + parametros.get("112") + " Monto) con $" + objElementoArchivoAportacion.getAportacionUniversitaria());
                elementosConError.add(objElementoArchivoAportacion);
                ear.cambiarEstatusYObservacionesVerificacionAportacion(bajoAportacion, NegConstantes.SolicitudAportacion.ARCHIVO_ERROR, objElementoArchivoAportacion.getIdArchivo(), elementosConError);
                return false;
            }

            elementosValidados.add(objElementoArchivoAportacion);

        } catch (SQLException ex) {
            Logger.getLogger(AportacionBatchListener.class).error("Error en el proceso de aportación por batch", ex);
        } catch (RemoteException ex) {
            Logger.getLogger(AportacionBatchListener.class).error("Error en el proceso de aportación por batch", ex);
        } catch (NamingException ex) {
            Logger.getLogger(AportacionBatchListener.class).error("Error en el proceso de aportación por batch", ex);
        }
        return true;
    }
}
