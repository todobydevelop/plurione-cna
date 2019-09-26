package sis.neg;

import sis.mbd.*;
import sis.obj.*;
import jxl.*;
import jxl.read.biff.*;
import java.io.*;
import java.util.*;
import jxl.write.WritableWorkbook;
import jxl.write.WritableSheet;
import jxl.write.Label;
import jxl.write.WritableFont;
import jxl.write.WritableCellFormat;
import java.text.*;
import jxl.format.Border;
import jxl.format.BorderLineStyle;

public class NegExcel {

    public NegExcel() {
    }

    public double generaLayoutDispersion(String lista[], String conComision, int idGrupo, OutputStream os) {       
        double acumulado = 0;
        try {
            String nombreHoja = "";
            if (conComision != null) {
                if (conComision.equals("si")) {
                    nombreHoja = "Dispersion Con Comision";
                } else {
                    nombreHoja = "Dispersion Sin Comision";
                }
            }
            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            df.applyPattern("$###,###,###,##0.00");
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numContrato = (String) parametros.get("7");
            double comsion = 0;
//si es con comision
            if (conComision != null) {
                if (conComision.equals("si")) {
                    comsion = (Double.parseDouble((String) parametros.get("80")));
                }
            }

            //Declaro la variable
            WritableWorkbook workbook = Workbook.createWorkbook(os);
            //WritableWorkbook workbook = Workbook.createWorkbook(new File("C:/Temp/sube.xls"));

//Creo una hoja en el workbook generado
            WritableSheet sheet = workbook.createSheet(nombreHoja, 0);
            
            // Protejemos la hoja para modificación
            SheetSettings settings = sheet.getSettings();
            settings.setProtected(true);
            settings.setPassword("aquenoleatinas");
//Ahora solo queda agregar información a las celdas.
            WritableCellFormat formatoTitulo = new WritableCellFormat();
            formatoTitulo.setBackground(jxl.format.Colour.getInternalColour(48));
            formatoTitulo.setBorder(Border.ALL, BorderLineStyle.THIN);
            WritableFont times16font = new WritableFont(WritableFont.ARIAL, 10);
            times16font.setColour(jxl.format.Colour.getInternalColour(9));
            formatoTitulo.setFont(times16font);

            WritableCellFormat formatoLineas = new WritableCellFormat();
            formatoLineas.setBorder(Border.ALL, BorderLineStyle.THIN);
            
            WritableCellFormat formatoNegativos = new WritableCellFormat();
            formatoNegativos.setBorder(Border.ALL, BorderLineStyle.THIN);
            WritableFont letraNegativos = new WritableFont(WritableFont.ARIAL, 10);
            letraNegativos.setColour(jxl.format.Colour.RED);
            formatoNegativos.setFont(letraNegativos);
            
            String encabezado[] = {"Numero contrato", "Beneficiario", "Importe", "Cuenta CLABE", "Banco",};
            for (int i = 0; i < encabezado.length; i++) {
                Label labelEncabezado = new Label(i, 0, encabezado[i], formatoTitulo);
                sheet.addCell(labelEncabezado);
            }

            sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

            if (lista != null) {
                for (int i = 1; i < lista.length; i++) {
                    ObjSaldosMovimientosFA objSaldosMovimientosFA = emr.obtenSaldosParticipanteFA(Integer.parseInt((String) lista[i]), idGrupo);
                    ObjParticipante objParticipante = epr.buscaParticipante(Integer.parseInt((String) lista[i]));
                    sis.dat.DatInformacionParticipante dip = epr.traeInformacionParticipante(objParticipante.getIdParticipante());
                    acumulado = acumulado + (double) objSaldosMovimientosFA.getSaldo() - comsion;

                    String textoLinea[] = {numContrato, objParticipante.getNombre(), df.format(objSaldosMovimientosFA.getSaldo() - comsion),objParticipante.getClabe(),dip.getBanco(),};
                    for (int j = 0; j < textoLinea.length; j++) {
                        if(j==2 && (objSaldosMovimientosFA.getSaldo() - comsion)<0){
                            Label label1 = new Label(j, i, textoLinea[j], formatoNegativos);
                            sheet.addCell(label1);
                        }else{
                            Label label1 = new Label(j, i, textoLinea[j], formatoLineas);
                            sheet.addCell(label1);
                        }
                    }

                }
            }
            sheet.setColumnView(0, 15);
            sheet.setColumnView(1, 40);
            sheet.setColumnView(2, 10);
            sheet.setColumnView(3, 16);
            sheet.setColumnView(4, 20);

// Luego que todas las celdas estan cargadas guardamos el workbook
            workbook.write();
            workbook.close();

        } catch (Exception ioe) {
            ioe.printStackTrace();
        }
        return acumulado;
    }

    public static void prueba1() {
        try {
            //Declaro la variable
            WritableWorkbook workbook = Workbook.createWorkbook(new java.io.File("C:/Temp/sube.xls"));

//Creo una hoja en el workbook generado
            WritableSheet sheet = workbook.createSheet("hoja", 0);
            //sheet.setProtected(true);
            SheetSettings settings = sheet.getSettings();
            //settings.setPassword("Hola");
            settings.setProtected(true);
            settings.setPassword("aquenoleatinas");
//Ahora solo queda agregar información a las celdas.
            WritableCellFormat formatoTitulo = new WritableCellFormat();
            formatoTitulo.setBorder(Border.ALL, BorderLineStyle.THIN);
            formatoTitulo.setBackground(jxl.format.Colour.getInternalColour(48));
            WritableFont times16font = new WritableFont(WritableFont.ARIAL, 10);
            times16font.setColour(jxl.format.Colour.getInternalColour(9));
            formatoTitulo.setFont(times16font);

            WritableCellFormat formatoLineas = new WritableCellFormat();
            formatoLineas.setBorder(Border.ALL, BorderLineStyle.THIN);

            String encabezado[] = {"Numero contrato", "Beneficiario", "Importe", "Cuenta CLABE", "Banco",};
            for (int i = 0; i < encabezado.length; i++) {
                Label labelEncabezado = new Label(i, 0, encabezado[i], formatoTitulo);
                sheet.addCell(labelEncabezado);
            }

            String lineas[] = {"1", "2", "3", "4", "5",};
            for (int i = 0; i < lineas.length; i++) {
                Label labelEncabezado = new Label(i, 1, lineas[i], formatoLineas);
                sheet.addCell(labelEncabezado);
            }
            sheet.setColumnView(0, 15);
            sheet.setColumnView(1, 30);
            sheet.setColumnView(2, 10);
            sheet.setColumnView(3, 16);
            sheet.setColumnView(4, 20);
// Luego que todas las celdas estan cargadas                     guardamos el workbook
            workbook.write();
            workbook.close();

        } catch (Exception ioe) {
            ioe.printStackTrace();
        }
    }

    public static void main(String args[]) {
        prueba1();
    }
}
