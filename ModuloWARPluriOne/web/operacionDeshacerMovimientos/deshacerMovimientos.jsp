<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<SCRIPT LANGUAGE='JavaScript' type="">
  <!--
  var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
  // Handle all the the FSCommand messages in a Flash movie
  function menuReportesFA_DoFSCommand(command, args) {
      var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
      if (command == "ventanaHerramienta") {
          window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
      }
      if (command == "cerrar") {
        window.close();
      }
  }
  function menuReportesPP_DoFSCommand(command, args) {
	  var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
      if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
      }
      if (command == "cerrar") {
		window.close();
      }
  }

  // Hook for Internet Explorer
  if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
      document.write('<SCRIPT LANGUAGE=VBScript\> \n');
      document.write('on error resume next \n');
      document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
      document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
      document.write('end sub\n');
      document.write('</SCRIPT\> \n');

      document.write('<SCRIPT LANGUAGE=VBScript\> \n');
      document.write('on error resume next \n');
      document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
      document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
      document.write('end sub\n');
      document.write('</SCRIPT\> \n');
  }
  //-->
</SCRIPT>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
  String movimientos = plan;
  if(plan.equals("3")||plan.equals("4"))movimientos="1";
  Hashtable tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(movimientos);
  long [] meses = new sis.ejb.AccesoEJB().inicializaEjbDeshacerMovimientos().obtenMesesDeMovimientos(objGrupo.getIdGrupo(), plan);
  long mes = meses[meses.length-1];

  if(request.getParameter("mes")!=null){
	 mes = Long.parseLong(request.getParameter("mes"));
  }

  Vector movimientosDelMes = new sis.ejb.AccesoEJB().inicializaEjbDeshacerMovimientos().obtenMovimientosDiariosPorMes(mes,objGrupo.getIdGrupo(), plan,"1");
  Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
  Hashtable parametrosEtiquetas = null;
  if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
    parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
  }

  %>
<BR><BR>
<FORM name="deshacerMovimientos" action="deshacerMovimientosConfirmado.jsp" method="POST">
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESHACER MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<BR>
		<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD BGCOLOR="#C9E0ED" colspan="2" class="campo" align="center">
                    <table width="100%" border="0" cellpadding="0" cellspacing="0">
                        <tr>
                            <td class="campo" valign="top">Meses:</td>
                            <td>
                                <table width="100%" border="0" cellpadding="0" cellspacing="0">
                                <%
                                int anioTemp = 0;
                                for(int i=0; i<meses.length;i++){
                                    int anio = HerramientasFecha.obtenAnio(meses[i]);
                                    if (anio != anioTemp){
                                        anioTemp = anio;
                                %>
                                        <tr>
                                            <td valign="top"><A CLASS="listaReporte" style="font-weight: 700"><%=anio%><%=" "%></A></td>
                                            <td>
                                    <%}%>
                                    <A CLASS="listaReporte" HREF="deshacerMovimientos.jsp?mes=<%=meses[i]%>">
                                    <%= HerramientasFecha.obtenPeriodo(meses[i])%><%=" "%>
                                    </A>
                                    <%
                                    if (HerramientasFecha.obtenPeriodo(meses[i]).equals("Diciembre")){
                                    %>
                                        <%="<br>"%>
                                            </td>
                                        </tr>
                                    <%}%>
                                <%}%>
                                </table>
                            </td>
                        </tr>
                    </table>
                    </TD>
                </TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" colspan="2" class="campo" align="center"><B>Mes: <%=HerramientasFecha.obtenPeriodo(mes)%></B></TD>
				</TR>
				<TR>
				<%
                try{
				String tipoArchivoAportacion = (String)parametros.get("59");
				for(int i=0; i < movimientosDelMes.size();i++){
                  String movimiento = "";
					ObjMovimientosPorFecha objMovimientosPorFecha = (ObjMovimientosPorFecha)movimientosDelMes.elementAt(i);


                    if(objMovimientosPorFecha.tipo == 1101 || objMovimientosPorFecha.tipo == 1102 || objMovimientosPorFecha.tipo == 1103 || objMovimientosPorFecha.tipo == 1104 || objMovimientosPorFecha.tipo == 1105 || objMovimientosPorFecha.tipo == 1106 || objMovimientosPorFecha.tipo == 1107 ){
                    if(objMovimientosPorFecha.tipo == 1101){
                      movimiento = (String)parametros.get("156");
                    }else if(objMovimientosPorFecha.tipo == 1102){
                      movimiento = "Intereses por repartir al Final de Fondo";
                    }else if(objMovimientosPorFecha.tipo == 1103){
                      movimiento = "Comisiones por Dispersión";
                    }else if(objMovimientosPorFecha.tipo == 1104){
                      movimiento = "Fondo de Contingencia";
                    }else if(objMovimientosPorFecha.tipo == 1105){
                      movimiento = "Premio al Ahorro";
                    }else if(objMovimientosPorFecha.tipo == 1106){
                      movimiento = "Intereses " + (String)parametros.get("156");
                    }else if(objMovimientosPorFecha.tipo == 1107){
                      movimiento = "Intereses Fondo de Contingencia";
                    }

                    }else{
					ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+ objMovimientosPorFecha.tipo));
					movimiento = otm.getTipoMovimiento();
                    }

					if((plan.equals("3") && tipoArchivoAportacion.equals("3"))|plan.equals("4")){
						movimiento=movimiento.replaceAll(" de la Empresa"," "+(String)parametrosEtiquetas.get("1001"));
						movimiento=movimiento.replaceAll(" del Empleado"," "+(String)parametrosEtiquetas.get("1002"));
						movimiento=movimiento.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                        movimiento=movimiento.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
					}
					if(tipoArchivoAportacion.equals("4")){
						movimiento=movimiento.replaceAll(" de la Empresa"," Quincenal");
						movimiento=movimiento.replaceAll(" del Empleado"," Sindicato");
						movimiento=movimiento.replaceAll("Voluntaria","Gobierno");
						movimiento=movimiento.replaceAll("Intereses Recibidos por Préstamos","CAPITALIZABLES GOBIERNO FEDERAL: Inicial");
						movimiento=movimiento.replaceAll("Interes Recibido por Diferencia en Liquidacion","CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso");
						movimiento=movimiento.replaceAll("Total recibido","CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)");
						movimiento=movimiento.replaceAll("Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Reembolso de Dividendos");
						movimiento=movimiento.replaceAll("Intereses Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Total");
					}
					%>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="deshacerMovimientosConfirmado.jsp?fechaABorrar=<%=objMovimientosPorFecha.fecha%>"><%=HerramientasFecha.convierteLongACadenaMedia(objMovimientosPorFecha.fecha)%></A></TD>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="deshacerMovimientosConfirmado.jsp?fechaABorrar=<%=objMovimientosPorFecha.fecha%>"><%=movimiento%></A></TD>
				</TR>
				<%}
                }catch(Exception e){
                    e.printStackTrace();
                    }
                %>
            </TABLE>
         </CENTER>
	<BR>
    </TR>
	<BR>
</TABLE>
</CENTER>
</FORM>
<%@ include file="../operacion/base.jsp" %>
