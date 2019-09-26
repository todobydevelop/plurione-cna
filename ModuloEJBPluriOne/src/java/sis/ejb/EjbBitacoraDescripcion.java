package sis.ejb;

import javax.ejb.SessionBean;
import javax.ejb.SessionContext;
import javax.naming.NamingException;

import sis.mbd.MbdBitacoraDescripcion;

public class EjbBitacoraDescripcion extends MbdBitacoraDescripcion implements SessionBean {
    SessionContext sessionContext;
    public void ejbCreate() {
    }
    public void ejbRemove() {
    }
    public void ejbActivate() {
    }
    public void ejbPassivate() {
    }
    public void setSessionContext(SessionContext sessionContext) {
	this.sessionContext = sessionContext;
    }

	/**
	 * EjbBitacoraDescripcion
	 *
	 * @throws NamingException
	 */
	public EjbBitacoraDescripcion() throws NamingException {
	}
}
