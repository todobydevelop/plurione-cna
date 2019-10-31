package sis.neg;

import sis.dat.*;
import javax.swing.*;
import java.util.*;
import java.io.*;
import java.awt.*;
import java.util.zip.ZipOutputStream;
import java.util.zip.ZipEntry;
import sis.obj.*;

public class HerramientasArchivoBatch {

    public HerramientasArchivoBatch() {
    }

    public static Vector obtenElementosArchivoFABatch(String path) {
        Vector elementosArchivoFABatch = new Vector();
        try {
            Hashtable bancos =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerLosBancosPorNombre();
            
            File file = new File(path); // Abrimos archivo
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;
            while ((linea = in.readLine()) != null) {
                DatAportacionFABatch datAportacionFABatch = new DatAportacionFABatch();
                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                //datAportacionFABatch.setIdParticipante(Integer.parseInt(lineaPartida.nextToken()));
                datAportacionFABatch.setClave(lineaPartida.nextToken());
                datAportacionFABatch.setNombre(lineaPartida.nextToken());
                datAportacionFABatch.setRfc(lineaPartida.nextToken());
                datAportacionFABatch.setRegion(lineaPartida.nextToken());
                datAportacionFABatch.setSucursal(lineaPartida.nextToken());
                datAportacionFABatch.setTipo_nomina(lineaPartida.nextToken());
                datAportacionFABatch.setTipoNomina(obtenerTipoNomina(datAportacionFABatch.getTipo_nomina()));
                datAportacionFABatch.setSueldo(Double.parseDouble(lineaPartida.nextToken()));
                datAportacionFABatch.setFechaAlta(lineaPartida.nextToken());
                datAportacionFABatch.setClaveSpei(lineaPartida.nextToken());
                datAportacionFABatch.setBanco(lineaPartida.nextToken());
                datAportacionFABatch.setIdBanco((String) bancos.get(datAportacionFABatch.getBanco()));
                datAportacionFABatch.setAportacionPatrimonial(Double.parseDouble(lineaPartida.nextToken()));
                datAportacionFABatch.setAportacionMinima(Double.parseDouble(lineaPartida.nextToken()));
                datAportacionFABatch.setAportacionUniversitaria(Double.parseDouble(lineaPartida.nextToken()));
                datAportacionFABatch.setAportacionExtraordinaria(Double.parseDouble(lineaPartida.nextToken()));
                elementosArchivoFABatch.addElement(datAportacionFABatch);
            }
            in.close(); // Cierra archivo
            openFile.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return elementosArchivoFABatch;
    }
    
    private static int obtenerTipoNomina(String tipo_nomina){
        int tipoNomina = 0;
        for(int i=0; i<NegConstantes.TIPO_DE_NOMINA.length; i++){
            if(tipo_nomina.equals(NegConstantes.TIPO_DE_NOMINA[i])){
                tipoNomina = i+1;
            }
        }
        return tipoNomina;
    }
}