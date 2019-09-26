package sis.obj;

public class ObjListaParticipantesInfMov extends ObjParticipante implements java.io.Serializable {
	public ObjListaParticipantesInfMov() {
	}

	public ObjSaldosMovimientosFA getOsmfa() {
		return osmfa;
	}

	public double getDiferencia() {
		return diferencia;
	}

	public void setOsmfa(ObjSaldosMovimientosFA osmfa) {
		this.osmfa = osmfa;
	}

	public void setDiferencia(double diferencia) {
		this.diferencia = diferencia;
	}

	ObjSaldosMovimientosFA osmfa;
	double diferencia;
}
