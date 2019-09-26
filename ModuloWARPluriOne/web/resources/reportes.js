// JavaScript Document

/*js para generar reportes en web ,excel y word de filtros */
function generaReporteFiniquitoTodosFiltro(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,fechaSeleccionada,filtrar,type){
	if(type=="web"){
	javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada+"&filtrar="+filtrar,"reporte","_blank,toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
	}if(type=="xls"){
		parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada+"&filtrar="+filtrar;
	}if(type=="doc"){
		parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada+"&filtrar="+filtrar;
	}
}
function generaReporteResumenTodosFiltro(pagina,grupoNombre,idUsuario,plan,idGrupo,tamanioPagina,fechaSeleccionada,filtrar,type){
	if(type=="web"){
		javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada+"&filtrar="+filtrar,"reporte","_blank,toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
	}if(type=="xls"){
		parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada+"&filtrar="+filtrar;
	}if(type=="doc"){
		parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada+"&filtrar="+filtrar;
	}
}
