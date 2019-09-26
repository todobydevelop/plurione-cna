<%@page language="java" contentType="text/html" pageEncoding="UTF-8" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<SCRIPT LANGUAGE='JavaScript' type="">
    <!--
    var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
    // Handle all the the FSCommand messages in a Flash movie
    function menuReportesFA_DoFSCommand(command, args) {
        var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
        if (command == "_blank") {
            window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
        }
        if (command == "cerrar") {
            window.close();
        }
    }
    function menuReportesPP_DoFSCommand(command, args) {
        var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
        if (command == "_blank") {
            window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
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
            ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
            if (grupo != null) {
                Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());

                if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
                    request.setAttribute("swf", "menuReportesFA.swf?tasa=" + (String) parametros.get("8") + "&solicitante=" + ((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre() + "&fechaFin=" + HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2"))) + "&verIndividuales=" + (String) session.getAttribute("tipoUsuario"));
                }
                if (((String) session.getAttribute("plan")).equals("2")) {
                    request.setAttribute("swf", "menuReportesPP.swf");
                }
            }
%>
<%@ include file="../operacion/menu.jsp" %>
<%
            int idGrupo = objGrupo.getIdGrupo();

            Vector movimientosActivos = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimientoPorClasificacion(plan, idGrupo);

            long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(), plan);
%>
<head>
    <script type="text/javascript">
        <!--
        function mostrar(id) {
            if (!document.getElementById) return false;
            fila = document.getElementById(id);
            if (fila.style.display == "none") {
                fila.style.display = ""; //mostrar fila
            }
        }
        
        function ocultar(id) {
            if (!document.getElementById) return false;
            fila = document.getElementById(id);
            if (fila.style.display != "none") {
                fila.style.display = "none"; //ocultar fila
            }
        }
        
        //-->
    </script>
    <script src="../popcalendar.js" type=""></script>
    <script src="../resources/prototype.js" type="text/javascript" ></script>
    <script type="text/javascript" src="../resources/general.js"></script>
    <title>
        Cubo de Reportes 
    </title>
</head>
<body >
    <form id="formCubo" id="name" action="segmentacionCubo.jsp" target="_blank">
        <br>
        <table width="100%">
            <tr>
                <td colspan="3">
                    <TABLE align="center" BGCOLOR="#1369A2">
                        <TR>
                            <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Seleccione los par&aacute;metros del Reporte </B></TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF">
                                <BR>
                                <CENTER>
                                
                                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" >
                                    <TR>
                                        <TD COLSPAN="4" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha:</TD>
                                    </tr>
                                    <tr>
                                        <TD CLASS="campo"><p>De la fecha:</p></TD>
                                        <TD BGCOLOR="#DDDDDD">
                                            <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaInicio">
                                            <SCRIPT type=""> <!--
                                                if (!document.layers) {
                                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, formCubo.fechaInicio,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                }//-->
                                            </SCRIPT>
                                        </TD>
                                        <TD CLASS="campo"><p>A la fecha:</p></TD>
                                        <TD BGCOLOR="#DDDDDD">
                                            <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaFin">
                                            <SCRIPT type=""> <!--
                                                if (!document.layers) {
                                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, formCubo.fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                }//-->
                                            </SCRIPT>
                                        </TD>
                                    </tr>
                                    <tr>
                                        <td COLSPAN="2">&nbsp;</td>
                                        <td COLSPAN="2">&nbsp;</td>
                                    </tr>
                                    <TR>
                                        <TD COLSPAN="4" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de Movimiento:</TD>
                                    </tr>
                                    <TR>
                                        
                                        <TD COLSPAN="2" BGCOLOR="#DDDDDD" align="left" valign="top">
                                            <%
            String [] clasifics = {"","Aportaciones","Intereses","Movimientos en Transito","Liquidaciones","Comisiones","Cuentas Empresa","Préstamo","Retiros","Prepagos","Total Recibido","FR1","FR2","FR3"};

            int iClasif = 0;
            int iClasifAnt = 0;
            int contador = 0;
            int tam = movimientosActivos.size(); //Estas 3 lineas para separar en 2 columnas
            int mitadDeMovs = tam / 2 + 1;
            for(int i=0; i<tam; i++ ){
                ObjTipoMovimiento objTipoMovimiento = (ObjTipoMovimiento) movimientosActivos.elementAt(i);
                iClasif = objTipoMovimiento.getClasificacion();
                contador++;
                                            %>
                                        <%if (iClasif != iClasifAnt && iClasif==7) {%></TD><TD COLSPAN="2" BGCOLOR="#DDDDDD" align="left" valign="top"><%}%>
                                            <%if (iClasif != iClasifAnt) {%>
                                            <p class="Contenidos"><%=clasifics[iClasif]%></p>
                                            <%} iClasifAnt=iClasif;%>
                                            <p><input type="checkbox" id="tipomovimiento" name="tipomovimiento" onClick="seleccionado();" value="<%= "" + objTipoMovimiento.getIdTipoMovimiento() %>"/><%= objTipoMovimiento.getTipoMovimiento()%></p>
                                            <%}
                                            %>
                                        </TD>
                                    </TR>
                                    
                                    <tr>
                                        <td COLSPAN="2">&nbsp;</td>
                                        <td COLSPAN="2">&nbsp;</td>
                                    </tr>
                                    <TR>
                                        <TD COLSPAN="4" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto:</TD>
                                    </tr> 
                                    <tr>
                                        <td CLASS="campo"><p>Monto mayor a:</p></td>
                                        <td BGCOLOR="#DDDDDD" align="left">$<input type="text" name="montomayora" value="0"/></td>
                                        <td CLASS="campo"><p>Monto menor a:</p></td>
                                        <td BGCOLOR="#DDDDDD" align="left">$<input type="text" name="montomenora" value="99999"/></td>
                                    </tr>
                                    <tr>
                                        <td COLSPAN="2">&nbsp;</td>
                                        <td COLSPAN="2">&nbsp;</td>
                                    </tr>
                                    <TR>
                                        <TD COLSPAN="4" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo:</TD>
                                    </tr> 
                                    <tr>
                                        <td CLASS="campo"><p>Saldo mayor a:</p></td>
                                        <td BGCOLOR="#DDDDDD" align="left">$<input type="text" name="saldomayora" value="0"/></td>
                                        <td CLASS="campo"><p>Saldo menor a:</p></td>
                                        <td BGCOLOR="#DDDDDD" align="left">$<input type="text" name="saldomenora" value="99999"/></td>
                                    </tr>
                                    <tr>
                                        <td COLSPAN="2">&nbsp;</td>
                                        <td COLSPAN="2">&nbsp;</td>
                                    </tr>
                                    <TR>
                                        <TD COLSPAN="4" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Participante:</TD>
                                    </tr> 
                                    <TR>
                                        <TD COLSPAN="4" align="center"><p>
                                                <label>
                                                    <input type="radio" name="numPartic" value="0" onclick="ocultar('buscador')"/>
                                                Todos los participantes</label>
                                                <br />
                                                <label>
                                                    <input type="radio" name="numPartic" value="1" checked="checked" onclick="mostrar('buscador')"/>
                                                Un participante</label>
                                                <br />
                                        </p></TD>
                                    </tr> 
                                    <TR id="buscador">
                                        <TD COLSPAN="4">
                                            <table align="center">
                                                <tr >
                                                    <TD CLASS="campo">Buscar por:</TD>
                                                    <td>
                                                        <select name="buscar">
                                                            <option value="0" selected>- Seleccione -</option>
                                                            <option value="porTodos"> Todos </option>
                                                            <option value="porNombre"> Nombre </option>
                                                            <option value="porClave"> Clave </option>
                                                        </select>
                                                    </td>
                                                    <TD><input name="bBuscar" type="button" class="TituloAzul" id="bBuscar" value="Buscar"><TD>
                                                </tr>
                                                <tr></tr>
                                            </table>
                                            <div id="divBusqueda">
                                                
                                            </div>
                                        </TD>
                                    </tr>
                                    <tr>
                                        <td COLSPAN="2">&nbsp;</td>
                                        <td COLSPAN="2">&nbsp;</td>
                                    </tr>
                                    <tr id="divInfoAdicional" align="center">
                                    </tr>
                                </TABLE>
                                <input name="Enviar" type="submit" class="TituloAzul" id="Enviar" value="Enviar">
                                <CENTER>
                                <BR>
                            </TD>
                        </TR>
                </TABLE></td>
                
            </tr>
        </table>
        <br><br><br>
        <div id="avance" style="display: none">
            <img alt="" src="../imagenes/ajax-loader.gif" />
        </div>
        <!-- Codigo para mostrar la lista de participantes-->
        <script  type="text/javascript" >
            $('bBuscar').onclick=function(){
                parametros=$('formCubo').serialize();
                visualizaURL('listaParticipantesCubo.jsp',{'parametros': parametros, contenedor: 'divBusqueda', loading: 'avance'});
            }
        </script>
        <!-- Codigo para enviar checkboxes por ajax-->
        <script  type="text/javascript" >
            function seleccionado(){
                parametros=$('formCubo').serialize();
                visualizaURL('datosAdicionalesCubo.jsp',{'parametros': parametros, contenedor: 'divInfoAdicional', loading: 'avance'});
            }
        </script>
    </form>
</body>
<%@ include file="../operacion/base.jsp" %>
