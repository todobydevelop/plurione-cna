<TABLE width="80%" BGCOLOR="#0089CF" align = "center">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE SEGMENTOS - <%=objGrupo.getNombre() %></B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD>&nbsp;</TD></TR>
                <TR align="left">
                    <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
                </TR>
<%
    totalIngresos = 0;
    totalEgresos = 0;
    totalFondo = 0;

    if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION | !patronClasificacion.equals("")){
        objSaldosMovimientosFA=ejbMovimientos.obtenSaldosGrupoPorPeriodoFATodosSeg(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),tipoDeMovimientos,patronClasificacion);
        movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente().obtenMovimientosParticipanteSeg(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),plan,patronClasificacion);
        saldoAnterior = ejbMovimientos.obtenTotalGrupoFAFechaDefinidaModClasificacion(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada)-1,(String) session.getAttribute("plan"),patronClasificacion);
        totalFondo = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosSegReporte(objGrupo.getIdGrupo(),0,fechaSeleccionada2,patronClasificacion)).getSaldo();
    }
%>
<table width="100%">
    <tr>
        <td width="70%" valign="top">
            <table align="center" border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="96%" id="AutoNumber2">
                <tr>
                    <td width="100%">
                        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="96%" id="AutoNumber1">
                            <tr>
                                <td width="25%" CLASS="lista" align="left"><%=oc1.getDescripcion()%></td>
                                <td width="15%" CLASS="lista"></td>
                                <td width="10%">&nbsp;</td>
                                <td width="35%" CLASS="Subseccion" BGCOLOR="#0089CF" align="left" >Fecha de inicio - <%=planAMostrarRecuadro%>:</td>
                                <td width="30%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("3")))%></td>
                            </tr>
                            <tr>
                                <td width="25%" CLASS="lista" align="left"><%if(null!=oc2){%><%=oc2.getDescripcion()%><%}%></td>
                                <td width="15%" CLASS="lista"></td>
                                <td width="10%">&nbsp;</td>
                                <td width="30%" CLASS="Subseccion" BGCOLOR="#0089CF" align="left">Fecha de fin - <%=planAMostrarRecuadro%>:</td>
                                <td width="20%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("2")))%></td>
                            </tr>
                            <tr>
                                <td width="25%" CLASS="lista"></td>
                                <td width="15%" CLASS="lista"></td>
                                <td width="10%">&nbsp;</td>
                                <td width="30%" CLASS="Subseccion" BGCOLOR="#0089CF" align="left">Estatus:</td>
                                <td width="20%" CLASS="lista" align="right"><%=estatus%></td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
</table>    
<%@ include file="../operacionReportes/pagRecuadroDetalleMovimientos.jsp" %> 
<TR>
    <TD BGCOLOR="#FFFFFF">
    <BR>
    <CENTER>
        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <tr>
                <td colspan="5" align="right" class="textoAzul">Saldo Anterior </td>
                <td colspan="1"  align="center" class="home" bgcolor="#C9E0ED" ><%=df.format(saldoAnterior)%></td>
            </tr>
            <tr>
                <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Fecha</td>
                <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Tipo de Operación</td>
                <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Ingresos</td>
                <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Egresos</td>
                <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Saldo</td>
            </tr>
            <tr>
                <td bgcolor="#1369A2" class="Subseccion" align="center">Operación</td>
                <td bgcolor="#1369A2" class="Subseccion" align="center">Aplicación</td>
            </tr>
            <%
            Hashtable tm= new Hashtable();
            while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

            //Se hará una consulta previa para saber que tipos de movimientos tiene activo un grupo y reducir el número de consultas
            String tipoArchivoAportacion = (String)parametros.get("59");

            if(plan.equals("3")||plan.equals("4")){
                tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento("1");
            }else tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(plan);

            for(int i = 0; i < movimientos.size(); i++){
                String movimiento = "";
		ObjMovimiento objMovimiento = new ObjMovimiento();
		objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
		tipoMovimiento = objMovimiento.getTipo();
		ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+tipoMovimiento));
		movimiento=otm.getTipoMovimiento();
                if(objMovimiento.getMonto()!=0){
                    
                    fechaAplicacion = objMovimiento.getFechaAplicacion();
                                
                    if(fechaAplicacion == 0){
                        fechaAplicacionMostrar = "-";
                    }else{
                        fechaAplicacionMostrar = HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFechaAplicacion()));
                    }
                    
                if((plan.equals("3") & tipoArchivoAportacion.equals("3"))|plan.equals("4")){

                  movimiento=movimiento.replaceAll(" de la Empresa",(String)parametrosEtiquetas.get("1001"));
                  movimiento=movimiento.replaceAll(" del Empleado",(String)parametrosEtiquetas.get("1002"));
                  movimiento=movimiento.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  movimiento=movimiento.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
                }
                if(tipoArchivoAportacion.equals("4")){
                      movimiento=movimiento.replaceAll(" de la Empresa"," Trabajador");
                      movimiento=movimiento.replaceAll(" del Empleado"," Sindicato");
                      movimiento=movimiento.replaceAll("Voluntaria","Gobierno");
                      movimiento=movimiento.replaceAll("Aportacion Extraordinaria","CAPITALIZABLE EJERCICIOS ANTERIORES");
                      movimiento=movimiento.replaceAll("Intereses Recibidos por Préstamos","CAPITALIZABLES GOBIERNO FEDERAL: Inicial");
                      movimiento=movimiento.replaceAll("Interes Recibido por Diferencia en Liquidacion","CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso");
                      movimiento=movimiento.replaceAll("Total recibido","CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)");
                      movimiento=movimiento.replaceAll("Pago Excedido","CAPITALIZABLES EJERCICIO ACTUAL");
                      movimiento=movimiento.replaceAll("Intereses Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Total");
                }
		if(tipoArchivoAportacion.equals("3")||tipoArchivoAportacion.equals("2")){//cuando es monex y monex multiplan
		%>
                <tr>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=fechaAplicacionMostrar%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=movimiento%></td>
                <%
                if((objMovimiento.getSigno()).equals("-")){
                    totalEgresos += objMovimiento.getMonto();
                %>
                    <td bgcolor="#C9E0ED" class="lista"></td>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                <%}else{
                    totalIngresos += objMovimiento.getMonto();
                %>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                    <td bgcolor="#C9E0ED" class="lista"></td>
                <%}%>
                <%if(objMovimiento.getSaldo()<0){%>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><font color="#FF0000"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></font></td>
                <%}else{%>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></td>
                </tr>
                <%}
		}else{%>
                <tr>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=fechaAplicacionMostrar%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=movimiento%></td>
                    <%if(objMovimiento.getSigno().equals("+")) {
                        totalIngresos += objMovimiento.getMonto();
                    %>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                        <td bgcolor="#C9E0ED" class="lista"></td>
                    <%} else if(objMovimiento.getSigno().equals("-")) {
                            totalEgresos += objMovimiento.getMonto();
                    %>
                        <td bgcolor="#C9E0ED" class="lista"></td>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                    <%}%>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getSaldo())%></td>
                </tr>
                <%}
                }
            }%>
            <tr>
                <td bgcolor="#1369A2" class="Subseccion" align="right" colspan="3">Suma</td>
                <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalIngresos)%></td>
                <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalEgresos)%></td>
                <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalFondo)%></td>
            </tr>
        </table>
        <CENTER>
        <BR>
        </TD>
    </TR>
</TABLE>
<%if(salto){%>
<BR style="PAGE-BREAK-BEFORE: always; mso-special-character: line-break" clear=all>
<%}%>