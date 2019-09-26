/*
 * ObjReporteEstadistico.java
 *
 * Creada el 19/03/2013, 01:09:08 PM
 *
 * Clase Java desarrollada por Marco Alvarado para PluriOne el día 19/03/2013
 *
 * Para informacion sobre el uso de esta clase, asi como bugs, actualizaciones, o mejoras enviar un mail a
 * malvarado@plurione.bz
 *
 * Cualquier retroalimentación o comentario, contactar al programador
 *
 */

package sis.obj;

import java.io.Serializable;

/**
 * @author Marco Alvarado
 * @version 1.0
 * @author-mail malvarado@plurione.bz
 * @date 19/03/2013
 */
public class ObjReporteEstadistico implements Serializable
{
    
    private String concepto;
    private int[] cantidadesPorMes;
    private int total;
    
    //Información Adicional
    private int plan;
    private String idsGrupos; //Contendrá los ids de los grupos que contienen sus movimientos

    public int[] getCantidadesPorMes()
    {
        return cantidadesPorMes;
    }

    public void setCantidadesPorMes(int[] cantidadesPorMes)
    {
        this.cantidadesPorMes = cantidadesPorMes;
    }

    public String getConcepto()
    {
        return concepto;
    }

    public void setConcepto(String concepto)
    {
        this.concepto = concepto;
    }

    public String getIdsGrupos()
    {
        return idsGrupos;
    }

    public void setIdsGrupos(String idsGrupos)
    {
        this.idsGrupos = idsGrupos;
    }

    public int getPlan()
    {
        return plan;
    }

    public void setPlan(int plan)
    {
        this.plan = plan;
    }

    public int getTotal()
    {
        return total;
    }

    public void setTotal(int total)
    {
        this.total = total;
    }
    
}
