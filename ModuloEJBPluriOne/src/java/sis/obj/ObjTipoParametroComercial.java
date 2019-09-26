package sis.obj;

public class ObjTipoParametroComercial implements java.io.Serializable{
  private int idTipoParametroComercial = 0;
  private String descripcionTipoParametros = "";
  private String tipoTipoParametros = "";

  /**
   * ObjTipoParametroComercial
   *
   * @param idTipoParametroComercial int
   * @param descripcionTipoParametros String
   * @param tipoTipoParametros String
   */
  public ObjTipoParametroComercial(int idTipoParametroComercial,
								   String descripcionTipoParametros,
								   String tipoTipoParametros) {

	this.idTipoParametroComercial=idTipoParametroComercial;
	this.descripcionTipoParametros=descripcionTipoParametros;
	this.tipoTipoParametros=tipoTipoParametros;
  }
  public void setIdTipoParametroComercial(int idTipoParametroComercial) {
	this.idTipoParametroComercial = idTipoParametroComercial;
  }

  public void setDescripcionTipoParametros(String descripcionTipoParametros) {
	this.descripcionTipoParametros = descripcionTipoParametros;
  }

  public void setTipoTipoParametros(String tipoTipoParametros) {
	this.tipoTipoParametros = tipoTipoParametros;
  }

  public int getIdTipoParametroComercial() {
	return idTipoParametroComercial;
  }

  public String getDescripcionTipoParametros() {
	return descripcionTipoParametros;
  }

  public String getTipoTipoParametros() {
	return tipoTipoParametros;
  }

  public ObjTipoParametroComercial() {
  }
}
