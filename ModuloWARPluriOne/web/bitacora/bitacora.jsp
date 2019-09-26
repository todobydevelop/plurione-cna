<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.ejb.*,java.io.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%


        String strAnioVigencia = request.getParameter("anioVigencia");
        int anioVigencia = 0;
        EjbGruposRemote ejbGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

        if(strAnioVigencia == null)
        {
            anioVigencia = HerramientasFecha.obtenAnio(new Date().getTime());
        }
        else
        {
            anioVigencia = Integer.parseInt(strAnioVigencia);
        }

        Vector gruposTmp = null;

        if (anioVigencia >= 0)
        {
            gruposTmp = ejbGrupos.traerTodosLosGruposParaUsuario(objUsuario, plan, anioVigencia);
        }
        else
        {
            gruposTmp = ejbGrupos.traerTodosLosGruposParaUsuario(objUsuario, plan);
        }

        int[] extremos = ejbGrupos.traerExtremosAniosVigentes(objUsuario, plan);


	Vector grupos = new Vector();
	session.setAttribute("tipoUsuario",""+objUsuario.getTipo());

	if (objUsuario.getTipo() == CALLCENTER||objUsuario.getTipo() == CONTRALORIA)
	{
		for (int i = 0; i < gruposTmp.size(); i++)
		{
			ObjGrupo objGrupoActual = (ObjGrupo)gruposTmp.elementAt(i);
			boolean existe = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenExistenciaMovimientoGrupoPorTipo(objGrupoActual.getIdGrupo(),plan, 1026);
			if (existe)
			{
				grupos.addElement(objGrupoActual);
			}
		}
	}else{
		grupos = gruposTmp;
	}

	int pagina = 0;
	int tamanioDePagina = 101;
	String botonAnterior = "";
	String botonSiguiente = "";
	String paginador = "";
	String mostrarPor = "porGrupo";
	int idGrupoAMostrar = 0;

	Vector bitacora = new Vector(); //Bitacoras existentes por grupos o todas

	long fechaInicial = 0;
	long fechaFinal = 0;
	long fechaUltimaOperacionActual = 0;
        
        if(grupos.size() != 0)
	{
		if(request.getParameter("grupo") != null)
		{
			idGrupoAMostrar = Integer.parseInt(request.getParameter("grupo"));
		}
	}

	if(request.getParameter("fechaInicial") != null & request.getParameter("fechaFinal")!= null){
		fechaInicial = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaInicial"));
		fechaFinal = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaFinal"));
	}else{
		fechaInicial = new sis.ejb.AccesoEJB().inicializaEjbBitacora().fechaDeUltimoMovimientoBitacora(idGrupoAMostrar);
		fechaFinal = fechaInicial;
	}
	//pagina = Integer.parseInt(request.getParameter("pagina"));


	if(request.getParameter("pagina") != null) pagina = Integer.parseInt(request.getParameter("pagina"));
	




	//new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);

	try{
		
			if(grupos.size() != 0)
			{
				if(request.getParameter("grupo") != null)
				{
					if(idGrupoAMostrar != 0)
					bitacora = new sis.ejb.AccesoEJB().inicializaEjbBitacora().traerBitacora(pagina,tamanioDePagina,idGrupoAMostrar,HerramientasFecha.obtenInicioDia(fechaInicial),HerramientasFecha.obtenFinDia(fechaFinal));
				}
			}
		
	}catch(Exception e){
			System.out.println("Excepcion en inicializaEjbBitacora().traerBitacora("+pagina+","+tamanioDePagina+")");
			e.printStackTrace();
	}
%>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script src="../popcalendar.js"></script>


<BR><BR>
<CENTER>
<form name="bitacora" action="bitacora.jsp?pagina=<%=pagina%>">
<table align="center">
     <tr >
       <TD colspan="3" align="center" CLASS="campo"><a href="definicionPermisosReporte.jsp">Definici&oacute;n de movimientos que se publicar&aacute;n en la estad&iacute;stica</a></TD>

     </tr>
     <tr >
       <TD colspan="3">&nbsp;</TD>
     </tr>
     <tr >
       <td CLASS="instruccion">AÑO:</td>
       <td>
           <select name="anioVigencia" id="anioVigencia" onchange="javascript:document.forms[0].submit()">
                      <%
                         for(int i = extremos[0]; i <= extremos[1]; i++)
                         {
                      %>
                  <option value="<%= i %>" <% if(i == anioVigencia)out.print("selected=\"selected\""); %> ><%= i %></option>
                      <%
                         }
                      %>
           </select>
        </td>
     </tr>
