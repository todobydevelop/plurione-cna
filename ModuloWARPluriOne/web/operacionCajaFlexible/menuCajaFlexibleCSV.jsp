<%-- 
    Archivo   : menuCajaFlexibleCSV
    Creado el : 17/09/2012, 11:30:34 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>

<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<script type="text/javascript">
    var tmp1 = 0;
    var tmp2 = 0;
    var tmp3 = 0;
    var tmp4 = 0;
    
    function iniciaVista(){
        document.getElementById('rep1').style.display= "none";
        document.getElementById('rep2').style.display= "none";
        document.getElementById('rep3').style.display= "none";
        document.getElementById('rep4').style.display= "none";
    }
    
    function mostrarCapa(nombre){
        if(nombre == 'rep1' && tmp1 == 0){
            document.getElementById(nombre).style.display= "block";
            tmp1 = 1;
        }else if(nombre == 'rep1' && tmp1 == 1){
            document.getElementById(nombre).style.display= "none";
            tmp1 = 0;
        }else if(nombre == 'rep2' && tmp2 == 0){
            document.getElementById(nombre).style.display= "block";
            tmp2 = 1;
        }else if(nombre == 'rep2' && tmp2 == 1){
            document.getElementById(nombre).style.display= "none";
            tmp2 = 0;
        }else if(nombre == 'rep3' && tmp3 == 0){
            document.getElementById(nombre).style.display= "block";
            tmp3 = 1;
        }else if(nombre == 'rep3' && tmp3 == 1){
            document.getElementById(nombre).style.display= "none";
            tmp3 = 0;
        }else if(nombre == 'rep4' && tmp4 == 0){
            document.getElementById(nombre).style.display= "block";
            tmp4 = 1;
        }else if(nombre == 'rep4' && tmp4 == 1){
            document.getElementById(nombre).style.display= "none";
            tmp4 = 0;
        }
    }
</script>
<body onLoad="iniciaVista()">
<BR>
<BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">
                <B>MENU CONTROL INFORMACIÓN DE CAJAS FLEXIBLES CSV</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
            <BR>
            <table width="100%">
                <tr>
                    <td class="lista"><li><a href="#" onClick="mostrarCapa('rep1')">Personas Designadas</a></li>
                        <div id="rep1" align="left">
                        <ul>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=1-1">Agregar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=1-2">Modificar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=1-3">Eliminar</a></li>
                        </ul>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="lista"><li><a href="#" onClick="mostrarCapa('rep2')">Beneficiarios Seguros</a></li>
                        <div id="rep2" align="left">
                        <ul>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=2-1">Agregar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=2-2">Modificar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=2-3">Eliminar</a></li>
                        </ul>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="lista"><li><a href="#" onClick="mostrarCapa('rep3')">Beneficiarios Por Tipo de Aportación</a></li>
                        <div id="rep3" align="left">
                        <ul>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=3-1">Agregar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=3-2">Modificar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=3-3">Eliminar</a></li>
                        </ul>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="lista"><li><a href="#" onClick="mostrarCapa('rep4')">Seguros</a></li>
                        <div id="rep4" align="left">
                        <ul>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=4-1">Agregar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=4-2">Modificar</a></li>
                            <li class="lista"><a href="actualizaCajaFlexibleCSV.jsp?tipo=4-3">Eliminar</a></li>
                        </ul>
                        </div>
                    </td>
                </tr>
                <tr>
                    <TD height="40" align="center">
                        <A HREF="../operacionCambios/listaParticipantesDatosPersonales.jsp">
                            <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
			</A>
                    </TD>
                </tr>
            </table>
            <BR>
            </TD>
        </TR>
    </TABLE>
</CENTER>
</body>
<%@include file="../operacion/base.jsp"%>
