package sis.obj;

public class ObjMovimientosVisibles  implements java.io.Serializable {
	long idGrupo;
	long plan;
	long idTipoMovimiento;

	public ObjMovimientosVisibles() {
	}

	public long getIdGrupo() {
		return idGrupo;
	}

	public long getIdTipoMovimiento() {
		return idTipoMovimiento;
	}

	public long getPlan() {
		return plan;
	}

	public void setIdGrupo(long idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setIdTipoMovimiento(long idTipoMovimiento) {
		this.idTipoMovimiento = idTipoMovimiento;
	}

	public void setPlan(long plan) {
		this.plan = plan;
	}


}
