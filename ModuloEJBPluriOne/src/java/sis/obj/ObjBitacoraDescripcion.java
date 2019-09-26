package sis.obj;

public class ObjBitacoraDescripcion implements java.io.Serializable{
	private int idBitacora;
        private double monto;
	private String descripcion;
        private long horaInicioCliente;
        private long horaInicioReal;

	public ObjBitacoraDescripcion(){}

	//metodos set
	public void setIdBitacora(int idBitacora){
		this.idBitacora = idBitacora;
	}
        public void setMonto(double monto){
                this.monto = monto;
        }
        public void setDescripcion(String descripcion) {
                this.descripcion = descripcion;
        }
	public void setHoraInicioCliente(long horaInicioCliente){
		this.horaInicioCliente = horaInicioCliente;
	}
        public void setHoraInicioReal(long horaInicioReal){
                this.horaInicioReal = horaInicioReal;
        }

	//metodos get
	public int getIdBitacora(){
		return idBitacora;
	}
        public double getMonto(){
                return monto;
        }
        public String getDescripcion() {
                return descripcion;
        }
	public long getHoraInicioCliente(){
		return horaInicioCliente;
	}
        public long getHoraInicioReal(){
                return horaInicioReal;
        }
}
