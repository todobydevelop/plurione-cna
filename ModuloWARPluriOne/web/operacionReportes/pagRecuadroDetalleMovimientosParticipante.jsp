<%/*OK reporte utilizado para los participantes */%>
            <table width="100%">
                <tr>
                    <td width="100%" valign="top">
                        <table width="100%">
                            <tr>
                                <td width="100%">
                                    <table width="100%" cellpadding="0" cellspacing="0">
                                        <tr>
                                            <td width="100%" CLASS="texto" align="right" colspan="5"><B>RESUMEN DE MOVIMIENTOS</B></td>
                                        </tr>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Saldo Anterior</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(saldoAnterior)%></td>
                                        </tr>
                                        <%if(valoresReporte.charAt(TOTAL_APORTACIONES)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Aportaciones</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(objSaldosMovimientosFA.getSaldoAportaciones())%></td>
                                        </tr>
                                        <%}%>
                                        <%if(valoresReporte.charAt(TOTAL_INTERESES)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Intereses Devengados</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(objSaldosMovimientosFA.getSaldoIntereses())%></td>
                                        </tr> 
                                        <%}%>
                                        <%if(valoresReporte.charAt(TOTAL_RECBIDO)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Recibido</td>
                                            <td width="10%" CLASS="texto" align="right" style="border-bottom:1px solid #000000"><%=df.format(objSaldosMovimientosFA.getTotalRecibido())%></td>
                                        </tr>
                                        <%}%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left"><b>Suma Ingresos</b></td>
                                            <td width="10%" CLASS="texto" align="right" style="border-bottom:1px solid #000000"><b><%=df.format(objSaldosMovimientosFA.getSaldoIngresos())%></b></td>
                                        </tr>
                                        <%if(valoresReporte.charAt(TOTAL_PRESTAMOS)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Préstamos</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(objSaldosMovimientosFA.prestamo)%></td>
                                        </tr>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Intereses sobre Préstamos</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(objSaldosMovimientosFA.intPrestamo)%></td>
                                        </tr>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Recuperación del Préstamo</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(objSaldosMovimientosFA.getSaldoPrepago())%></td>
                                        </tr>
                                        <%}%>
                                        <%if(valoresReporte.charAt(TOTAL_COMISION)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Comisiones</td>
                                            <td width="10%" CLASS="texto" align="right"><%=df.format(objSaldosMovimientosFA.getSaldoComisiones())%></td>
                                        </tr>
                                        <%}%>
                                        <%if(valoresReporte.charAt(TOTAL_RETIROS)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Retiros</td>
                                            <td width="10%" CLASS="texto" align="right" <%if(objCuenta.getEtiquetaEstatus().equals("Activo")){%>style="border-bottom:1px solid #000000" <%}%>  ><%=df.format(objSaldosMovimientosFA.getSaldoRetiro())%></td>
                                        </tr>
                                        <%}%>
                                        <%if(!objCuenta.getEtiquetaEstatus().equals("Activo")){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left">Total Liquidación</td>
                                            <td width="10%" CLASS="texto" align="right" style="border-bottom:1px solid #000000"><%=df.format(objSaldosMovimientosFA.liquidacion)%></td>
                                        </tr>
                                        <%}%>
                                        <%if(valoresReporte.charAt(TOTAL_RETIROS)==TRUE || valoresReporte.charAt(TOTAL_COMISION)==TRUE || valoresReporte.charAt(TOTAL_PRESTAMOS)==TRUE){%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left"><b>Suma Egresos</b></td>
                                            <td width="10%" CLASS="texto" align="right" style="border-bottom:1px solid #000000"><b><%=df.format(objSaldosMovimientosFA.getSaldoEgresos())%></b></td>
                                        </tr>
                                        <%}%>
                                        <tr>
                                            <td width="25%" CLASS="lista"></td>
                                            <td width="20%" CLASS="lista"></td>
                                            <td width="25%">&nbsp;</td>
                                            <td width="20%" CLASS="texto" align="left"><b>Saldo Final</b></td>
                                            <td bordercolor="#000000" width="10%" class="texto" align="right" style="border-bottom:double"><b><%=df.format(saldoAnterior + objSaldosMovimientosFA.getSaldoIngresos() - objSaldosMovimientosFA.getSaldoEgresos())%></b></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
