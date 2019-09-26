package sis.obj;

public class ObjFechasMancera implements java.io.Serializable {

        //ACTUALIZAR CALENDARIO EY//<editor-fold defaultstate="collapsed" desc="Calendario Mancera 2018">
        //NOTA todos los conteos de fecha entre cada quincena especifica deben de ser iguales para las siguientes variables:
    //diasACalcular2018
    //fechasMancera2018
    //fechasStringMancera2018
    //IMPORTANTE QUE SOLO SEAN 21 PAGOS MAXIMO
    private int diasACalcularActual[];
    
    private String fechaStringInicialMancera;
    
    private long fechaInicialMancera;
    private long fechaInicialManceraInicioDia;

    
    
    private String fechasStringManceraActual[];
    
    //IMPORTANTE, la longitud de diasACalcularActual y fechasManceraActual siempre deben de coincidir
    private long fechasManceraActual[];

    private long fechasManceraActualAportaciones[];

    public int[] getDiasACalcularActual() {
        return diasACalcularActual;
    }

    public void setDiasACalcularActual(int[] diasACalcularActual) {
        this.diasACalcularActual = diasACalcularActual;
    }

    public String getFechaStringInicialMancera() {
        return fechaStringInicialMancera;
    }

    public void setFechaStringInicialMancera(String fechaStringInicialMancera) {
        this.fechaStringInicialMancera = fechaStringInicialMancera;
    }

    public long getFechaInicialMancera() {
        return fechaInicialMancera;
    }

    public void setFechaInicialMancera(long fechaInicialMancera) {
        this.fechaInicialMancera = fechaInicialMancera;
    }

    public long getFechaInicialManceraInicioDia() {
        return fechaInicialManceraInicioDia;
    }

    public void setFechaInicialManceraInicioDia(long fechaInicialManceraInicioDia) {
        this.fechaInicialManceraInicioDia = fechaInicialManceraInicioDia;
    }

    public String[] getFechasStringManceraActual() {
        return fechasStringManceraActual;
    }

    public void setFechasStringManceraActual(String[] fechasStringManceraActual) {
        this.fechasStringManceraActual = fechasStringManceraActual;
    }

    public long[] getFechasManceraActual() {
        return fechasManceraActual;
    }

    public void setFechasManceraActual(long[] fechasManceraActual) {
        this.fechasManceraActual = fechasManceraActual;
    }

    public long[] getFechasManceraActualAportaciones() {
        return fechasManceraActualAportaciones;
    }

    public void setFechasManceraActualAportaciones(long[] fechasManceraActualAportaciones) {
        this.fechasManceraActualAportaciones = fechasManceraActualAportaciones;
    }
    
    public void setFechas(String fechaStringInicialMancera, String[] fechasStringManceraActual){
        this.fechaStringInicialMancera = fechaStringInicialMancera;
        this.fechasStringManceraActual = fechasStringManceraActual;
       fechaStringInicialMancera= sis.neg.HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(fechaStringInicialMancera));
       for(int i=0; i<fechasStringManceraActual.length; i++){
                    fechasStringManceraActual[i]= sis.neg.HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(fechasStringManceraActual[i]));
               }
        fechaInicialMancera = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaStringInicialMancera));
        fechaInicialManceraInicioDia = sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaStringInicialMancera));
        
        fechasManceraActual = new long[fechasStringManceraActual.length];
        for(int i=0; i<fechasStringManceraActual.length; i++){
            fechasManceraActual[i] = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechasStringManceraActual[i]));
        }

        fechasManceraActualAportaciones = new long[fechasStringManceraActual.length];
        for(int i=0; i<fechasStringManceraActual.length; i++){
            fechasManceraActualAportaciones[i] = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechasStringManceraActual[i]));
        }

        diasACalcularActual = new int[fechasManceraActual.length];
        long fechaAnterior=fechaInicialMancera;
        for(int i=0; i<fechasManceraActual.length; i++){
            diasACalcularActual[i] = sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fechasManceraActual[i],fechaAnterior);
            fechaAnterior = fechasManceraActual[i];
        }

    }
    
     public void setFechas(String parametroFechaStringInicialMancera, String parametroFechaStringManceraActual){
        String[] fechasStringManceraActual = parametroFechaStringManceraActual.split(",");
        setFechas(parametroFechaStringInicialMancera,fechasStringManceraActual);
    }
   
    
        //</editor-fold>

}