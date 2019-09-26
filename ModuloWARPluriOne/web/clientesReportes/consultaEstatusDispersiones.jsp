<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String contrato = (String)request.getParameter("contrato");
%>
<head>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js"></script>
<script language="javascript" type="text/javascript">

function vacio(q) {
    for ( i = 0; i < q.length; i++ ) {
        if ( q.charAt(i) != " " ) {
            return true
        }
    }
    return false
}

//valida que el campo no este vacio y no tenga solo espacios en blanco
function valida(contrato) {
    if( vacio(consultaEstatusDispersiones.folio.value) == false ) {
        alert("Introduzca un folio.")
    } else {
                document.getElementById('elContrato').value = contrato;
                document.consultaEstatusDispersiones.action = "reporteEstatusDispersiones.jsp";
                document.consultaEstatusDispersiones.submit();
        }

}
</script>
<script src="../resources/general.js" type="text/javascript"></script>
<script src="../resources/validaciones.js" type="text/javascript"></script>
</head>
<body>
<title>Reporte de Dispersiones/Traspasos</title>
<form name="consultaEstatusDispersiones" method="POST">
    <input type="hidden" name="elContrato" id="elContrato" value="<%=contrato%>" />
<BR>
<TABLE width="650" BGCOLOR="#0089CF" ALIGN="center">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE DE ESTATUS DE DISPERSIONES</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <center>
                <table cellspacing="2" cellpadding="1" border="0" width="90%">
                    <tr>
                        <td colspan="4" class="texto" align="center">Ingrese el Folio a consultar</td>
                    </tr>
                    <tr>
                        <td colspan="4" class="texto" align="center"><input type="text" name="folio" size="10" maxlength="10" onKeypress="LP_data()"></td>
                    </tr>
                    <tr>
                        <td colspan="4" class="texto" align="center"><input type="image" src="../imagenes/botonAceptar.gif" onclick="valida('<%=contrato%>')"></td>
                    </tr>
                    <tr>
                        <td colspan="4">&nbsp;</td>
                    </tr>
                </table>
            </center>
        </TD>
    </TR>
</TABLE>
</form>
</body>
</html>