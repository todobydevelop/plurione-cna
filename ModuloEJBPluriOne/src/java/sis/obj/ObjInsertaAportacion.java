/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.obj;

import java.util.ArrayList;
import sis.dat.DatAportacionFA;
import sis.dat.DatClasificacionParticipante;

/**
 *
 * @author Plurione
 */
public class ObjInsertaAportacion implements java.io.Serializable{

    private ArrayList reingresos;
    private ArrayList normales;
    private ArrayList nuevos;
    private ArrayList nuevosClasif;
    private ArrayList normalesClasif;
    private ArrayList reingresosClasif;
    private ArrayList conPrepago;
   

    public ArrayList getReingresos() {
        return reingresos;
    }

    

    public void setReingresos(ArrayList reingresos) {
        this.reingresos = reingresos;
    }

    public ArrayList getNormales() {
        return normales;
    }

    public void setNormales(ArrayList normales) {
        this.normales = normales;
    }

    public ArrayList getNuevos() {
        return nuevos;
    }

    public void setNuevos(ArrayList nuevos) {
        this.nuevos = nuevos;
    }

    public ArrayList getNuevosClasif() {
        return nuevosClasif;
    }

    public void setNuevosClasif(ArrayList nuevosClasif) {
        this.nuevosClasif = nuevosClasif;
    }

    public ArrayList getNormalesClasif() {
        return normalesClasif;
    }

    public void setNormalesClasif(ArrayList normalesClasif) {
        this.normalesClasif = normalesClasif;
    }

    public ArrayList getReingresosClasif() {
        return reingresosClasif;
    }

    public void setReingresosClasif(ArrayList reingresosClasif) {
        this.reingresosClasif = reingresosClasif;
    }

    public ArrayList getConPrepago() {
        return conPrepago;
    }

    public void setConPrepago(ArrayList conPrepago) {
        this.conPrepago = conPrepago;
    }

}
