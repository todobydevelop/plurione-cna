/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.neg;

import java.awt.Dimension;
import java.awt.Insets;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.MalformedURLException;
import java.net.URL;
import java.security.InvalidParameterException;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.apache.log4j.Logger;
import org.zefer.pd4ml.PD4Constants;
import org.zefer.pd4ml.PD4ML;

/**
 *
 * @author Cesar
 */
public class NegPDF {

    public static void main(String[] args) {
        String nombreGrupo = "Caja de Ahorro Grupo Industrial Saltillo S.A de C.V";
        int[] idsParticipante = {
            178120,
            179608,
            178091,
            178116,
            179596,
            179605,
            178117,
            178088,
            179595,
            179599,
            178114,
            179606,
            179613,
            178086,
            179598,
            178115,
            179594,
            178089,
            179609,
            178084,
            179597,
            179601,
            179602,
            178085,
            179593,
            178090,
            179610,
            178092,
            178121,
            178122,
            179603,
            179604,
            179600,
            179612,
            178113,
            178118,
            178119,
            178083,
            178087,
            179611,
            179607
        };
        String plan = "3";
        int idUsuario = 1;
        generaReportesFiniquito(nombreGrupo, idUsuario, plan, idsParticipante);
    }

    public static void generaPDFDeHTML() {
        try {
            File f = new File("C:\\Users\\Cesar\\Downloads\\test.pdf");
            java.io.FileOutputStream fos = new java.io.FileOutputStream(f);
            File fz = new File("C:\\Users\\Cesar\\Downloads\\Reportes de Finiquito Daniel.html");
            java.io.FileInputStream fis = new java.io.FileInputStream(fz);
            InputStreamReader isr = new InputStreamReader(fis, "UTF-8");
            PD4ML html = new PD4ML();
            html.setHtmlWidth(2000);
            html.setPageInsets(new Insets(100, 100, 100, 100));

            Dimension landscapeA4 = html.changePageOrientation(PD4Constants.A4);
            html.setPageSize(landscapeA4);

            html.enableImgSplit(false);
            //allows to disable image splitting by page breaks. By default the option is true (splitting enabled).
            URL base = new URL("file:C:\\Users\\Cesar\\Downloads\\");
            html.render(isr, fos, base);
        } catch (MalformedURLException ex) {
            Logger.getLogger(NegPDF.class).error("Error en el proceso de generacion de PDF de unHTML", ex);
        } catch (InvalidParameterException ex) {
            Logger.getLogger(NegPDF.class).error("Error en el proceso de generacion de PDF de unHTML", ex);
        } catch (IOException ex) {
            Logger.getLogger(NegPDF.class).error("Error en el proceso de generacion de PDF de unHTML", ex);
        }
    }

    public static String generaReportesFiniquito(String nombreGrupo, int idUsuario, String plan, int[] idsParticipante) {
        String filename = "C:\\Users\\Cesar\\Documents\\reporteFiniquito.zip";

        for (int i = 0; i < idsParticipante.length; i++) {
            try {
                File f = new File("C:\\Users\\Cesar\\Downloads\\test_" + idsParticipante[i] + ".pdf");
                java.io.FileOutputStream fos = new java.io.FileOutputStream(f);
                URL url = new URL("http://demo.plurione.com.mx:7001/sistemaFondos/participantesReportes/pagReporteFiniquito.jsp?nombreGrupo=" + nombreGrupo + "&idParticipante=" + idsParticipante[i] + "&idUsuario=" + idUsuario + "&plan=" + plan);
                InputStream is = url.openStream();
                InputStreamReader isr = new InputStreamReader(is);
                PD4ML html = new PD4ML();
                html.setHtmlWidth(2000);
                html.setPageInsets(new Insets(100, 100, 100, 100));

                Dimension landscapeA4 = html.changePageOrientation(PD4Constants.A4);
                html.setPageSize(landscapeA4);

                html.enableImgSplit(false);
                //allows to disable image splitting by page breaks. By default the option is true (splitting enabled).
                URL base = new URL("file:C:\\Users\\Cesar\\Downloads\\");
                html.render(isr, fos, base);
            } catch (MalformedURLException ex) {
                Logger.getLogger(NegPDF.class).error(null, ex);
            } catch (InvalidParameterException ex) {
                Logger.getLogger(NegPDF.class).error(null, ex);
            } catch (IOException ex) {
                Logger.getLogger(NegPDF.class).error(null, ex);
            }
        }
        return filename;
    }

    public static void guardaPagina(String fileName, String fileUrl)
            throws MalformedURLException, IOException {
        BufferedInputStream in = null;
        FileOutputStream fout = null;
        try {
            in = new BufferedInputStream(new URL(fileUrl).openStream());
            fout = new FileOutputStream(fileName);

            byte data[] = new byte[1024];
            int count;
            while ((count = in.read(data, 0, 1024)) != -1) {
                fout.write(data, 0, count);
            }
        } finally {
            if (in != null) {
                in.close();
            }
            if (fout != null) {
                fout.close();
            }
        }
    }

    public static void guardaZIP(String fileName, String[] archivos, boolean borrarArchivoslTerminar) throws FileNotFoundException, IOException {
        FileOutputStream fos = new FileOutputStream(fileName);
        ZipOutputStream zipOut = new ZipOutputStream(fos);
        for (int i = 0; i < archivos.length; i++) {
            File fileToZip = new File(archivos[i]);
            FileInputStream fis = new FileInputStream(fileToZip);
            ZipEntry zipEntry = new ZipEntry(fileToZip.getName());
            zipOut.putNextEntry(zipEntry);
            final byte[] bytes = new byte[1024];
            int length;
            while ((length = fis.read(bytes)) >= 0) {
                zipOut.write(bytes, 0, length);
            }
            fis.close();
        }
        zipOut.close();
        fos.close();
        
        if(borrarArchivoslTerminar){
            for (int i = 0; i < archivos.length; i++) {
                File fileToRemove = new File(archivos[i]);
                fileToRemove.delete();
            }
        }
    }

}
