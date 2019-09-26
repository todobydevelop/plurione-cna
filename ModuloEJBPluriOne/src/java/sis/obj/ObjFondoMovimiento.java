package sis.obj;

/**
 * <p>Title: </p>
 *
 * <p>Description: </p>
 *
 * <p>Copyright: Copyright (c) 2006</p>
 *
 * <p>Company: </p>
 *
 * @author not attributable
 * @version 1.0
 */
public class ObjFondoMovimiento implements java.io.Serializable {
	public ObjFondoMovimiento() {
	}
	public ObjRelacionFondo objRelacionFondo = new ObjRelacionFondo();
	public ObjTipoMovimiento objTipoMovimiento = new ObjTipoMovimiento();
}
