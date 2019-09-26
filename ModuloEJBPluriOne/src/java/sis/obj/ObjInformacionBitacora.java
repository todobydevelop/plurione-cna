/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author aramos
 */
public class ObjInformacionBitacora implements java.io.Serializable{

    private ObjBitacoraDescripcion bitacoraDescripcion;
    private ObjBitacoraArchivos bitacoraArchivos;

    /**
     * @return the bitacoraDescripcion
     */
    public ObjBitacoraDescripcion getBitacoraDescripcion() {
        return bitacoraDescripcion;
    }

    /**
     * @param bitacoraDescripcion the bitacoraDescripcion to set
     */
    public void setBitacoraDescripcion(ObjBitacoraDescripcion bitacoraDescripcion) {
        this.bitacoraDescripcion = bitacoraDescripcion;
    }

    /**
     * @return the bitacoraArchivos
     */
    public ObjBitacoraArchivos getBitacoraArchivos() {
        return bitacoraArchivos;
    }

    /**
     * @param bitacoraArchivos the bitacoraArchivos to set
     */
    public void setBitacoraArchivos(ObjBitacoraArchivos bitacoraArchivos) {
        this.bitacoraArchivos = bitacoraArchivos;
    }
}
