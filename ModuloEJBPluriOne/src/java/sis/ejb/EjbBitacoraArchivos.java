package sis.ejb;

import javax.ejb.SessionBean;
import javax.ejb.SessionContext;
import javax.naming.NamingException;

import sis.mbd.MbdBitacoraArchivos;

public class EjbBitacoraArchivos extends MbdBitacoraArchivos implements SessionBean {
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
	 * EjbBitacoraArchivos
	 *
	 * @throws NamingException
	 */
	public EjbBitacoraArchivos() throws NamingException {
	}
}
