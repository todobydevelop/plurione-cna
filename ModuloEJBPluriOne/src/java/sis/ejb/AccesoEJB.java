package sis.ejb;

import javax.naming.*;
import javax.rmi.PortableRemoteObject;
import java.lang.String;

import java.util.Hashtable;
import java.util.Properties;
import com.monex.seguridad.servicios.InfoSeguridad;

public class  AccesoEJB {
	private static final String ERROR_NULL_REMOTE = "Remote interface reference is null.  It must be created by calling one of the Home interface methods first.";
	private static final int MAX_OUTPUT_LINE_LENGTH = 100;

	public EjbAportacionRemote inicializaEjbAportacion() {
			EjbAportacionRemote ejbAportacionRemote = null;
			EjbAportacionHome ejbAportacionHome = null;
		try {
			Context context = getInitialContext();
			Object refAportacion = context.lookup("EjbAportacion");
			ejbAportacionHome = (EjbAportacionHome) PortableRemoteObject.narrow(refAportacion, EjbAportacionHome.class);
			ejbAportacionRemote = ejbAportacionHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbAportacionRemote;
	}

	public EjbBitacoraRemote inicializaEjbBitacora() {
		EjbBitacoraRemote ejbBitacoraRemote = null;
		EjbBitacoraHome ejbBitacoraHome = null;
		try {
			Context context = getInitialContext();
			Object refBitacora = context.lookup("EjbBitacora");
			ejbBitacoraHome = (EjbBitacoraHome) PortableRemoteObject.narrow(refBitacora, EjbBitacoraHome.class);
			ejbBitacoraRemote = ejbBitacoraHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbBitacoraRemote;
	}

	public EjbBitacoraArchivosRemote inicializaEjbBitacoraArchivos() {
		EjbBitacoraArchivosRemote ejbBitacoraArchivosRemote = null;
		EjbBitacoraArchivosHome ejbBitacoraArchivosHome = null;
		try {
			Context context = getInitialContext();
			Object refBitacoraArchivos = context.lookup("EjbBitacoraArchivos");
			ejbBitacoraArchivosHome = (EjbBitacoraArchivosHome) PortableRemoteObject.narrow(refBitacoraArchivos, EjbBitacoraArchivosHome.class);
			ejbBitacoraArchivosRemote = ejbBitacoraArchivosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbBitacoraArchivosRemote;
	}

	public EjbBitacoraDescripcionRemote inicializaEjbBitacoraDescripcion() {
		EjbBitacoraDescripcionRemote ejbBitacoraDescripcionRemote = null;
		EjbBitacoraDescripcionHome ejbBitacoraDescripcionHome = null;
		try {
			Context context = getInitialContext();
			Object refBitacoraDescripcion = context.lookup("EjbBitacoraDescripcion");
			ejbBitacoraDescripcionHome = (EjbBitacoraDescripcionHome) PortableRemoteObject.narrow(refBitacoraDescripcion, EjbBitacoraDescripcionHome.class);
			ejbBitacoraDescripcionRemote = ejbBitacoraDescripcionHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbBitacoraDescripcionRemote;
	}

	public EjbCorporativosRemote inicializaEjbCorporativos() {
		EjbCorporativosRemote ejbCorporativosRemote = null;
		EjbCorporativosHome ejbCorporativosHome = null;
		try {
			Context context = getInitialContext();
			Object refCorporativos = context.lookup("EjbCorporativos");
			ejbCorporativosHome = (EjbCorporativosHome) PortableRemoteObject.narrow(refCorporativos, EjbCorporativosHome.class);
			ejbCorporativosRemote = ejbCorporativosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbCorporativosRemote;
	}

	public EjbCuentasRemote inicializaEjbCuentas() {
		EjbCuentasRemote ejbCuentasRemote = null;
		EjbCuentasHome ejbCuentasHome = null;
		try {
			Context context = getInitialContext();
			Object refCuentas = context.lookup("EjbCuentas");
			ejbCuentasHome = (EjbCuentasHome) PortableRemoteObject.narrow(refCuentas, EjbCuentasHome.class);
			ejbCuentasRemote = ejbCuentasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbCuentasRemote;
	}

	public EjbDeshacerMovimientosRemote inicializaEjbDeshacerMovimientos() {
		EjbDeshacerMovimientosRemote ejbDeshacerMovimientosRemote = null;
		EjbDeshacerMovimientosHome ejbDeshacerMovimientosHome = null;
		try {
			Context context = getInitialContext();
			Object refDeshacerMovimientos = context.lookup("EjbDeshacerMovimientos");
			ejbDeshacerMovimientosHome = (EjbDeshacerMovimientosHome) PortableRemoteObject.narrow(refDeshacerMovimientos, EjbDeshacerMovimientosHome.class);
			ejbDeshacerMovimientosRemote = ejbDeshacerMovimientosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbDeshacerMovimientosRemote;
	}

	public EjbDocumentosRemote inicializaEjbDocumentos() {
		EjbDocumentosRemote ejbDocumentosRemote = null;
		EjbDocumentosHome ejbDocumentosHome = null;
		try {
			Context context = getInitialContext();
			Object refDocumentos = context.lookup("EjbDocumentos");
			ejbDocumentosHome = (EjbDocumentosHome) PortableRemoteObject.narrow(refDocumentos, EjbDocumentosHome.class);
			ejbDocumentosRemote = ejbDocumentosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbDocumentosRemote;
	}

	public EjbEstadoDeCuentaClienteRemote inicializaEjbEstadoDeCuentaCliente() {
		EjbEstadoDeCuentaClienteRemote ejbEstadoDeCuentaClienteRemote = null;
		EjbEstadoDeCuentaClienteHome ejbEstadoDeCuentaClienteHome = null;
		try {
			Context context = getInitialContext();
			Object refEstadoDeCuentaCliente = context.lookup("EjbEstadoDeCuentaCliente");
			ejbEstadoDeCuentaClienteHome = (EjbEstadoDeCuentaClienteHome) PortableRemoteObject.narrow(refEstadoDeCuentaCliente, EjbEstadoDeCuentaClienteHome.class);
			ejbEstadoDeCuentaClienteRemote = ejbEstadoDeCuentaClienteHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbEstadoDeCuentaClienteRemote;
	}

	public EjbEstadoDeCuentaParticipanteRemote inicializaEjbEstadoDeCuentaParticipante() {
		EjbEstadoDeCuentaParticipanteRemote ejbEstadoDeCuentaParticipanteRemote = null;
		EjbEstadoDeCuentaParticipanteHome ejbEstadoDeCuentaParticipanteHome = null;
		try {
			Context context = getInitialContext();
			Object refEstadoDeCuentaParticipante		= context.lookup("EjbEstadoDeCuentaParticipante");
			ejbEstadoDeCuentaParticipanteHome			= (EjbEstadoDeCuentaParticipanteHome)		PortableRemoteObject.narrow(refEstadoDeCuentaParticipante,		EjbEstadoDeCuentaParticipanteHome.class);
			ejbEstadoDeCuentaParticipanteRemote			= ejbEstadoDeCuentaParticipanteHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbEstadoDeCuentaParticipanteRemote;
	}

	public EjbFondosRemote inicializaEjbFondos() {
		EjbFondosRemote ejbFondosRemote = null;
		EjbFondosHome ejbFondosHome = null;
		try {
			Context context = getInitialContext();
			Object refFondos = context.lookup("EjbFondos");
			ejbFondosHome = (EjbFondosHome) PortableRemoteObject.narrow(refFondos, EjbFondosHome.class);
			ejbFondosRemote = ejbFondosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbFondosRemote;
	}

	public EjbGruposRemote inicializaEjbGrupos() {
		EjbGruposRemote ejbGruposRemote = null;
		EjbGruposHome ejbGruposHome = null;
		try {
			Context context = getInitialContext();
			Object refGrupos = context.lookup("EjbGrupos");
			ejbGruposHome = (EjbGruposHome) PortableRemoteObject.narrow(refGrupos, EjbGruposHome.class);
			ejbGruposRemote = ejbGruposHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbGruposRemote;
	}

	public EjbIndicesRemote inicializaEjbIndices() {
		EjbIndicesRemote ejbIndicesRemote = null;
		EjbIndicesHome ejbIndicesHome = null;
		try {
			Context context = getInitialContext();
			Object refIndices = context.lookup("EjbIndices");
			ejbIndicesHome = (EjbIndicesHome) PortableRemoteObject.narrow(refIndices, EjbIndicesHome.class);
			ejbIndicesRemote = ejbIndicesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbIndicesRemote;
	}

	public EjbInteresesRemote inicializaEjbIntereses() {
		EjbInteresesRemote ejbInteresesRemote = null;
		EjbInteresesHome ejbInteresesHome = null;
		try {
			Context context = getInitialContext();
			Object refIntereses = context.lookup("EjbIntereses");
			ejbInteresesHome = (EjbInteresesHome) PortableRemoteObject.narrow(refIntereses, EjbInteresesHome.class);
			ejbInteresesRemote = ejbInteresesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbInteresesRemote;
	}

	public EjbLiquidacionesRemote inicializaEjbLiquidaciones() {
		EjbLiquidacionesRemote ejbLiquidacionesRemote = null;
		EjbLiquidacionesHome ejbLiquidacionesHome = null;
		try {
			Context context = getInitialContext();
			Object refLiquidaciones = context.lookup("EjbLiquidaciones");
			ejbLiquidacionesHome = (EjbLiquidacionesHome) PortableRemoteObject.narrow(refLiquidaciones, EjbLiquidacionesHome.class);
			ejbLiquidacionesRemote = ejbLiquidacionesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbLiquidacionesRemote;
	}

	public EjbMensajesRemote inicializaEjbMensajes() {
		EjbMensajesRemote ejbMensajesRemote = null;
		EjbMensajesHome ejbMensajesHome = null;
		try {
			Context context = getInitialContext();
			Object refMensajes = context.lookup("EjbMensajes");
			ejbMensajesHome = (EjbMensajesHome) PortableRemoteObject.narrow(refMensajes, EjbMensajesHome.class);
			ejbMensajesRemote = ejbMensajesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbMensajesRemote;
	}

	public EjbMovimientosRemote inicializaEjbMovimientos() {
		EjbMovimientosRemote ejbMovimientosRemote = null;
		EjbMovimientosHome ejbMovimientosHome = null;
		try {
			Context context = getInitialContext();
			Object refMovimientos = context.lookup("EjbMovimientos");
			ejbMovimientosHome = (EjbMovimientosHome) PortableRemoteObject.narrow(refMovimientos, EjbMovimientosHome.class);
			ejbMovimientosRemote = ejbMovimientosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbMovimientosRemote;
	}

	public EjbParametrosRemote inicializaEjbParametros() {
		EjbParametrosRemote ejbParametrosRemote = null;
		EjbParametrosHome ejbParametrosHome = null;
		try {
			Context context = getInitialContext();
			Object refParametros = context.lookup("EjbParametros");
			ejbParametrosHome = (EjbParametrosHome) PortableRemoteObject.narrow(refParametros, EjbParametrosHome.class);
			ejbParametrosRemote = ejbParametrosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbParametrosRemote;
	}

	public EjbParticipantesRemote inicializaEjbParticipantes() {
		EjbParticipantesRemote ejbParticipantesRemote = null;
		EjbParticipantesHome ejbParticipantesHome = null;
		try {
			Context context = getInitialContext();
			Object refParticipantes = context.lookup("EjbParticipantes");
			ejbParticipantesHome = (EjbParticipantesHome) PortableRemoteObject.narrow(refParticipantes, EjbParticipantesHome.class);
			ejbParticipantesRemote = ejbParticipantesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbParticipantesRemote;
	}

	public EjbPermisosRemote inicializaEjbPermisos() {
		EjbPermisosRemote ejbPermisosRemote = null;
		EjbPermisosHome ejbPermisosHome = null;
		try {
			Context context = getInitialContext();
			Object refPermisos = context.lookup("EjbPermisos");
			ejbPermisosHome = (EjbPermisosHome) PortableRemoteObject.narrow(refPermisos, EjbPermisosHome.class);
			ejbPermisosRemote = ejbPermisosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbPermisosRemote;
	}

	public EjbPermisosGrupoRemote inicializaEjbPermisosGrupo() {
		EjbPermisosGrupoRemote ejbPermisosGrupoRemote = null;
		EjbPermisosGrupoHome ejbPermisosGrupoHome = null;
		try {
			Context context = getInitialContext();
			Object refPermisosGrupo = context.lookup("EjbPermisosGrupo");
			ejbPermisosGrupoHome = (EjbPermisosGrupoHome) PortableRemoteObject.narrow(refPermisosGrupo, EjbPermisosGrupoHome.class);
			ejbPermisosGrupoRemote = ejbPermisosGrupoHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbPermisosGrupoRemote;
	}

	public EjbPrepagosRemote inicializaEjbPrepagos() {
	EjbPrepagosRemote ejbPrepagosRemote = null;
	EjbPrepagosHome ejbPrepagosHome = null;
		try {
			Context context = getInitialContext();
			Object refPrepagos = context.lookup("EjbPrepagos");
			ejbPrepagosHome = (EjbPrepagosHome) PortableRemoteObject.narrow(refPrepagos, EjbPrepagosHome.class);
			ejbPrepagosRemote = ejbPrepagosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbPrepagosRemote;
	}

	public EjbPrestamosRemote inicializaEjbPrestamos() {
		EjbPrestamosRemote ejbPrestamosRemote = null;
		EjbPrestamosHome ejbPrestamosHome = null;
		try {
			Context context = getInitialContext();
			Object refPrestamos = context.lookup("EjbPrestamos");
			ejbPrestamosHome = (EjbPrestamosHome) PortableRemoteObject.narrow(refPrestamos, EjbPrestamosHome.class);
			ejbPrestamosRemote = ejbPrestamosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbPrestamosRemote;
	}

	public EjbRelacionCorporativosRemote inicializaEjbRelacionCorporativos() {
		EjbRelacionCorporativosRemote ejbRelacionCorporativosRemote = null;
		EjbRelacionCorporativosHome ejbRelacionCorporativosHome = null;
		try {
			Context context = getInitialContext();
			Object refRelacionCorporativos = context.lookup("EjbRelacionCorporativos");
			ejbRelacionCorporativosHome = (EjbRelacionCorporativosHome) PortableRemoteObject.narrow(refRelacionCorporativos, EjbRelacionCorporativosHome.class);
			ejbRelacionCorporativosRemote = ejbRelacionCorporativosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbRelacionCorporativosRemote;
	}

	public EjbReporteFiniquitoRemote inicializaEjbReporteFiniquito() {
		EjbReporteFiniquitoRemote ejbReporteFiniquitoRemote = null;
		EjbReporteFiniquitoHome ejbReporteFiniquitoHome = null;
		try {
			Context context = getInitialContext();
			Object refReporteFiniquito = context.lookup("EjbReporteFiniquito");
			ejbReporteFiniquitoHome = (EjbReporteFiniquitoHome) PortableRemoteObject.narrow(refReporteFiniquito, EjbReporteFiniquitoHome.class);
			ejbReporteFiniquitoRemote = ejbReporteFiniquitoHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbReporteFiniquitoRemote;
	}

	public EjbReporteMovimientosClienteRemote inicializaEjbReporteMovimientosCliente() {
		EjbReporteMovimientosClienteRemote ejbReporteMovimientosClienteRemote = null;
		EjbReporteMovimientosClienteHome ejbReporteMovimientosClienteHome = null;
		try {
			Context context = getInitialContext();
			Object refReporteMovimientosCliente = context.lookup("EjbReporteMovimientosCliente");
			ejbReporteMovimientosClienteHome = (EjbReporteMovimientosClienteHome) PortableRemoteObject.narrow(refReporteMovimientosCliente, EjbReporteMovimientosClienteHome.class);
			ejbReporteMovimientosClienteRemote = ejbReporteMovimientosClienteHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbReporteMovimientosClienteRemote;
	}

	public EjbReporteMovimientosParticipanteRemote inicializaEjbReporteMovimientosParticipante() {
		EjbReporteMovimientosParticipanteRemote ejbReporteMovimientosParticipanteRemote = null;
		EjbReporteMovimientosParticipanteHome ejbReporteMovimientosParticipanteHome = null;
		try {
			Context context = getInitialContext();
			Object refReporteMovimientosParticipante = context.lookup("EjbReporteMovimientosParticipante");
			ejbReporteMovimientosParticipanteHome = (EjbReporteMovimientosParticipanteHome)	PortableRemoteObject.narrow(refReporteMovimientosParticipante,	EjbReporteMovimientosParticipanteHome.class);
			ejbReporteMovimientosParticipanteRemote = ejbReporteMovimientosParticipanteHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbReporteMovimientosParticipanteRemote;
	}

	public EjbResumenComercialEmpresasRemote inicializaEjbResumenComercialEmpresas() {
		EjbResumenComercialEmpresasRemote ejbResumenComercialEmpresasRemote = null;
		EjbResumenComercialEmpresasHome ejbResumenComercialEmpresasHome = null;
		try {
			Context context = getInitialContext();
			Object refResumenComercialEmpresas = context.lookup("EjbResumenComercialEmpresas");
			ejbResumenComercialEmpresasHome = (EjbResumenComercialEmpresasHome) PortableRemoteObject.narrow(refResumenComercialEmpresas, EjbResumenComercialEmpresasHome.class);
			ejbResumenComercialEmpresasRemote = ejbResumenComercialEmpresasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbResumenComercialEmpresasRemote;
	}

	public EjbResumenDeControlEmpresasRemote inicializaEjbResumenDeControlEmpresas() {
		EjbResumenDeControlEmpresasRemote ejbResumenDeControlEmpresasRemote = null;
		EjbResumenDeControlEmpresasHome ejbResumenDeControlEmpresasHome = null;
		try {
			Context context = getInitialContext();
			Object refResumenDeControlEmpresas = context.lookup("EjbResumenDeControlEmpresas");
			ejbResumenDeControlEmpresasHome = (EjbResumenDeControlEmpresasHome) PortableRemoteObject.narrow(refResumenDeControlEmpresas, EjbResumenDeControlEmpresasHome.class);
			ejbResumenDeControlEmpresasRemote = ejbResumenDeControlEmpresasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbResumenDeControlEmpresasRemote;
	}

	public EjbResumenDeEmpresasRemote inicializaEjbResumenDeEmpresas() {
		EjbResumenDeEmpresasRemote ejbResumenDeEmpresasRemote = null;
		EjbResumenDeEmpresasHome ejbResumenDeEmpresasHome = null;
		try {
			Context context = getInitialContext();
			Object refResumenDeEmpresas = context.lookup("EjbResumenDeEmpresas");
			ejbResumenDeEmpresasHome = (EjbResumenDeEmpresasHome)				PortableRemoteObject.narrow(refResumenDeEmpresas,				EjbResumenDeEmpresasHome.class);
			ejbResumenDeEmpresasRemote = ejbResumenDeEmpresasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbResumenDeEmpresasRemote;
	}

	public EjbRetirosRemote inicializaEjbRetiros() {
		EjbRetirosRemote ejbRetirosRemote = null;
		EjbRetirosHome ejbRetirosHome = null;
		try {
			Context context = getInitialContext();
			Object refRetiros = context.lookup("EjbRetiros");
			ejbRetirosHome = (EjbRetirosHome) PortableRemoteObject.narrow(refRetiros, EjbRetirosHome.class);
			ejbRetirosRemote = ejbRetirosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbRetirosRemote;
	}

	public EjbTipoMovimientosRemote inicializaEjbTipoMovimientos() {
		EjbTipoMovimientosRemote ejbTipoMovimientosRemote = null;
		EjbTipoMovimientosHome ejbTipoMovimientosHome = null;
		try {
			Context context = getInitialContext();
			Object refTipoMovimientos= context.lookup("EjbTipoMovimientos");
			ejbTipoMovimientosHome= (EjbTipoMovimientosHome)PortableRemoteObject.narrow(refTipoMovimientos,EjbTipoMovimientosHome.class);
			ejbTipoMovimientosRemote= ejbTipoMovimientosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbTipoMovimientosRemote;
	}

	public EjbUsuariosRemote inicializaEjbUsuarios() {
		EjbUsuariosRemote ejbUsuariosRemote = null;
		EjbUsuariosHome ejbUsuariosHome = null;

		try {
			Context context = getInitialContext();
			Object refUsuarios = context.lookup("EjbUsuarios");
			ejbUsuariosHome = (EjbUsuariosHome) PortableRemoteObject.narrow(refUsuarios, EjbUsuariosHome.class);
			ejbUsuariosRemote = ejbUsuariosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbUsuariosRemote;
	}

	public EjbMovimientosVisiblesRemote inicializaEjbMovimientosVisibles() {
		EjbMovimientosVisiblesRemote ejbMovimientosVisiblesRemote = null;
		EjbMovimientosVisiblesHome ejbMovimientosVisiblesHome = null;

		try {
			Context context = getInitialContext();
			Object refMovimientosVisibles = context.lookup("EjbMovimientosVisibles");
			ejbMovimientosVisiblesHome = (EjbMovimientosVisiblesHome) PortableRemoteObject.narrow(refMovimientosVisibles, EjbMovimientosVisiblesHome.class);
			ejbMovimientosVisiblesRemote = ejbMovimientosVisiblesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbMovimientosVisiblesRemote;
	}

	public EjbDigitoVerificadorRemote inicializaEjbDigitoVerificador() {
		EjbDigitoVerificadorRemote ejbDigitoVerificadorRemote = null;
		EjbDigitoVerificadorHome ejbDigitoVerificadorHome = null;
		try {
			Context context = getInitialContext();
			Object refDigitoVerificador = context.lookup("EjbDigitoVerificador");
			ejbDigitoVerificadorHome = (EjbDigitoVerificadorHome) PortableRemoteObject.narrow(refDigitoVerificador, EjbDigitoVerificadorHome.class);
			ejbDigitoVerificadorRemote = ejbDigitoVerificadorHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbDigitoVerificadorRemote;
	}

	//EjbFahoAportacionExtr
	public EjbFahoAportacionExtrRemote inicializaEjbFahoAportacionExtr() {
		EjbFahoAportacionExtrRemote ejbFahoAportacionExtrRemote = null;
		EjbFahoAportacionExtrHome ejbFahoAportacionExtrHome = null;
		try {
			Context context = getInitialContext();
			Object refFahoAportacionExtr = context.lookup("EjbFahoAportacionExtr");
			ejbFahoAportacionExtrHome = (EjbFahoAportacionExtrHome) PortableRemoteObject.narrow(refFahoAportacionExtr, EjbFahoAportacionExtrHome.class);
			ejbFahoAportacionExtrRemote = ejbFahoAportacionExtrHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbFahoAportacionExtrRemote;
	}

	//EjbBeneficiarios
	public EjbBeneficiariosRemote inicializaEjbBeneficiarios() {
		EjbBeneficiariosRemote ejbBeneficiariosRemote = null;
		EjbBeneficiariosHome ejbBeneficiariosHome = null;
		try {
			Context context = getInitialContext();
			Object refBeneficiarios = context.lookup("EjbBeneficiarios");
			ejbBeneficiariosHome = (EjbBeneficiariosHome) PortableRemoteObject.narrow(refBeneficiarios, EjbBeneficiariosHome.class);
			ejbBeneficiariosRemote = ejbBeneficiariosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbBeneficiariosRemote;
	}

	//EjbParametrosCuentas
	public EjbParametrosCuentasRemote inicializaEjbParametrosCuentas() {
		EjbParametrosCuentasRemote ejbParametrosCuentasRemote = null;
		EjbParametrosCuentasHome ejbParametrosCuentasHome = null;
		try {
			Context context = getInitialContext();
			Object refParametrosCuentas = context.lookup("EjbParametrosCuentas");
			ejbParametrosCuentasHome = (EjbParametrosCuentasHome) PortableRemoteObject.narrow(refParametrosCuentas, EjbParametrosCuentasHome.class);
			ejbParametrosCuentasRemote = ejbParametrosCuentasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbParametrosCuentasRemote;
	}

	//EjbSeguros
	public EjbSegurosRemote inicializaEjbSeguros() {
		EjbSegurosRemote ejbSegurosRemote = null;
		EjbSegurosHome ejbSegurosHome = null;
		try {
			Context context = getInitialContext();
			Object refSeguros = context.lookup("EjbSeguros");
			ejbSegurosHome = (EjbSegurosHome) PortableRemoteObject.narrow(refSeguros, EjbSegurosHome.class);
			ejbSegurosRemote = ejbSegurosHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbSegurosRemote;
	}

	//EjbConsultas
	public EjbConsultasRemote inicializaEjbConsultas() {
		EjbConsultasRemote ejbConsultasRemote = null;
		EjbConsultasHome ejbConsultasHome = null;
		try {
			Context context = getInitialContext();
			Object refConsultas = context.lookup("EjbConsultas");
			ejbConsultasHome = (EjbConsultasHome) PortableRemoteObject.narrow(refConsultas, EjbConsultasHome.class);
			ejbConsultasRemote = ejbConsultasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbConsultasRemote;
	}

	//EjbDocumentosParticipantes
	public EjbDocumentosParticipantesRemote inicializaEjbDocumentosParticipantes() {
		EjbDocumentosParticipantesRemote ejbDocumentosParticipantesRemote = null;
		EjbDocumentosParticipantesHome ejbDocumentosParticipantesHome = null;
		try {
			Context context = getInitialContext();
			Object refDocumentosParticipantes = context.lookup("EjbDocumentosParticipantes");
			ejbDocumentosParticipantesHome = (EjbDocumentosParticipantesHome) PortableRemoteObject.narrow(refDocumentosParticipantes, EjbDocumentosParticipantesHome.class);
			ejbDocumentosParticipantesRemote = ejbDocumentosParticipantesHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbDocumentosParticipantesRemote;
	}

	//EjbTipoParametrosCuentas
	public EjbTipoParametrosCuentasRemote inicializaEjbTipoParametrosCuentas() {
		EjbTipoParametrosCuentasRemote ejbTipoParametrosCuentasRemote = null;
		EjbTipoParametrosCuentasHome ejbTipoParametrosCuentasHome = null;
		try {
			Context context = getInitialContext();
			Object refTipoParametrosCuentas = context.lookup("EjbTipoParametrosCuentas");
			ejbTipoParametrosCuentasHome = (EjbTipoParametrosCuentasHome) PortableRemoteObject.narrow(refTipoParametrosCuentas, EjbTipoParametrosCuentasHome.class);
			ejbTipoParametrosCuentasRemote = ejbTipoParametrosCuentasHome.create();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ejbTipoParametrosCuentasRemote;
	}

	//----------------------------------------------------------------------------
	// Utility Methods
	//----------------------------------------------------------------------------

        

	//----------------------------------------------------------------------------
	// Utility Methods
	//----------------------------------------------------------------------------

	//Para las pruebas en la máquina de Juan.
        public Context getInitialContext() throws Exception {
		String url = "t3://127.0.0.1:7001";

		String user = "weblogic";
		String password = "monex2017";
		Properties properties;
		try {
			properties = new Properties();
			properties.put(Context.INITIAL_CONTEXT_FACTORY,
						   "weblogic.jndi.WLInitialContextFactory");
			properties.put(Context.PROVIDER_URL, url);
			if (user != null) {
				properties.put(Context.SECURITY_PRINCIPAL, user);
				properties.put(Context.SECURITY_CREDENTIALS,
							   password == null ? "" : password);
			}
			return new javax.naming.InitialContext(properties);
		} catch (Exception e) {
			System.out.println("Unable to connect to WebLogic server at " + url);
			System.out.println("Please make sure that the server is running.");
			throw e;
		}
	}
        
	//Para las pruebas locales
/*
        public Context getInitialContext() throws Exception {
		String url = "t3://127.0.0.1:7001";

		String user = null;
		String password = null;
		Properties properties;
		try {
			properties = new Properties();
			properties.put(Context.INITIAL_CONTEXT_FACTORY,
						   "weblogic.jndi.WLInitialContextFactory");
			properties.put(Context.PROVIDER_URL, url);
			if (user != null) {
				properties.put(Context.SECURITY_PRINCIPAL, user);
				properties.put(Context.SECURITY_CREDENTIALS,
							   password == null ? "" : password);
			}
			return new javax.naming.InitialContext(properties);
		} catch (Exception e) {
			System.out.println("Unable to connect to WebLogic server at " + url);
			System.out.println("Please make sure that the server is running.");
			throw e;
		}
	}
*/
        
	///Para las pruebas en Monex
/*
	public static Context getInitialContext() throws Exception {
		InfoSeguridad info = new InfoSeguridad();

		String url = info.getUrlProxy();
		String user = info.getUsernameProxy();
		String password = info.getPasswordProxy();
		Properties properties;
		try {
			properties = new Properties();
			properties.put(Context.INITIAL_CONTEXT_FACTORY,
			"weblogic.jndi.WLInitialContextFactory");
			properties.put(Context.PROVIDER_URL, url);
			if (user != null) {
				properties.put(Context.SECURITY_PRINCIPAL, user);
				properties.put(Context.SECURITY_CREDENTIALS,
							   password == null ? "" : password);
			}
			return new javax.naming.InitialContext(properties);
		} catch (Exception e) {
			System.out.println("Unable to connect to WebLogic server at " + url);
			System.out.println("Please make sure that the server is running.");
			throw e;
		}
	}
*/
	private static void log(String message) {

		if (message == null) {
			System.out.println("-- null");
		}
		if (message.length() > MAX_OUTPUT_LINE_LENGTH) {
			System.out.println("-- " + message.substring(0, MAX_OUTPUT_LINE_LENGTH) + " ...");
		} else {
			System.out.println("-- " + message);
		}
	}
}
