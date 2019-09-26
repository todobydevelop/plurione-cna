<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<script type="text/javascript">
    var tmp1 = 0;
    
    function iniciaVista(){
        document.getElementById('rep1').style.display= "none";
    }
    
    function mostrarCapa(nombre){
        if(nombre == 'rep1' && tmp1 == 0){
            document.getElementById(nombre).style.display= "block";
            tmp1 = 1;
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
                <B>MENU CONTROL INFORMACIÓN PLAN EDUCACIONAL</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
            <BR>
            <table width="100%">
                <tr>
                    <td class="lista"><li><a href="listaParticipantes.jsp">Información Adicional - Herramienta</a></li>
                    </td>
                </tr>
                <tr>
                    <td class="lista"><li><a href="#" onClick="mostrarCapa('rep1')">Información Adicional - CSV</a></li>
                        <div id="rep1" align="left">
                        <ul>
                            <li class="lista"><a href="actualizacionCSV.jsp">Agregar/Modificar</a></li>
                            <li class="lista"><a href="eliminacionCSV.jsp">Eliminar</a></li>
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
