<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
        ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
        int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
        Hashtable listaNombres = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerNombresUsuarios(3);

        String plan ="";
        if((String)session.getAttribute("plan") != null){
            plan=(String)session.getAttribute("plan");
        }else{
            plan=(String)request.getParameter("plan");
        }

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);


        long fechaSeleccionada = HerramientasFecha.obtenPrimerDiaMes(new Date()).getTime();
        long fechaSeleccionada2 = new Date().getTime();

        if(request.getParameter("fechaSeleccionada")!=null){
            fechaSeleccionada = sis.neg.HerramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaSeleccionada"));
        }
        if(request.getParameter("fechaSeleccionada2")!=null){
            fechaSeleccionada2 = sis.neg.HerramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaSeleccionada2"));
        }

        Vector informacion = null;
        //Vector informacionConId = null;
        informacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerPrestamosNivelAut(idGrupo, fechaSeleccionada, fechaSeleccionada2);
       // informacionConId = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(idGrupo, 2, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2);

                //if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
        //    informacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamosSeg(idGrupo, 2, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2,(String)session.getAttribute("PatronClasificacion"));
        //}else{
        //    informacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(idGrupo, 2, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2);
        //} 
NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Autorizaciones</title>
<head>
    <script src="../popcalendar.js"></script>
</head>
<table width="100%" height="1">
<tr>
    <td>
        <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
    </td>
</tr>
<TR>
    <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
</TR>
</table>
<CENTER>
<form name="reporteDePrestamos" action="autorizarPrestamos.jsp" method="POST">
<TABLE width="100%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE DE AUTORIZACIONES DE PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                            <input type="hidden" name="plan" value="<%=plan%>"/>
                            <input type="hidden" name="idGrupo" value="<%=idGrupo%>"/>
                        <TR>
                            <td  class="lista" align="center" colspan="2">Inicio:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDePrestamos.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>                          </td>
                          <td class="lista" align="center">Fin:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDePrestamos.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>                          </td>
                          <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" />                          </td>
                        </TR>
                        </TABLE>
                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">#</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Clave</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Id Préstamo</TD>
                                <%//if(((String)parametros.get("40")).equals("11")){%>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Tipo</TD>
                                <%//}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Fecha solicitud</TD>
                                <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Autorizacion N1</td>
                                <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Autorizacion N2</td>
                                <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Autorizacion N3</td>
                        </TR>
                        <tr>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Nombre</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Estatus</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Nombre</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Estatus</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Nombre</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Estatus</TD>
                        </tr>
                    <%	for(int i=0;i<informacion.size();i++){
                    ObjPrestamoNivelAut prestamo = (ObjPrestamoNivelAut)informacion.elementAt(i); 
                    String nombre_useN1 = (String) listaNombres.get(String.valueOf(prestamo.getIdUsuarioN1()));   
                    String nombre_useN2 = (String) listaNombres.get(String.valueOf(prestamo.getIdUsuarioN2()));
                    String nombre_useN3 = (String) listaNombres.get(String.valueOf(prestamo.getIdUsuarioN3()));  
                    String motivo_N1 = prestamo.getMotivo_N1();
                    String motivo_N2 = prestamo.getMotivo_N2(); String motivo_N3 = prestamo.getMotivo_N3(); 
                    if(motivo_N3==null) motivo_N3="-";
                    if(motivo_N2==null) motivo_N2="-"; 
                    if(motivo_N1==null) motivo_N1="-";
                  //  ObjInformacionPrestamo obtenerInfPrestamoParticipantePorId;
                   
           %>
			<tr>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i+1 %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=prestamo.getClaveParticipante()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=prestamo.getIdprestamo()%></TD>
                                <%//if(((String)parametros.get("40")).equals("11")){%>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=negPrestamos.obtenValorIdDescripcion(Integer.parseInt(prestamo.getIdTipoPrestamo()))%></TD>
                                <%//}%>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(prestamo.getFechaSolicitud()))%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(nombre_useN1!=null && !nombre_useN1.equals("null"))?nombre_useN1:"-"%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(prestamo.getMotivo_N1()!=null && !prestamo.getMotivo_N1().equals("null"))?prestamo.getMotivo_N1():"-"%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(nombre_useN2!=null && !nombre_useN2.equals("null"))?nombre_useN2:"-"%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(motivo_N2!=null && !motivo_N2.equals("null"))?motivo_N2:"-"%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(nombre_useN3!=null && !nombre_useN3.equals("null"))?nombre_useN3:"-"%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(motivo_N3!=null && !motivo_N3.equals("null"))?motivo_N3:"-"%></TD>
                        </tr>
		<% } %>
                        
			</TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
                