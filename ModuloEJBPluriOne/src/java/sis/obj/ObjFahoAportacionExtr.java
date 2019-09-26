package sis.obj;

import java.util.Date;

public class ObjFahoAportacionExtr implements java.io.Serializable
{

	private String cveEntidad;
	private int idTransaccion;
	private Date fOperacion;
	private Date fLiquidacion;
	private String txReferencia1;
	private String txReferencia2;
	private String bEnviaMonex;
	private String bCancelaMonex;
	private Date fhEnviaMonex;
	private Date fhCancelaMonex;
	private String bRegistraPlurione;
	private String bCancelaPlurione;
	private Date fhRegistraPlurione;
	private Date fhCancelaPlurione;
	private int idBanco;
	private String idCuentaBanco;
	private String descBanco;
	private float impAportacion;
	private String txNota;
	private String sitInversion;
	private Date fhInversion;
	private String txComentarioInversion;
	private int folioOrden;
	private int idReferencia;
	private String nomCajon;
	private String nombre;
	private int cuenta;

	public ObjFahoAportacionExtr() {
		super();
	}

	public String getCveEntidad()
	{
		return cveEntidad;
	}

	public int getIdTransaccion()
	{
		return idTransaccion;
	}

	public Date getFOperacion()
	{
		return fOperacion;
	}

	public Date getFLiquidacion()
	{
		return fLiquidacion;
	}

	public String getTxReferencia1()
	{
		return txReferencia1;
	}

	public String getTxReferencia2()
	{
		return txReferencia2;
	}
	public String getBEnviaMonex()
	{
		return bEnviaMonex;
	}

	public String getBancelaMonex()
	{
		return bCancelaMonex;
}

	public Date getFhEnviaMonex()
	{
		return fhEnviaMonex;
	}

	public Date getFhCancelaMonex()
	{
		return fhCancelaMonex;
	}

	public String getBRegistraPlurione()
	{
		return bRegistraPlurione;
	}

	public String getBCancelaPlurione()
	{
		return bCancelaPlurione;
	}

	public Date getFhRegistraPlurione()
	{
		return fhRegistraPlurione;
	}
	public Date getFhCancelaPlurione()
	{
		return fhCancelaPlurione;
	}

	public int getIdBanco()
	{
		return idBanco;
	}

	public String getIdCuentaBanco()
	{
		return idCuentaBanco;
	}

	public String getDescBanco()
	{
		return descBanco;
	}

	public float getImpAportacion()
	{
		return impAportacion;
	}

	public String getTxNota()
	{
		return txNota;
	}

	public String getSitInversion()
	{
		return sitInversion;
	}

	public Date getFhInversion()
	{
		return fhInversion;
	}

	public String getTxComentarioInversion()
	{
		return txComentarioInversion;
	}

	public int getFolioOrden()
	{
		return folioOrden;
	}

	public int getIdReferencia()
	{
		return idReferencia;
	}

	public String getNomCajon()
	{
		return nomCajon;
	}

	public String getNombre() {
		return nombre;
	}

	public int getCuenta() {
		return cuenta;
	}

	public void setCveEntidad (String cveEntidad)
	{
		this.cveEntidad = cveEntidad;
	}

	public void setIdTransaccion (int idTransaccion)
	{
		this.idTransaccion = idTransaccion;
	}

	public void  setFOperacion (Date fOperacion)
	{
		this.fOperacion = fOperacion;
	}

	public void  setFLiquidacion (Date fLiquidacion)
	{
		this.fLiquidacion = fLiquidacion;
	}

	public void  setTxReferencia1 (String txReferencia1)
	{
		this.txReferencia1 = txReferencia1;
	}

	public void  setTxReferencia2 (String txReferencia2 )
	{
		this.txReferencia2  = txReferencia2;
	}

	public void  setBEnviaMonex (String bEnviaMonex )
	{
		this.bEnviaMonex  = bEnviaMonex;
	}
	public void  setBCancelaMonex (String bCancelaMonex)
	{
		this.bCancelaMonex  = bCancelaMonex;
	}
	public void  setFhEnviaMonex (Date fhEnviaMonex)
	{
		this.fhEnviaMonex = fhEnviaMonex;
	}

	public void  setFhCancelaMonex  (Date fhCancelaMonex)
	{
		this.fhCancelaMonex = fhCancelaMonex;
	}

	public void  setBRegistraPlurione  (String bRegistraPlurione)
	{
		this.bRegistraPlurione = bRegistraPlurione;
	}

	public void  setBCancelaPlurione  (String bCancelaPlurione )
	{
		this.bCancelaPlurione  = bCancelaPlurione;
	}
	public void  setFhRegistraPlurione (Date fhRegistraPlurione)
	{
		this.fhRegistraPlurione = fhRegistraPlurione;
	}

	public void  setFhCancelaPlurione  (Date fhCancelaPlurione)
	{
		this.fhCancelaPlurione = fhCancelaPlurione;
	}

	public void  setIdBanco (int idBanco)
	{
		this.idBanco = idBanco;
	}

	public void  setIdCuentaBanco  (String idCuentaBanco)
	{
		this.idCuentaBanco = idCuentaBanco;
	}

	public void  setDescBanco  (String descBanco)
	{
		this.descBanco = descBanco;
	}

	public void  setImpAportacion (float impAportacion)
	{
		this.impAportacion = impAportacion;
	}

	public void  setTxNota (String txNota)
	{
		this.txNota = txNota;
	}

	public void  setSitInversion  (String sitInversion)
	{
		this.sitInversion = sitInversion;
	}

	public void  setFhInversion  (Date fhInversion)
	{
		this.fhInversion = fhInversion;
	}

	public void  setTxComentarioInversion  (String txComentarioInversion)
	{
		this.txComentarioInversion = txComentarioInversion;
	}

	public void  setFolioOrden (int folioOrden)
	{
		this.folioOrden = folioOrden;
	}

	public void  setIdReferencia (int idReferencia)
	{
		this.idReferencia = idReferencia;
	}

	public void  setNomCajon  (String nomCajon)
	{
		this.nomCajon = nomCajon;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setCuenta(int cuenta) {
		this.cuenta = cuenta;
	}

}
