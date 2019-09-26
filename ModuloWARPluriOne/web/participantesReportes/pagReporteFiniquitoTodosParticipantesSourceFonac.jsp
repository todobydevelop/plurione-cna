                <table width="100%" >
					  <!--<TR>
						  <TD colspan="4" height="40"><IMG src="<%= imagenesurl + "logos/plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
                      </TR> -->
                      <TR><%lineasBrake++;%>
                        <TD  align="left" width="33%"><IMG src="<%=imagenesurl+"logos/logoPluri.gif"%>"  alt=""></TD>
                          <%//Para los reporte de excel
                          if("xls".equals(tipoDeDescarga)){
                            out.print("<td>&nbsp;</td>");
                          }
                          %>
                          <td   width="33%"class="imprimir_movimientos_negrita"  align="center">
                            <%lineasBrake++;%>ESTADO DE CUENTA INDIVIDUAL<br/>
                            <%if(resultadoParam_93){%>
                            <%=clasificacionActual%><%lineasBrake++;%><br/>
                            <%}%>
                            <%=objParticipante.getNombre()%>
                          </td>
                          <TD width="33%"  align="right"><IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt=""></TD>
                      </TR>
                      <%//Para los reporte de excel
                      if("xls".equals(tipoDeDescarga)){
                        out.print("<tr><td colspan='4'><br><br><br><br><br><br></td></tr>");
                        lineasBrake+=6;
                      }
                      %>
                      <tr ><%lineasBrake++;%>
                        <%//Para los reporte de excel
                        if("xls".equals(tipoDeDescarga)){
                          out.print("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>");
                        }
                        %>
                        <td  colspan="5" align="right">
                          <table  class="tabla_borde_marco" cellspacing="0"  bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
                            <tr><%lineasBrake++;%>
                              <td>
                                <%if(!(tipoArchivoAportacion).equals("4")){%>
                                   <table border="0" cellspacing="0">
                                     <tr><%lineasBrake++;%>
                                       <td  class="imprimir_movimientos">Numero de Empleado:</td>
                                       <td  align="right" class="imprimir_movimientos"><%=objParticipante.getIdParticipante()%></td>
                                     </tr>
                                     <tr><%lineasBrake++;%>
                                       <td  class="imprimir_movimientos">Estatus:</td>
                                       <td  align="right" class="imprimir_movimientos"><%=estatus%></td>
                                     </tr>
                                     <tr><%lineasBrake++;%>
                                       <td class="imprimir_movimientos">Fecha de inicio del Fondo de Ahorro:</td>
                                       <td align="right" class="imprimir_movimientos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></td>
                                     </tr>
                                     <tr><%lineasBrake++;%>
                                         
                                       <%if(tipoUsuario==3 || tipoUsuario==4 || esParticipante.equals("true") ){%>
                                          <td class="imprimir_movimientos">Saldo Disponible:</td>
                                       <%}else{%>
                                          <td class="imprimir_movimientos">Saldo a liquidar:</td>
                                       <%} %>
                                       <%if(est==3 || est>300){%>
                                          <td  align="right" class="imprimir_movimientos"><%=df.format(osmfaST.liquidacion)%></td>
                                       <%}else{%>
                                          <td align="right" class="imprimir_movimientos"><%=df.format(saldoRecuadro)%></td>
                                       <%}%>
                                     </tr>
                                   </table>
                                <%} else{%>
                                   <table border="0" cellspacing="0" >
                                     <tr><%lineasBrake++;%>
                                       <td  class="imprimir_movimientos">Numero de Empleado:</td>
                                       <td  align="right" class="imprimir_movimientos"><%=objParticipante.getIdParticipante()%></td>
                                     </tr>
                                     <tr><%lineasBrake++;%>
                                       <td class="imprimir_movimientos">Fecha de corte:</td>
                                       <td align="right" class="imprimir_movimientos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></td>
                                     </tr>
                                     <tr><%lineasBrake++;%>
                                       <td  class="imprimir_movimientos">Saldo:</td>
                                       <%if(est==3 || est>300){%>
                                          <td align="right" class="imprimir_movimientos"><%=df.format(osmfaST.liquidacion)%></td>
                                       <%}else{%>
                                          <td align="right" class="imprimir_movimientos"><%=df.format(saldoRecuadro)%></td>
                                       <%}%>
                                     </tr>
                                   </table>
                                <%}%>
                              </td>
                            </tr>
                          </table>
                        </td>
                      </tr>
                </table>
                <table  class="tabla_borde" width="100%" cellspacing="0" >
                   <%
                   int colSpanApo = 0;
                   int colSpanInt = 0;
                   int colSpanPre = 0;
                   int colSpanRet = 0;
                   int colSpanPagoExcedido = 0;
                   int colSpanMovs = 0;

                   if(valoresReporte[0]=='1') colSpanApo++;
                   if(valoresReporte[2]=='1') colSpanApo++;
                   if(valoresReporte[4]=='1') colSpanApo++;
                   if((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1') colSpanApo++;
                   if(valoresReporte[6]=='1') colSpanApo++;

                   if(valoresReporte[1]=='1') colSpanInt++;
                   if(valoresReporte[3]=='1') colSpanInt++;
                   if(valoresReporte[5]=='1') colSpanInt++;
                   if(valoresReporte[7]=='1') colSpanInt++;

                   if((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1') colSpanInt++;
                   if(valoresReporte[21]=='1') colSpanInt++;
                   if(valoresReporte[8]=='1') colSpanPre++;
                   if(valoresReporte[9]=='1') colSpanPre++;
                   if(valoresReporte[10]=='1') colSpanPre++;
                   if(valoresReporte[11]=='1') colSpanPre++;
                   if(valoresReporte[12]=='1') colSpanPre++;
                   if(valoresReporte[13]=='1') colSpanPre++;
                   if(valoresReporte[25]=='1') colSpanPre++;
                   if(valoresReporte[14]=='1') colSpanRet++;
                   if(valoresReporte[15]=='1') colSpanRet++;
                   if(valoresReporte[22]=='1') colSpanRet++;
                   if(valoresReporte[43]=='1') colSpanRet++;
                   if(valoresReporte[32]=='1') colSpanRet++;
                   if(valoresReporte[16]=='1') colSpanRet++;
                   if(valoresReporte[19]=='1') colSpanPagoExcedido++;  //En el otro es total recibido
                   if(valoresReporte[20]=='1') colSpanPagoExcedido++;  //En el otro es total recibido
                   if(valoresReporte[17]=='1') colSpanMovs++;
                   if(valoresReporte[18]=='1') colSpanMovs++;
                   %>
                   <tr><%lineasBrake++;%>
                     <td rowspan="3" bgcolor="#1369A2" align="center"  bordercolor="#FFFFFF" class="imprimir_titulos" >PERIODO</td>
                     <td rowspan="2" colspan="4" bgcolor="#1369A2" align="center"class="imprimir_titulos" >APORTACIONES</td>
                     <td rowspan="2" colspan="4" bgcolor="#1369A2" align="center"class="imprimir_titulos" >RENDIMIENTOS</td>
                     <td rowspan="2" colspan="2" bgcolor="#1369A2" align="center"class="imprimir_titulos" >INCIDENCIAS</td>
                     <td rowspan="3"  align="center"  bgcolor="#1369A2"class="imprimir_titulos" >SALDO FINAL</td>
                   </tr>
                   <tr><%lineasBrake++;%>
                     <%
                     ap1="Trabajador";
                     ap2="Sindicato";
                     ap3="Gobierno";
                     %>
                     <tr><%lineasBrake++;%>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap1%></td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap2%></td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap3%></td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" >Total</td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap1%></td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap2%></td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap3%></td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" >Total</td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" >Depósitos </td>
                       <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" >Retiros</td>
                       <%valorColspan++; %>
                     </tr>
                     <%String color="";
                     String borderColor = "";
                     boolean verificaPrimerMes = false;
                     descripXMLExcel += "       <x:RowBreak>"+
                                     "        <x:Row>";
                     if(("Si").equalsIgnoreCase((String)parametros.get("123"))){
                     for(int i=0;i<periodos.size();i++)
                     {
                       //ObjPeriodo objPeriodo = new ObjPeriodo();
                       ObjPeriodo objPeriodo = (ObjPeriodo)periodos.elementAt(i);
                       ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);
                       if(i%2==0){
                         color="bgcolor=\"#C9E0ED\"";
                         borderColor = "#C9E0ED";
                       }else{
                         color="bgcolor=\"#FFFFFF\"";
                         borderColor = "#FFFFFF";
                       }
                       if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
                         osmfa.intPrestamo = 0;
                         osmfaST.intPrestamo = 0;
                       }else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
                         osmfa.intPrestamo = 0;
                         osmfaST.intPrestamo = 0;
                       }
                       if(!verificaPrimerMes){
                         if(osmfa.getSaldo() != 0)verificaPrimerMes = true;
                       }
                       if(verificaPrimerMes){
                         //		if(osmfa.getSaldo() != 0.0){

                           %>
                           <tr><%lineasBrake++;%>
                             <td   <%=color%> align="left"class="imprimir_campos" ><%=objPeriodo.getPeriodo()%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.apoEmpresa)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.apoEmpleado)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.apoVoluntaria)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.saldoAportaciones)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.intApoEmpresa)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.intApoEmpleado)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.intApoVoluntaria)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria+osmfa.intRecibidosPorPrestamo)%></td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" >$0.00</td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" >$0.00</td>
                             <td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos" ><%=df.format(osmfa.saldoALiquidar)%></td>
                           </tr>
                       <%}
                     }}
                     %>
                     <tr><%lineasBrake++;%>
                       <td   align="left" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">Totales</td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa + osmfaST.intApoEmpleado + osmfaST.intApoVoluntaria + osmfaST.intRecibidosPorPrestamo)%></td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
                       <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
                       <%if(est==3 || est>300){%>
                          <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
                       <%}else{%>
                          <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=df.format(osmfaST.getSaldo())%></td>
                       <%}%>
                     </tr>
                </table>
                <br/>
                <div align="center">
                  <table border="0" width="50%">
                    <tr><%lineasBrake++;%>
                      <td  bgcolor="#527AAE" colspan="4" class="imprimir_resultados" align="center">Resumen de Movimientos</td>
                    </tr>
                  </table>
                  <table border="0" cellspacing="0"  align="center">
                    <tr><%lineasBrake++;%>
                      <td  colspan="4">&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td width="32%" >&nbsp;</td>
                      <td width="16%" class="imprimir_movimientos">Total de Aportaciones:</td>
                      <td width="15%" align="right"class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
                      <td width="37%" >&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td class="imprimir_movimientos">Total de Intereses:</td>
                      <td  align="right"class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></td>
                      <td >&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td class="imprimir_movimientos">Total Dep&oacute;sitos  Incidencias:</td>
                      <td  align="right"class="imprimir_movimientos">$0.00</td>
                      <td >&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td class="imprimir_movimientos">Total Retiros Incidencias:</td>
                      <td  align="right"class="imprimir_movimientos">$0.00</td>
                      <td >&nbsp;</td>
                    </tr>
                    <tr ><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td  colspan="2"style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita"  >&nbsp;</td>
                      <td >&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td class="imprimir_movimientos_negrita">Saldo Final de <%=textoPlan%>:</td>
                      <td align="right"class="imprimir_movimientos_negrita"><%=df.format(osmfaST.getSaldoAportaciones() + osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></td>
                      <td >&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td >&nbsp;</td>
                      <td  style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
                      <td >&nbsp;</td>
                    </tr>
                    <tr><%lineasBrake++;%>
                      <td >&nbsp;</td>
                      <td >&nbsp;</td>
                      <td  style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
                      <td >&nbsp;</td>
                    </tr>
                    <%if(!comentario.equals("0") && !("").equals(comentario.trim()) ){ %>
                    <tr><%lineasBrake++;%>
                      <td colspan="5" class="imprimir_movimientos"><br/><%out.print(comentario);%></td>
                    </tr>
                    <% }%>
                    <%if(("Si").equalsIgnoreCase((String)parametros.get("122"))){%>
            <tr><%lineasBrake++;%>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        <%= objParticipante.getNombre() %>
                  </td>
            </tr>
            <tr><%lineasBrake++;%>
                  <td>
                  &nbsp;
                  </td>
            </tr>
            <tr><%lineasBrake++;%>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        ________________________________________________________
                  </td>
            </tr>
            <tr><%lineasBrake++;%>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        Firma
                  </td>
            </tr>
        <%}
        %>
                  </table>
                </div>
                <%descripXMLExcel += ""+lineasBrake+
                                     "</x:Row>"+
                                     "       </x:RowBreak>";%>
              <BR style="PAGE-BREAK-BEFORE: always; mso-special-character: line-break" clear=all>
                <!-- *******************************REPORTE INDIVIDUAL(FINIQUITO)*******************                     -->
