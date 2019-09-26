/*
 * OrdenarAportacionesBeneficiariosPorIdCuentaDelParticipante.java
 *
 * Creada el 18/09/2012, 11:20:11 AM
 *
 * Clase Java desarrollada por Marco Alvarado para PluriOne el día 18/09/2012
 *
 * Para informacion sobre el uso de esta clase, asi como bugs, actualizaciones, o mejoras enviar un mail a
 * malvarado@plurione.bz
 *
 * Cualquier retroalimentación o comentario, contactar al programador
 *
 */

package sis.neg;

import java.util.Comparator;
import sis.obj.ObjAportacionesBeneficiario;

/**
 * @author Marco Alvarado
 * @version 1.0
 * @author-mail malvarado@plurione.bz
 * @date 18/09/2012
 */
public class OrdenarAportacionesBeneficiariosPorIdCuentaDelParticipante implements Comparator
{

    //Versión 4 Java (cast)
    public int compare(Object o1, Object o2)
    {
        return ((ObjAportacionesBeneficiario)o1).getIdCuenta() - ((ObjAportacionesBeneficiario)o2).getIdCuenta();
    }
}
