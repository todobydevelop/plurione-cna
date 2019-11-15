package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import java.io.*;
import java.rmi.RemoteException;

public class MbdParametros extends Mbd {

    public MbdParametros() {
    }

    public void fijarParametrosDefault(int idGrupo, String imagen, String banco, String cuenta, String plan) throws SQLException, NamingException, FileNotFoundException {
        getConexion();
        stmt = conn.createStatement();

        try {
            long fecha = new java.util.Date().getTime();
            if (imagen == null | imagen.equals("")) {
                imagen = "No";
            }
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",1,'" + imagen + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",2,'" + fecha + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",3,'" + fecha + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",4,'" + fecha + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",5,'Quincenal',1)");
            if (banco.length() > 0) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",6,'" + banco + "',1)");
            } else {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",6,' ',1)");
            }
            if (cuenta.length() > 0) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",7,'" + cuenta + "',1)");
            } else {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",7,' ',1)");
            }
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",8,0,1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",9,0,1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",10,'No',1)");
            if (plan.equals("3") || plan.equals("4")) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",11,'001111111111110111111111111111110001100111111000000000000000000',1)");
            } else if (plan.equals("2")) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",11,'11111111111111111111111111111111111100111111000000000000000000',1)");
            } else {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",11,'11111111111111111111110011111111000100111111000000000000000000',1)");
            }
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",12,'promotor " + idGrupo + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",13,'sucursal " + idGrupo + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",14,'ninguna',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",15,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",16,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",17,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",18,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",19,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",20,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",21,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",22,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",23,'00000000000000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",24,'0.0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",25,'Si',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",26,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",27,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",29,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",30,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",31,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",32,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",33,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",34,'" + "1" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",35,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",36,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",37,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",38,'" + fecha + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",39,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",40,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",41,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",42,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",43,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",44,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",45,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",46,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",47,'" + "15" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",48,'" + "30" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",49,'" + "Determinada por inversion" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",50,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",51,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",52,'" + "Monto" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",53,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",54,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",55,'" + "Monto" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",56,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",57,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",58,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",59,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",60,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",61,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",62,'" + "Estado de Cuenta" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",63,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",64,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",65,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",66,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",67,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",68,'" + "claveParticipante" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",69,'" + "Semanal" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",70,'" + "Mensual" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",71,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",72,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",73,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",74,'" + "0" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",75,'" + "claveParticipante" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",76,'" + "No" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",77,'" + "1" + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",78,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",79,'0',1)");//
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",80,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",82,'claveParticipante',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",83,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",84,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",85,'Al final del fondo',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",86,'Si',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",87,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",88,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",89,'1',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",90,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",91,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",92,'" + sis.neg.HerramientasFecha.convierteLongACadenaCorta(fecha) + "',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",93,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",94,'500',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",95,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",96,'6',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",97,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",98,'0',1)");
            if (plan.equals("1")) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",99,'" + "Fondo de Ahorro" + "',1)");
            } else if (plan.equals("2")) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",99,'" + "Pensiones" + "',1)");
            } else if (plan.equals("3")) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",99,'" + "Caja de Ahorro" + "',1)");
            } else if (plan.equals("4")) {
                stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",99,'" + "Plan Educacional" + "',1)");
            }
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",100,'10',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",101,'100000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",102,'1',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",103,'100',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",104,'1',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",105,'100',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",106,'100000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",107,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",108,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",109,'100',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",110,'100000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",111,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",112,'100',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",113,'5000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",114,'100',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",115,'100000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",116,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",117,'1000',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",118,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",119,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",120,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",121,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",122,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",123,'Si',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",124,'Si',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",125,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",126,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",127,'60',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",128,'30',1)");
            //Para que se pueda seleccionar si aparece o no el Reporte de Acumulados
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",129,'No',1)");
            //Mensaje de texto a mostrar para prestamos de participantes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",130,' ',1)");
            //El mensaje de prestamos se mostrará para los participoantes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",131,'No',1)");
            //Opciones de pago de prestamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",132,'Descuento vía nómina,Descuento de Aportación ordinaria,Contra Fondo de Ahorro,Aguinaldo (a partir de agosto) el 70% del monto ya devengado',1)");
            //Opciones seleccionadas de pago de prestamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",133,'1000',1)");
            //Fecha máxima para pago de prestamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",134,'" + fecha + "',1)");
            //Mostrar reporte de préstamos solicitados para clientes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",135,'No',1)");
            //Montos maximos se aplican por prestamos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",136,'Si',1)");
            //Mostrar reporte de prepagos para clientes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",137,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",138,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",139,'Si',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",140,'Estimado Cliente:<BR>Le agradeceremos considerar el reportar cualquier observación al presente estado de cuenta dentro de los 10 días hábiles siguientes a su fecha de emisión, de lo contrario, quedaremos en el entendido de que las cifras mostradas son correctas y se dará por bueno el contenido del mismo.',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",141,'No',1)");
            //Mostrar reporte de prestamos para clientes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",142,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",143,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",144,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",145,'No',1)");
            //Mostrar Layout con comision
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",146,'Si',1)");
            //Opcion de seleccion de carta seleccionada de un radio button
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",147,'3.48',1)");
            //Nombre usado para los reportes de finiquito
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",149,'Reporte de Finiquito',1)");
            //Correo para enviar la informacion de Dispersiones solicitadas
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",150,' ',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",151,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",152,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",153,'No',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",154,'Aportación,Interés,Aportaciones,Intereses,Empresa,Empleado,Básica,Adicional,Complementaria,Complementaria Excedida',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",155,'0',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",156,'Cuenta Virtual',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",157, '<p>Estimado Cliente, El horario en el que podr&aacute; accesar al <strong>PROCESO DE DISPERSION</strong> es en d&iacute;as h&aacute;biles de lunes a viernes de las 8:00 a las 13:00 hrs.<br />Horario de la CD. de M&eacute;xico.</p>', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",158, '8', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",159, '13', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",160, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",161, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",162, 'Si', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",163, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",164, 'Si', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",165, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",166, '" + fecha + "', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",167, ' ', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",168, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",169, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",170, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",171, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",172, '1', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",173, 'No', 1)");//Mostrar el nombre de la empresa en los reportes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",174, ' ', 1)");//1a parte mensaje solicitud de prestamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",175, ' ', 1)");//2a parte mensaje solicitud de prestamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",176, 'No', 1)");//Se mostrara como reporte un cronograma de prestamos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",177, 'No', 1)");//Mostrar cronograma para infonavit
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",178, 'No', 1)");//Mostrar el Porcentaje de Intereses para Participantes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",179, 'Si', 1)");//Mostrar el calculo de Dietz version simple
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",180, 'No', 1)");//Mostrar estado de Cuenta Real
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",181, '365', 1)");//Dias por año
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",182, '1', 1)");//Modo Inicial(0) o Modo Final(1)
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",183, 'No', 1)");//Mostrar en Resumen Edo. Cta. Participante los Saldos Disponibles
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",184, 'No', 1)");//Se guardaran historicos para movimientos retroactivos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",185, 'No', 1)");//Se utilizará la clasificación por códigos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",186, 'No', 1)");//Se mostrara la leyenda de Saldo a Liquidar con comision
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",187, 'No', 1)");//Se mostrará la leyenda de Saldos Iniciales
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",188, 'No', 1)");//Se mostrará leyenda de Saldos Finales
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",189, 'Si', 1)");//Se mostrará leyenda de firma en Cartas de Dispersion
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",190, 'Si', 1)");//Se mostrará la sección de préstamos en el perfil de participantes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",191, 'No', 1)");//Se capitalizaran intereses de préstamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",192, 'Descuentos Quincenales', 1)");//Etiqueta de Calculadora de Préstamos Universal
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",193, 'Aguinaldo', 1)");//Etiqueta de Calculadora de Préstamos Universal
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",194, 'Fondo de Ahorro', 1)");//Etiqueta de Calculadora de Préstamos Universal
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",195, ' ', 1)");//Texto carta Calculadora de Pagos Universal
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",196, 'Administradora de Fondos y Cajas Monex A.C.', 1)");//Texto firma carta Calculadora de Pagos Universal
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",197, 'No', 1)");//Mostrar en Clientes el Reporte de Prestamos por Id
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",198, 'No', 1)");//Mostrar en Clientes el Reporte de Solicitudes de Prestamos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",199, 'No', 1)");//Se mostrará la comisión de préstamo en comisiones
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",200, 'No', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",201, '0', 1)");//Carta a mostrar para la Dispersion
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",202, ' ', 1)");//Otros valores semaforo: Promotor operativo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",203, ' ', 1)");//Otros valores semaforo: Empleado referenciador
            //Etiquetas para las comisiones:
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",206, 'Comisión por Administración', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",207, 'Comisión 2', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",208, 'Comisión 3', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",209, 'Comisión 4', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",210, 'Comisión 5', 1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",211, ' ', 1)");//Programa de Inversión
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",212, 'No', 1)");//Empresa tipo Jabil
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",213, 'No', 1)");//El Cliente podra dar de alta formatos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",214, 'No', 1)");//Descarga archivo de préstamos con formato para otro sistema
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",215, 'No', 1)");//Mostrar Reserva Especifica para Clientes tipo Jabil
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",216, '0', 1)");//Porcentaje Reserva Especifica para Clientes tipo Jabil

            //Solicitud de retiros por participantes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",217, 'No', 1)"); // El participante podrá solicitar retiros
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",218, 'No', 1)"); // El saldo disponible será con intereses
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",219, 'No', 1)"); // Mostrar en retiros de participante - Interés recibido por préstamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",220, 'No', 1)"); // Mostrar en retiros de participante – Pago excedido
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",221, '" + fecha + "', 1)"); // Fecha Inicial Retiro Aportación 1 
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",222, '" + fecha + "', 1)"); // Fecha Final Retiro Aportación 1
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",223, '" + fecha + "', 1)"); // Fecha Inicial Retiro Aportación 2
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",224, '" + fecha + "', 1)"); // Fecha Final Retiro Aportación 2
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",225, '" + fecha + "', 1)"); // Fecha Inicial Retiro Aportación 3
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",226, '" + fecha + "', 1)"); // Fecha Final Retiro Aportación 3
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",227, '" + fecha + "', 1)"); // Fecha Inicial Retiro Aportación 4
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",228, '" + fecha + "', 1)"); // Fecha Final Retiro Aportación 4
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",229, '" + fecha + "', 1)"); // Fecha Inicial Retiro Intereses Recibidos por Préstamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",230, '" + fecha + "', 1)"); // Fecha Final Retiro Intereses Recibidos por Préstamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",231, '" + fecha + "', 1)"); // Fecha Inicial Retiro Pago Excedido
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",232, '" + fecha + "', 1)"); // Fecha Final Retiro Pago Excedido
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",233, '0', 1)"); // Máxima cantidad de retiros de Aportación 1
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",234, '0', 1)"); // Máxima cantidad de retiros de Aportación 2
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",235, '0', 1)"); // Máxima cantidad de retiros de Aportación 3
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",236, '0', 1)"); // Máxima cantidad de retiros de Aportación 4
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",237, '0', 1)"); // Máxima cantidad de retiros de Intereses Recibidos por Préstamo
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",238, '0', 1)"); // Máxima cantidad de retiros de Pago Excedido
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",239, ' ', 1)"); //Banco para recibir deppositos 

            //Parametros para las Cajas de Ahorro Flexibles
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",240, 'No', 1)"); //Mostrar/No - Personas designadas
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",241, 'No', 1)"); //Mostrar/No - Beneficiarios Aportaciones
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",242, 'No', 1)"); //Mostrar/No - NoBeneficiarios Seguros
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",243, 'No', 1)"); //Mostrar/No - Seguros/Aseguradora
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",244, 'No', 1)"); //Mostrar/No - Resumen Universitarias
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",245, 'No', 1)"); //Para conteo de préstamos considerar solicitudes de participantes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",246, 'No', 1)"); //Utilizar Id Préstamo en solicitudes
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",247, 'No', 1)"); //Se cobrara comision por administracion
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",248, 'No', 1)"); //Mostrar Descuentos de Aportaciones
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",249, '0', 1)");  //Monto mínimo descuento de aportación empresa
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",250, '0', 1)");  //Monto mínimo descuento de aportación empleado
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",251, '0', 1)");  //Monto mínimo descuento de aportación voluntaria
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",252, '0', 1)");  //Monto mínimo descuento de aportación extraordinaria
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",253, 'No', 1)");  //Se mostrará saldo disponible a prestar default 'No'
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",254, 'No', 1)");  //Se mostrara IdPrestamo de la Empresa
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",255, '0', 1)");  //Contador de prestamos para analista
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",256, '0', 1)");  //Contador de prestamos garantia
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",257, '0', 1)");  //Contador de prestamos ordinarios
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",258, '1', 1)");  //Tiempo en la empresa anio
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",259, '3', 1)");  //Tiempo en el plan Meses            
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",260, ' ', 1)");  //Mensaje en solicitud de prestamos
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",261, 'No', 1)");  //Usar id retiros 
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",262,'Si',1)");
            stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",263,'Si',1)");
             stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",264,'No',1)"); // ICA Conteo de Préstamos entre planes
             stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",265,'" + "0" + "',1)"); //Numero maximo de prestamos para conteo máximo de préstamos
             stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",266,'" + "12-24_1,25-48_1.5,49-60_2.5,0-0_0,61-*_3" + "',1)"); //Límite de préstamos por rango (EY)
             stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",267,'" + "30" + "',1)"); //Porcentaje de préstamo que se asignará en los primeros 2 periodos (EY)
             stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",268,'1546560000000',1)");//Fecha inicial para solicitar préstamos anuales (EY)
             stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES (" + idGrupo + ",269,'1547510400000,1548892800000,1550188800000,1553731200000,1552608000000,1553817600000,1555286400000,1556582400000,1557878400000,1559260800000,1560470400000,1561680000000,1563148800000,1564531200000,1565827200000,1567123200000,1568332800000,1569801600000,1571097600000,1572480000000,1573776000000',1)");//Fechas quincenales para cobrar préstamos (EY)
        } catch (Exception e) {
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public String obtenParametroComercial(int idGrupo, int idTipoParametroComercial) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        String fechaInicioFondo = "";
        try {
            rst = stmt.executeQuery("SELECT valor FROM parametrosComerciales WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo + " AND idTipoParametroComercial = " + idTipoParametroComercial);
            if (rst.next()) {
                fechaInicioFondo = rst.getString(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "String obtenParametroComercial(" + idGrupo + "," + idTipoParametroComercial + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return fechaInicioFondo;
    }

    public Hashtable obtenerParametrosDeGrupo(int idGrupo) throws SQLException, NamingException {
        getConexion();

        Hashtable parametros = new Hashtable();
        try {
            ps = conn.prepareStatement("SELECT idTipoParametroComercial, valor FROM parametrosComerciales WHERE estadoDeRegistro = 1 AND idGrupo = ?");
            ps.setInt(1, idGrupo);
            rst = ps.executeQuery();
            while (rst.next()) {
                parametros.put(rst.getString(1), rst.getString(2));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "Hashtable obtenerParametrosDeGrupo(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return parametros;
    }
    
    public Hashtable obtenerParametrosEtiquetas(int idGrupo) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable parametros = new Hashtable();
        try {
            rst = stmt.executeQuery("SELECT idTipoMovimiento, etiqueta FROM VISTA_TIPO_MOVIMIENTO WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo);
            while (rst.next()) {
                parametros.put(rst.getString(1), rst.getString(2));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "Hashtable obtenerParametrosEtiquetas(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return parametros;
    }

    public void registrarParametrosEtiquetas(Vector etiquetas) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("INSERT INTO VISTA_TIPO_MOVIMIENTO VALUES(?,?,?,1)");
        try {
            for (int i = 0; i < etiquetas.size(); i++) {
                ObjParametro op = (ObjParametro) etiquetas.get(i);
                ps.setInt(1, op.getIdGrupo());
                ps.setInt(2, op.getTipo());
                ps.setString(3, op.getValor());
                ps.addBatch();
            }
            ps.executeBatch();

        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "void registrarParametrosEtiquetas";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public Hashtable obtenerNombresImagenes() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable nombresImagenes = new Hashtable();
        try {
            rst = stmt.executeQuery("SELECT idGrupo, valor FROM parametrosComerciales WHERE estadoDeRegistro = 1 AND idTipoParametroComercial = 1");
            while (rst.next()) {
                nombresImagenes.put(rst.getString(1), rst.getString(2));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "Hashtable obtenerNombresImagenes()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return nombresImagenes;
    }

    public boolean actualizarParametros(Vector parametros) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("UPDATE parametrosComerciales SET valor = ? WHERE idTipoParametroComercial = ? AND idGrupo = ?");

        String valor = null;

        try {
            for (int i = 0; i < parametros.size(); i++) {

                if (parametros.elementAt(i) == null) {
                } else {
                    ObjParametro objParametro = (ObjParametro) (parametros.elementAt(i));
                    if (objParametro.getValor() == null) {
                    } else {
                        valor = objParametro.getValor();
                        if (valor == null || valor.equals("") || valor.equals(null)) {
                            valor = " ";
                        }

                        ps.setString(1, valor);
                        ps.setInt(2, objParametro.getTipo());
                        ps.setInt(3, objParametro.getIdGrupo());
                        ps.executeUpdate();
                    }
                }
            }
        } catch (Exception e) {
            String metodo = "boolean actualizarParametros(Vector parametros) " + e.getMessage() + " causa: " + e.getCause();
            e.printStackTrace();
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return true;
    }

    public void estableceEtiquetasTipoDeMovimientosMonexMultiplan(int idGrupo, String patrimonial, String ordinaria, String universitaria, String extraordinaria) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        try {
            //Verifica si existen etiquetas previamente definidas para este grupo
            rst = stmt.executeQuery("SELECT distinct(idGrupo) FROM VISTA_TIPO_MOVIMIENTO WHERE idGrupo = " + idGrupo);
            if (rst.next()) {
                stmt.executeUpdate("UPDATE VISTA_TIPO_MOVIMIENTO SET etiqueta = '" + patrimonial + "' WHERE idTipoMovimiento = 1001 AND idGrupo = " + idGrupo);
                stmt.executeUpdate("UPDATE VISTA_TIPO_MOVIMIENTO SET etiqueta = '" + ordinaria + "' WHERE idTipoMovimiento = 1002 AND idGrupo = " + idGrupo);
                stmt.executeUpdate("UPDATE VISTA_TIPO_MOVIMIENTO SET etiqueta = '" + universitaria + "' WHERE idTipoMovimiento = 1003 AND idGrupo = " + idGrupo);
                stmt.executeUpdate("UPDATE VISTA_TIPO_MOVIMIENTO SET etiqueta = '" + extraordinaria + "' WHERE idTipoMovimiento = 1026 AND idGrupo = " + idGrupo);
            } else {
                stmt.executeUpdate("INSERT INTO VISTA_TIPO_MOVIMIENTO VALUES (" + idGrupo + ",1001,'" + patrimonial + "',1)");
                stmt.executeUpdate("INSERT INTO VISTA_TIPO_MOVIMIENTO VALUES (" + idGrupo + ",1002,'" + ordinaria + "',1)");
                stmt.executeUpdate("INSERT INTO VISTA_TIPO_MOVIMIENTO VALUES (" + idGrupo + ",1003,'" + universitaria + "',1)");
                stmt.executeUpdate("INSERT INTO VISTA_TIPO_MOVIMIENTO VALUES (" + idGrupo + ",1026,'" + extraordinaria + "',1)");
            }
        } catch (Exception e) {
            String metodo = "void estableceEtiquetasTipoDeMovimientosMonexMultiplan(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public boolean actualizarParametro(ObjParametro objParametro) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("UPDATE parametrosComerciales SET valor = ? WHERE idTipoParametroComercial = ? AND idGrupo = ?");
        boolean actualizar = false;
        String valor = null;

        try {
            if (!(objParametro.getValor() == null)) {
                valor = objParametro.getValor();
                if (valor.equals("") | valor.equals(null) | valor == null) {
                    valor = " ";
                }

                ps.setString(1, valor);
                ps.setInt(2, objParametro.getTipo());
                ps.setInt(3, objParametro.getIdGrupo());
                ps.executeUpdate();
                actualizar = true;
            }

        } catch (Exception e) {
            String metodo = "boolean actualizarParametro(ObjParametro objParametro) " + e.getMessage() + " causa: " + e.getCause();
            e.printStackTrace();
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return actualizar;
    }

    public Vector obtenerCjtoParamComerciales(int idGrupo) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Vector vec = new Vector();
        try {
            rst = stmt.executeQuery("SELECT valor from parametrosComerciales WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo + " ORDER BY idTipoParametroComercial");
            while (rst.next()) {
                vec.add(rst.getString(1));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "Vector obtenerCjtoParamComerciales(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return vec;
    }

    public Hashtable obtenParametrosFinancieros() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable parametros = new Hashtable();
        try {
            rst = stmt.executeQuery("SELECT idParametroFinanciero, valor FROM parametrosFinancieros WHERE estadoDeRegistro = 1 ORDER BY idParametroFinanciero ASC");
            while (rst.next()) {
                parametros.put(rst.getString(1), rst.getString(2));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "obtenParametrosFinancieros()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return parametros;
    }

    public boolean guardaParametroFinanciero(String id, String valor) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        if (valor.equals("") | valor.equals(null)) {
            valor = " ";
        }
        try {
            stmt.executeUpdate("UPDATE parametrosFinancieros SET valor = '" + valor + "' WHERE idParametroFinanciero = '" + id + "'");
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "boolean guardaParametroFinanciero(" + id + "," + valor + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return true;
    }

    public boolean actualizarParametros(int idGrupo, Vector vec) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        try {
            for (int i = 0; i < vec.size(); i++) {
                String valor = (String) (vec.elementAt(i));
                stmt.executeUpdate("UPDATE parametrosComerciales SET estadoDeRegistro = 2 WHERE idGrupo = " + idGrupo);
                stmt.executeUpdate("UPDATE parametrosComerciales SET valor = '" + valor + "' WHERE idGrupo = " + idGrupo + " AND idTipoParametroComercial=" + (i + 1));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "boolean actualizarParametros(" + idGrupo + ",Vector vec)";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return true;
    }

    public Vector obtenTiposParametrosComerciales() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Vector vec = new Vector();

        try {
            rst = stmt.executeQuery("SELECT * from tipoParametrosComerciales WHERE estadoDeRegistro = 1 ORDER BY idTipoParametroComercial");
            while (rst.next()) {
                String tipo[] = new String[2];
                tipo[0] = "" + rst.getInt(1);
                tipo[1] = rst.getString(2);
                vec.add(tipo);
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "obtenTiposParametrosComerciales()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return vec;
    }

    public boolean agregarTipoParametroComercial(int idParametroComercial, String descripcion, String valorDefault) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        Vector vec = new Vector();
        try {
            stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES (" + idParametroComercial + ",'" + descripcion + "',1)");
            vec = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGrupos();
            for (int i = 0; i < vec.size(); i++) {
                ObjGrupo objGrupo = (ObjGrupo) vec.elementAt(i);
                rst = stmt.executeQuery("SELECT idTipoParametroComercial FROM parametrosComerciales WHERE estadoDeRegistro = 1 AND idGrupo = " + objGrupo.getIdGrupo() + " AND idTipoParametroComercial =" + idParametroComercial);
                if (rst.next()) {

                } else {
                    stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES(" + objGrupo.getIdGrupo() + "," + idParametroComercial + ",'" + valorDefault + "',1)");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "boolean agregarParametroComercial(" + idParametroComercial + "," + descripcion + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return true;
    }

    public boolean agregarTipoParametroComercial2(int idParametroComercial, String descripcion, String valorDefault) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        Vector vec = new Vector();
        try {
            vec = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGrupos();
            for (int i = 0; i < vec.size(); i++) {
                ObjGrupo objGrupo = (ObjGrupo) vec.elementAt(i);
                rst = stmt.executeQuery("SELECT idTipoParametroComercial FROM parametrosComerciales WHERE estadoDeRegistro = 1 AND idGrupo = " + objGrupo.getIdGrupo() + " AND idTipoParametroComercial =" + idParametroComercial);
                if (rst.next()) {
                } else {
                    stmt.executeUpdate("INSERT INTO parametrosComerciales VALUES(" + objGrupo.getIdGrupo() + "," + idParametroComercial + ",'" + valorDefault + "',1)");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "boolean agregarParametroComercial(" + idParametroComercial + "," + descripcion + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return true;
    }

    public Vector obtenerConstantesDePrestamos() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Vector valores = new Vector();
        try {
            ObjTipoPrestamo objTipoPrestamo = new ObjTipoPrestamo();
            objTipoPrestamo.setId(0);
            objTipoPrestamo.setDescripcion("Sin asignar");
            valores.addElement(objTipoPrestamo);

            rst = stmt.executeQuery("SELECT id, descripcion FROM tipoPrestamo WHERE estadoDeRegistro = 1 ORDER BY id ASC");
            while (rst.next()) {
                objTipoPrestamo = new ObjTipoPrestamo();
                objTipoPrestamo.setId(rst.getInt("id"));
                objTipoPrestamo.setDescripcion(rst.getString("descripcion"));
                valores.addElement(objTipoPrestamo);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return valores;
    }

    public Hashtable obtenerConstantesDePrestamosHash() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable valores = new Hashtable();
        try {
            ObjTipoPrestamo objTipoPrestamo = new ObjTipoPrestamo();
            objTipoPrestamo.setId(0);
            objTipoPrestamo.setDescripcion("Sin asignar");
            valores.put("" + objTipoPrestamo.getId(), objTipoPrestamo);

            rst = stmt.executeQuery("SELECT id, descripcion FROM tipoPrestamo WHERE estadoDeRegistro = 1 ORDER BY id ASC");
            while (rst.next()) {
                objTipoPrestamo = new ObjTipoPrestamo();
                objTipoPrestamo.setId(rst.getInt("id"));
                objTipoPrestamo.setDescripcion(rst.getString("descripcion"));
                valores.put("" + objTipoPrestamo.getId(), objTipoPrestamo);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return valores;
    }

    public Vector obtenerConstantesSistema() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Vector valores = new Vector();
        try {
            rst = stmt.executeQuery("SELECT ID, DESCRIPCION, VALOR FROM CONSTANTES_GLOBALES WHERE estadoDeRegistro = 1");
            while (rst.next()) {
                ObjConstanteSistema objConstanteSistema = new ObjConstanteSistema();
                objConstanteSistema.setId(rst.getInt("ID"));
                objConstanteSistema.setDescripcion(rst.getString("DESCRIPCION"));
                objConstanteSistema.setValor(rst.getString("VALOR"));
                valores.addElement(objConstanteSistema);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return valores;
    }

    public ObjConstanteSistema obtenerConstanteSistema(int id) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        ObjConstanteSistema objConstanteSistema = new ObjConstanteSistema();

        try {
            rst = stmt.executeQuery("SELECT ID, DESCRIPCION, VALOR FROM CONSTANTES_GLOBALES WHERE estadoDeRegistro = 1 AND ID = " + id);
            if (rst.next()) {

                objConstanteSistema.setId(rst.getInt("ID"));
                objConstanteSistema.setDescripcion(rst.getString("DESCRIPCION"));
                objConstanteSistema.setValor(rst.getString("VALOR"));

            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objConstanteSistema;
    }

    public Hashtable obtenerConstantesDePrestamosActivos() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable valores = new Hashtable();
        try {
            valores.put("0", "Normal");
            rst = stmt.executeQuery("SELECT id, descripcion FROM tipoPrestamo WHERE estadoDeRegistro = 1 ORDER BY id ASC");
            while (rst.next()) {
                valores.put(String.valueOf(rst.getInt("id")), rst.getString("descripcion"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return valores;
    }

    public void agregarConstante(String descripcion, String valor) throws SQLException, NamingException {

        try {
            getConexion();
            stmt = conn.createStatement();
            int maxId = 1;

            rst = stmt.executeQuery("SELECT MAX(id) FROM CONSTANTES_GLOBALES WHERE estadoDeRegistro = 1");

            if (rst.next()) {
                maxId = rst.getInt(1) + 1;
            }

            stmt.executeUpdate("INSERT INTO CONSTANTES_GLOBALES VALUES(" + maxId + ",'" + descripcion + "','" + valor + "',1)");

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void modificarConstante(int id, String descripcion, String valor) throws SQLException, NamingException {

        try {
            getConexion();
            stmt = conn.createStatement();

            stmt.executeUpdate("UPDATE CONSTANTES_GLOBALES SET descripcion = '" + descripcion + "', valor = '" + valor + "' WHERE id = " + id);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void agregarTipoPrestamo(String descripcion) throws SQLException, NamingException {

        try {
            getConexion();
            stmt = conn.createStatement();
            int maxId = 1;

            rst = stmt.executeQuery("SELECT MAX(id) FROM tipoPrestamo WHERE estadoDeRegistro = 1");
            if (rst.next()) {
                maxId = rst.getInt(1) + 1;
            }

            stmt.executeUpdate("INSERT INTO tipoPrestamo VALUES(" + maxId + ",'" + descripcion + "',1)");

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void modificarTipoPrestamo(int id, String descripcion) throws SQLException, NamingException {

        try {
            getConexion();
            stmt = conn.createStatement();

            stmt.executeUpdate("UPDATE tipoPrestamo SET descripcion = '" + descripcion + "' WHERE id = " + id);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void eliminarTipoPrestamo(int id) throws SQLException, NamingException {

        try {
            getConexion();
            stmt = conn.createStatement();

            stmt.executeUpdate("UPDATE tipoPrestamo SET estadoDeRegistro = 2 WHERE id = " + id);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void nuevosParametrosB() throws SQLException, NamingException, Exception {

        try {
            getConexion();
            stmt = conn.createStatement();

            //Se verifica si el parametro ya existe en la Base de Datos
            rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 255");

            if (rst.next()) {

            } else {
                try {
                    stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(255,'Contador de prestamos para analista',1)");
                } catch (Exception e) {
                    org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                }
            }

        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void nuevosParametros2B() throws SQLException, NamingException, Exception {
        getConexion();
        stmt = conn.createStatement();

        try {

            try {
                stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),255,'0',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 255 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }

        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void nuevosParametros3B() throws SQLException, NamingException, Exception {
        getConexion();
        stmt = conn.createStatement();

        try {

            try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 260");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(260,'Mensaje en la solicitud de préstamos:',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),260,' ',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 260 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }
            
            try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 261");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(261,'Usar id retiros',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),261,'No',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 261 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }


        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
        public void nuevosParametrosValidaDispersion() throws SQLException, NamingException, Exception {
        getConexion();
        stmt = conn.createStatement();

        try {

            
            
             try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 262");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(262,'Se valida cifra proceso de dispersion ',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),262,'Si',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 262 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }
             
              try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 263");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(263,'Se valida para reportes individuales cliente',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),263,'Si',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 263 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }
              
              
              try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 264");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(264,'Conteo de Préstamos entre planes',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),264,'No',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 264 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }
              
               try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 265");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(265,'Número máximo de prestamos-Conteo de prestamos entre planes',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),265,'0',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 265 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }
               
               //PARAMETRO 266
                try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 266");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(266,'Límite de Préstamos por rango (EY)',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),266,'12-24_1,25-48_1.5,49-60_2.5,0-0_0,61-*_3',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 266 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }

                //PARAMETRO 267
                
                try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 267");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(267,'Porcentaje de préstamo que se asignará en los primeros 2 periodos (EY)',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),267,'30',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 267 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }

                //PARAMETRO 268
                
                try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 268");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(268,'Fecha inicial para solicitar préstamos anuales (EY)',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),268,'1546560000000',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 268 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }
                //PARAMETRO 269
             try {
               

                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcionTipoParametros FROM tipoParametrosComerciales WHERE idTipoParametroComercial = 269");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoParametrosComerciales VALUES(269,'Fechas quincenales para cobrar préstamos (EY)',1)");
                    } catch (Exception e) {
                        org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                    }
                }

               stmt.executeUpdate("INSERT INTO parametrosComerciales SELECT DISTINCT(parametrosComerciales.idgrupo),269,'1547510400000,1548892800000,1550188800000,1553731200000,1552608000000,1553817600000,1555286400000,1556582400000,1557878400000,1559260800000,1560470400000,1561680000000,1563148800000,1564531200000,1565827200000,1567123200000,1568332800000,1569801600000,1571097600000,1572480000000,1573776000000',1 FROM parametrosComerciales WHERE idGrupo not IN (SELECT idGrupo FROM parametrosComerciales WHERE parametrosComerciales.idtipoparametrocomercial = 269 AND parametrosComerciales.estadoderegistro = 1) AND parametrosComerciales.estadoderegistro = 1");
            } catch (Exception e) {
                org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
                throw e;
            }    
                
        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }


    
    
    public void complementarInformacionPlanes() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        try {
            stmt.executeUpdate("UPDATE parametrosComerciales SET valor = CONCAT(valor,'0') WHERE idTipoParametroComercial = 11 AND estadoDeRegistro = 1");
        } catch (Exception e) {

        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public Hashtable obtenParametroComercialGrupos(int idTipoParametroComercial, int plan) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable resultado = new Hashtable();

        try {
            rst = stmt.executeQuery("SELECT valor,idGrupo FROM parametrosComerciales WHERE estadoDeRegistro = 1 AND idTipoParametroComercial = " + idTipoParametroComercial
                    + " AND idGrupo IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE "
                    + "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) FROM grupos,parametroscomerciales,permisosGrupos WHERE "
                    + "                        parametroscomerciales.idtipoparametrocomercial = 163 AND "
                    + "                        parametroscomerciales.estadoDeRegistro = 1 AND "
                    + "                        parametroscomerciales.valor = 'No' AND "
                    + "                        parametroscomerciales.idgrupo = grupos.idgrupo AND "
                    + "                        permisosgrupos.estadoderegistro = 1 AND "
                    + "                        permisosGrupos.plan = " + plan
                    + "                        AND grupos.idgrupo = permisosGrupos.idgrupo AND "
                    + "                        grupos.estadoderegistro = 1 "
                    + "                        ) AND "
                    + "                        grupos.estadoderegistro = 1 AND "
                    + "                        permisosGrupos.idgrupo = grupos.idgrupo AND "
                    + "                        permisosGrupos.plan = " + plan
                    + "                        AND permisosGrupos.estadoderegistro = 1 AND "
                    + "                        permisosGrupos.idusuario = usuarios.idusuario AND "
                    + "                        usuarios.tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA
                    + "                        AND usuarios.estadoderegistro = 1)");
            while (rst.next()) {
                resultado.put("" + rst.getInt(2), "" + rst.getString(1));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Hashtable obtenEmpresasActivasPorParametro() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        Hashtable resultado = new Hashtable();

        try {
            rst = stmt.executeQuery("SELECT grupos.idGrupo FROM parametrosComerciales, grupos WHERE "
                    + " grupos.estadoDeRegistro = 1 AND grupos.idGrupo = parametrosComerciales.idGrupo AND "
                    + " parametrosComerciales.estadoDeRegistro = 1 AND parametrosComerciales.idTipoParametroComercial = 163 AND parametrosComerciales.valor = 'No'");
            while (rst.next()) {
                resultado.put("" + rst.getInt(1), "Si");
            }
        } catch (Exception e) {
            e.printStackTrace();
            org.apache.log4j.Logger.getLogger(MbdParametros.class).error(e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

}
