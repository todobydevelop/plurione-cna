/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author John R. Juárez
 */
public class ObjClasificacion implements java.io.Serializable {

    private String login;
    private String password;

    private String region;
    private String sucursal;

    private boolean existeRegistroUsuario;

    private int id;
    private int idGrupo;
    private int idTipoClasificacion;
    private String codigo;
    private String descripcion;
    private int idUsuario;
    private int idDependencia;
    private int estadoDeRegistro;

    /**
     * @return the region
     */
    public String getRegion() {
        return region;
    }

    /**
     * @param region the region to set
     */
    public void setRegion(String region) {
        this.region = region;
    }

    /**
     * @return the sucursal
     */
    public String getSucursal() {
        return sucursal;
    }

    /**
     * @param sucursal the sucursal to set
     */
    public void setSucursal(String sucursal) {
        this.sucursal = sucursal;
    }

    /**
     * @return the login
     */
    public String getLogin() {
        return login;
    }

    /**
     * @param login the login to set
     */
    public void setLogin(String login) {
        this.login = login;
    }

    /**
     * @return the password
     */
    public String getPassword() {
        return password;
    }

    /**
     * @param password the password to set
     */
    public void setPassword(String password) {
        this.password = password;
    }

    /**
     * @return the rxisteRegistroUsuario
     */
    public boolean isExisteRegistroUsuario() {
        return existeRegistroUsuario;
    }

    /**
     * @param rxisteRegistroUsuario the rxisteRegistroUsuario to set
     */
    public void setExisteRegistroUsuario(boolean existeRegistroUsuario) {
        this.existeRegistroUsuario = existeRegistroUsuario;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public int getEstadoDeRegistro() {
        return estadoDeRegistro;
    }

    public void setEstadoDeRegistro(int estadoDeRegistro) {
        this.estadoDeRegistro = estadoDeRegistro;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdDependencia() {
        return idDependencia;
    }

    public void setIdDependencia(int idDependencia) {
        this.idDependencia = idDependencia;
    }

    public int getIdGrupo() {
        return idGrupo;
    }

    public void setIdGrupo(int idGrupo) {
        this.idGrupo = idGrupo;
    }

    public int getIdTipoClasificacion() {
        return idTipoClasificacion;
    }

    public void setIdTipoClasificacion(int idTipoClasificacion) {
        this.idTipoClasificacion = idTipoClasificacion;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

}