</table>

<table border=0 align=center >
	<tr>
		<TD CLASS="campo">EMPRESA:</TD>
		<TD>
			<select name="grupo">
				<option value="0" selected="selected">-- Seleccione un grupo --</option>
				<%for(int i=0; i < grupos.size(); i++)
				{
					ObjGrupo objGrupoTmp = (ObjGrupo)grupos.elementAt(i);%>
					<option value="<%=objGrupoTmp.getIdGrupo()%>" <%if(idGrupoAMostrar==objGrupoTmp.getIdGrupo()){%>selected<%}%>><%=objGrupoTmp.getNombre()%></option>
				<%} %>

			</select>
		</TD>
		<TD><input type="submit" value="Mostrar"></TD>
	</tr>

</table>
<%if(bitacora.size() != 0) {%>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR>
		<TD CLASS="Subseccion">&nbsp;&nbsp;<B>BIT&Aacute;CORA</B></TD>
</tr>
<tr>
	<TD BGCOLOR="#FFFFFF">
		<BR>
			<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<tr align="center">
					<td  class="lista" align="center" colspan="2">Inicio:
					<input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaInicial))%>" name="fechaInicial" readonly="readonly" />
					<script> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, bitacora.fechaInicial,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</script>
					</td>
					<td class="lista" align="center" colspan="2">Fin:
					<input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaFinal))%>" name="fechaFinal" readonly="readonly" />
					<script> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, bitacora.fechaFinal,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</script>
					</td>
					<td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" /></td>
				</tr>
					<TR>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Bitacora</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Superusuario</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Hora </TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Accion</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descripcion</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Archivo</TD>
					</TR>
					<%
					for(int i = 0; i < bitacora.size(); i++)
					{
						ObjBitacora objBitacora = (ObjBitacora)bitacora.elementAt(i);
						String informacion = "";

						// Datos para registrar el tipo de movimiento realizado
						if(objBitacora.getTipoMovimiento() == 1){informacion = "Acceso al sistema";}
						else if(objBitacora.getTipoMovimiento() == 2){informacion = "Empresas. Agregar una Empresa";}
						else if(objBitacora.getTipoMovimiento() == 3){informacion = "Empresas. Modificar una Empresa";}
						else if(objBitacora.getTipoMovimiento() == 4){informacion = "Empresas. Eliminar una Empresa";}
						else if(objBitacora.getTipoMovimiento() == 5){informacion = "Operacion. Aportacion realizada";}
						else if(objBitacora.getTipoMovimiento() == 6){informacion = "Operacion. Dispersión de Intereses Diaria";}
						else if(objBitacora.getTipoMovimiento() == 7){informacion = "Operacion. Dispersión de Intereses de Aportación por Archivo";}
						else if(objBitacora.getTipoMovimiento() == 8){informacion = "Operacion. Dispersión de Intereses de Préstamo por Archivo";}
						else if(objBitacora.getTipoMovimiento() == 9){informacion = "Operacion. Solicitar Préstamo";}
						else if(objBitacora.getTipoMovimiento() == 10){informacion = "Operacion. Solicitar Préstamo Por Archivo";}
						else if(objBitacora.getTipoMovimiento() == 11){informacion = "Operacion. Verificación de solicitud de prestamo";}
						else if(objBitacora.getTipoMovimiento() == 12){informacion = "Reportes. Estado de cuenta";}
						else if(objBitacora.getTipoMovimiento() == 13){informacion = "Reportes. Estado de cuenta General";}
						else if(objBitacora.getTipoMovimiento() == 14){informacion = "Reportes. Reportes Individuales";}
						else if(objBitacora.getTipoMovimiento() == 15){informacion = "Indices y valores. Modificar parámetros";}
						else if(objBitacora.getTipoMovimiento() == 16){informacion = "Fondos. Agregar Fondo";}
						else if(objBitacora.getTipoMovimiento() == 17){informacion = "Fondos. Modificar Fondo";}
						else if(objBitacora.getTipoMovimiento() == 18){informacion = "Fondos. Eliminar Fondo";}
						else if(objBitacora.getTipoMovimiento() == 19){informacion = "Fondos. Asignacion de Movimientos a Fondo";}
						else if(objBitacora.getTipoMovimiento() == 20){informacion = "Usuarios. Creacion de un Superusuario";}
						else if(objBitacora.getTipoMovimiento() == 21){informacion = "Usuarios. Modificacion de un Superusuario";}
						else if(objBitacora.getTipoMovimiento() == 22){informacion = "Usuarios. Eliminacion de un Superusuario";}
						else if(objBitacora.getTipoMovimiento() == 23){informacion = "Usuarios. Creacion de un Ejecutivo de Cuenta";}
						else if(objBitacora.getTipoMovimiento() == 24){informacion = "Usuarios. Modificacion de un Ejecutivo de Cuenta";}
						else if(objBitacora.getTipoMovimiento() == 25){informacion = "Usuarios. Eliminacion de un Ejecutivo de Cuenta";}
						else if(objBitacora.getTipoMovimiento() == 26){informacion = "Usuarios. Asignacion de permisos a un Ejecutivo de Cuenta";}
						else if(objBitacora.getTipoMovimiento() == 27){informacion = "Usuarios. Creacion de un Cliente tipo A";}
						else if(objBitacora.getTipoMovimiento() == 28){informacion = "Usuarios. Modificacion de un Cliente tipo A";}
						else if(objBitacora.getTipoMovimiento() == 29){informacion = "Usuarios. Eliminacion de un Cliente tipo A";}
						else if(objBitacora.getTipoMovimiento() == 30){informacion = "Usuarios. Asignacion de permisos a un Cliente tipo A";}
						else if(objBitacora.getTipoMovimiento() == 31){informacion = "Usuarios. Creacion de un Cliente tipo B";}
						else if(objBitacora.getTipoMovimiento() == 32){informacion = "Usuarios. Modificacion de un Cliente tipo B";}
						else if(objBitacora.getTipoMovimiento() == 33){informacion = "Usuarios. Eliminacion de un Cliente tipo B";}
						else if(objBitacora.getTipoMovimiento() == 34){informacion = "Usuarios. Asignacion de permisos a un Cliente tipo B";}
						else if(objBitacora.getTipoMovimiento() == 35){informacion = "Modificacion de datos personales (Usuarios)";}
						else if(objBitacora.getTipoMovimiento() == 36){informacion = "Operacion. Liquidación de Participantes";}
						else if(objBitacora.getTipoMovimiento() == 37){informacion = "Operacion. Liberar Movimientos en Tránsito";}
						else if(objBitacora.getTipoMovimiento() == 38){informacion = "Reglas. Modificación de Reglas del Plan";}
						else if(objBitacora.getTipoMovimiento() == 39){informacion = "Reglas. Modificación de Reglas de los Intereses";}
						else if(objBitacora.getTipoMovimiento() == 40){informacion = "Corporativo. Agregar";}
						else if(objBitacora.getTipoMovimiento() == 41){informacion = "Corporativo. Modificar";}
						else if(objBitacora.getTipoMovimiento() == 42){informacion = "Corporativo. Modificar Miembros";}
						else if(objBitacora.getTipoMovimiento() == 43){informacion = "Corporativo. Eliminar";}
						else if(objBitacora.getTipoMovimiento() == 44){informacion = "Reglas. Modificación de Reglas del Fondo";}
						else if(objBitacora.getTipoMovimiento() == 45){informacion = "Reglas. Definicion de Valores";}
						else if(objBitacora.getTipoMovimiento() == 46){informacion = "Reglas. Definición de Prestamos";}
						else if(objBitacora.getTipoMovimiento() == 47){informacion = "Consulta. Reporte Resumen de Empresas FA";}
						else if(objBitacora.getTipoMovimiento() == 48){informacion = "Consulta. Reporte Resumen de Empresas PP";}
						else if(objBitacora.getTipoMovimiento() == 49){informacion = "Consulta. Reporte Resumen de Control de Empresas  FA";}
						else if(objBitacora.getTipoMovimiento() == 50){informacion = "Consulta. Reporte Resumen de Control de  Empresas  PP";}
						else if(objBitacora.getTipoMovimiento() == 51){informacion = "Consulta. Reporte Resumen Comercial de Empresas FA";}
						else if(objBitacora.getTipoMovimiento() == 52){informacion = "Consulta. Reporte Resumen Comercial de Empresas PP";}
						else if(objBitacora.getTipoMovimiento() == 53){informacion = "Reglas. Definicion de Otros Parametros";}
						else if(objBitacora.getTipoMovimiento() == 54){informacion = "Consulta. Resumen Estado de Cuenta Participante PP";}
						else if(objBitacora.getTipoMovimiento() == 55){informacion = "Consulta. Estado de Cuenta Participante PP";}
						else if(objBitacora.getTipoMovimiento() == 56){informacion = "Consulta. Detalle de Movimientos Participante PP";}
						else if(objBitacora.getTipoMovimiento() == 57){informacion = "Consulta. Resumen Estado de Cuenta Participante FA";}
						else if(objBitacora.getTipoMovimiento() == 58){informacion = "Consulta. Estado de Cuenta Participante FA";}
						else if(objBitacora.getTipoMovimiento() == 59){informacion = "Consulta. Detalle de Movimientos Participante FA";}
						else if(objBitacora.getTipoMovimiento() == 60){informacion = "Consulta. Estado de Cuenta Empresa Resumen Pensiones";}
						else if(objBitacora.getTipoMovimiento() == 61){informacion = "Consulta. Estado de Cuenta Empresa Pensiones";}
						else if(objBitacora.getTipoMovimiento() == 62){informacion = "Consulta. Detalle de Movimientos Empresa Pensiones";}
						else if(objBitacora.getTipoMovimiento() == 63){informacion = "Consulta. Resumen Estado de Cuenta Participante Pensiones";}
						else if(objBitacora.getTipoMovimiento() == 64){informacion = "Consulta. Estado de Cuenta Participante Pensiones";}
						else if(objBitacora.getTipoMovimiento() == 65){informacion = "Consulta. Estado de Cuenta Empresa Resumen FA";}
						else if(objBitacora.getTipoMovimiento() == 66){informacion = "Consulta. Estado de Cuenta Empresa FA";}
						else if(objBitacora.getTipoMovimiento() == 67){informacion = "Consulta. Detalle de Movimientos Empresa Fondo de Ahorro";}
						else if(objBitacora.getTipoMovimiento() == 68){informacion = "Consulta. Pagina Resumen de Estado de Cuenta Participante FA";}
						else if(objBitacora.getTipoMovimiento() == 69){informacion = "Consulta. Pagina Estado de Cuenta Participante FA";}
						else if(objBitacora.getTipoMovimiento() == 70){informacion = "Consulta. Pagina Reporte de Finiquito Participante FA";}
						else if(objBitacora.getTipoMovimiento() == 71){informacion = "Operacion. Solicitar Retiro";}
						else if(objBitacora.getTipoMovimiento() == 72){informacion = "Operacion. Solicitar Retiro de la Empresa";}
						else if(objBitacora.getTipoMovimiento() == 73){informacion = "Operacion. Solicitar Retiro del Participante";}
						else if(objBitacora.getTipoMovimiento() == 74){informacion = "Operacion. Actualización de Indices";}
						else if(objBitacora.getTipoMovimiento() == 75){informacion = "Operacion. Deshacer Movimientos";}
						else if(objBitacora.getTipoMovimiento() == 76){informacion = "Operacion. Liquidación de Participantes por Archivo";}
						else if(objBitacora.getTipoMovimiento() == 77){informacion = "Operacion. Prepago";}
						else if(objBitacora.getTipoMovimiento() == 78){informacion = "Operacion. Prepago por Archivo";}
						else if(objBitacora.getTipoMovimiento() == 79){informacion = "Reglas. Modificación de Reglas de las Liquidaciones";}
						else if(objBitacora.getTipoMovimiento() == 80){informacion = "Reglas. Modificación de Reglas de los Retiros";}
						else if(objBitacora.getTipoMovimiento() == 81){informacion = "Consulta. Detalle de Movimientos Cliente PP";}
						else if(objBitacora.getTipoMovimiento() == 82){informacion = "Consulta. Detalle de Movimientos Cliente FA";}
						else if(objBitacora.getTipoMovimiento() == 83){informacion = "Consulta. Estado de Cuenta Cliente FA";}
						else if(objBitacora.getTipoMovimiento() == 84){informacion = "Consulta. Estado de Cuenta Cliente Pensiones";}
						else if(objBitacora.getTipoMovimiento() == 85){informacion = "Modificacion de datos personales (Participantes)";}
						else if(objBitacora.getTipoMovimiento() == 86){informacion = "Consulta. Consulta de Carta de Bienvenida";}
                                                else if(objBitacora.getTipoMovimiento() == 87){informacion = "Registro de Layout Dispersion";}
                                                else if(objBitacora.getTipoMovimiento() == 88){informacion = "Registro de Dispersion por Traspaso";}
						else if(objBitacora.getTipoMovimiento() == 100){informacion = "Transferencia de Movimientos";}
                                                else if(objBitacora.getTipoMovimiento() == 101){informacion = "Registro Solicitud Calculadora Universal";}
                                                else if(objBitacora.getTipoMovimiento() == 102){informacion = "Registro de Aprobación de Dispersión";}
                                                else if(objBitacora.getTipoMovimiento() == 103){informacion = "Reporte Semaforo Fondos de Ahorro";}
                                                else if(objBitacora.getTipoMovimiento() == 104){informacion = "Reporte Semaforo Cajas de Ahorro";}
                                                else if(objBitacora.getTipoMovimiento() == 105){informacion = "Formatos Consulta Clientes-Participantes";}
                                                else if(objBitacora.getTipoMovimiento() == 106){informacion = "Error de Sistema";}

        %>

						<TR>
							<TD BGCOLOR="#C9E0ED" class="lista"><%=objBitacora.getIdBitacora()%></TD>
							<TD BGCOLOR="#C9E0ED" class="lista"><%=objBitacora.getNombre()%></TD>
							<TD BGCOLOR="#C9E0ED" class="lista"><%=HerramientasFecha.convierteLongACadenaMedia(objBitacora.getHora())%></TD>
							<TD BGCOLOR="#C9E0ED" class="lista"><%=informacion%></TD>
							<TD BGCOLOR="#C9E0ED" class="lista" align="center">
							<%
							try
							{
								if(new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion().existeDescripcion(objBitacora.getIdBitacora()))
								{%>
								<A CLASS="lista" HREF="verDescripcion.jsp?idBitacora=<%=objBitacora.getIdBitacora()%>" onclick="javascript:window.open('verDescripcion.jsp?idBitacora=<%=objBitacora.getIdBitacora()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=yes, width=700, height=250 , left=10,top=10'); return false;">ver</A>
								<%}
							}catch(Exception e){System.out.println("Desde bitacora.jsp error al llamar a: existeDescripcion("+objBitacora.getIdBitacora()+")"); }
								%>
							</TD>

							<TD BGCOLOR="#C9E0ED" class="lista" align="center">
							<%try
							{
								if(new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombreArchivo(objBitacora.getIdBitacora()).length()>0)
								{%>
								<A CLASS="lista" HREF="verArchivo.jsp?idBitacora=<%=objBitacora.getIdBitacora()%>" onclick="javascript:window.open('verArchivo.jsp?idBitacora=<%=objBitacora.getIdBitacora()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=yes, width=700, height=700 , left=10,top=10'); return false;">ver</A>
								<%}
							}catch(Exception e){System.out.println("Desde bitacora.jsp error al llamar a: traerNombreArchivo(objBitacora.getIdBitacora()).length()>0)"); }
								%>
							</TD>
						</TR>
						<%}%>
						<TR>
						<%
						boolean siEncontroPagina = false;
						try
						{
							if(mostrarPor.equals("porGrupo")&&(idGrupoAMostrar != 0))
							{
								siEncontroPagina = new sis.ejb.AccesoEJB().inicializaEjbBitacora().siEncontroPagina(pagina-1, tamanioDePagina, idGrupoAMostrar,fechaInicial,fechaFinal);
							}
							else
							{
								siEncontroPagina = new sis.ejb.AccesoEJB().inicializaEjbBitacora().siEncontroPagina(pagina-1, tamanioDePagina,fechaInicial,fechaFinal);
							}
							if( (siEncontroPagina) && pagina > 0)
							{
								botonAnterior = "<A href='bitacora.jsp?pagina="+(pagina - 1)+"&mostrarPor="+mostrarPor+"&grupo="+idGrupoAMostrar+"&fechaInicial="+HerramientasFecha.fechaDiaMesAnio(new Date(fechaInicial))+"&fechaFinal="+HerramientasFecha.fechaDiaMesAnio(new Date(fechaFinal))+"'> <img  border='0' src='../imagenes/atras.gif' /> </A>";
							}
							if(mostrarPor.equals("porGrupo")&&(idGrupoAMostrar != 0))
							{
								siEncontroPagina = new sis.ejb.AccesoEJB().inicializaEjbBitacora().siEncontroPagina(pagina+1, tamanioDePagina, idGrupoAMostrar,fechaInicial,fechaFinal);
							}
							else
							{
								siEncontroPagina = new sis.ejb.AccesoEJB().inicializaEjbBitacora().siEncontroPagina(pagina+1, tamanioDePagina,fechaInicial,fechaFinal);
							}
							if( siEncontroPagina )
							{
								botonSiguiente = "<A href='bitacora.jsp?pagina="+(pagina + 1)+"&mostrarPor="+mostrarPor+"&grupo="+idGrupoAMostrar+"&fechaInicial="+HerramientasFecha.fechaDiaMesAnio(new Date(fechaInicial))+"&fechaFinal="+HerramientasFecha.fechaDiaMesAnio(new Date(fechaFinal))+"'><img  border='0' src='../imagenes/siguiente.gif' /> </A>";
							}
						}catch(Exception e){System.out.println("Desde bitacora.jsp error al llamar a: siEncontroPagina("+pagina+1+","+ tamanioDePagina+")"); }
						try
						{
							int numeroDePaginas = 0;
							if(mostrarPor.equals("porGrupo")&&(idGrupoAMostrar != 0))
							{
								numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbBitacora().traerNumeroDePaginas(tamanioDePagina,idGrupoAMostrar,HerramientasFecha.obtenInicioDia(fechaInicial),HerramientasFecha.obtenFinDia(fechaFinal));
							}
							else
							{
								numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbBitacora().traerNumeroDePaginas(tamanioDePagina,HerramientasFecha.obtenInicioDia(fechaInicial),HerramientasFecha.obtenFinDia(fechaFinal));
							}
							for(int j=0; j < numeroDePaginas; j++){
//								if(j==10)break;
								if(pagina == j){
									paginador = paginador.concat(" <font color='#90A38A' size='2'><b>"+(j+1) + "</b></font>");
								}else{
									paginador = paginador.concat(" <A href='bitacora.jsp?pagina=" + j + "&mostrarPor="+mostrarPor+"&grupo="+idGrupoAMostrar+"&fechaInicial="+HerramientasFecha.fechaDiaMesAnio(new Date(fechaInicial))+"&fechaFinal="+HerramientasFecha.fechaDiaMesAnio(new Date(fechaFinal))+"'>" + (j+1) + "</A>");
								}
							}
						}catch(Exception e){System.out.println("Desde bitacora.jsp error al llamar a: traerNumeroDePaginas("+tamanioDePagina+")"); }
						%>
						<TD colspan="6" align="center" BGCOLOR="#C9E0ED" class="lista">
							<%=botonAnterior%>
							<%=paginador%>
							<%=botonSiguiente%>
						</TD>
						</TR>
				</TABLE>
			</CENTER>
			<BR>
</TD>
	</TR>

</TABLE>
<% }%>
</form>
<a href="#" onclick="javascript:history.back()"><img src="../imagenes/botonRegresar.gif" border="0" /></a>
</CENTER>


<%@ include file="../operacion/base.jsp" %>

