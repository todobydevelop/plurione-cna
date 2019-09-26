package sis.dat;

public class DatValCalculadoraUniversal implements java.io.Serializable{

    private String clave;
    private String periodicidad;
    private double topeMaximoPrestar;
    private double aguinaldo;
    private double fondoDeAhorro;
    private double resultado;

    /**
     * @return the clave
     */
    public String getClave() {
        return clave;
    }

    /**
     * @param clave the clave to set
     */
    public void setClave(String clave) {
        this.clave = clave;
    }

    /**
     * @return the periodicidad
     */
    public String getPeriodicidad() {
        return periodicidad;
    }

    /**
     * @param periodicidad the periodicidad to set
     */
    public void setPeriodicidad(String periodicidad) {
        this.periodicidad = periodicidad;
    }

    /**
     * @return the topeMaximoPrestar
     */
    public double getTopeMaximoPrestar() {
        return topeMaximoPrestar;
    }

    /**
     * @param topeMaximoPrestar the topeMaximoPrestar to set
     */
    public void setTopeMaximoPrestar(double topeMaximoPrestar) {
        this.topeMaximoPrestar = topeMaximoPrestar;
    }

    /**
     * @return the aguinaldo
     */
    public double getAguinaldo() {
        return aguinaldo;
    }

    /**
     * @param aguinaldo the aguinaldo to set
     */
    public void setAguinaldo(double aguinaldo) {
        this.aguinaldo = aguinaldo;
    }

    /**
     * @return the fondoDeAhorro
     */
    public double getFondoDeAhorro() {
        return fondoDeAhorro;
    }

    /**
     * @param fondoDeAhorro the fondoDeAhorro to set
     */
    public void setFondoDeAhorro(double fondoDeAhorro) {
        this.fondoDeAhorro = fondoDeAhorro;
    }

    /**
     * @return the resultado
     */
    public double getResultado() {
        return resultado;
    }

    /**
     * @param resultado the resultado to set
     */
    public void setResultado(double resultado) {
        this.resultado = resultado;
    }

}
