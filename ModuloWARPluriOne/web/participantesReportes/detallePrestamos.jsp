<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<head>
<link rel="stylesheet" href="../general.css">
<%
String idParticipante = request.getParameter("id");
int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
String tipo = request.getParameter("tipo");
String plan = request.getParameter("plan");
String identificadorBase = request.getParameter("identificadorBase");
String nombre = request.getParameter("nombre");

Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesDependientesXPrestamo(Integer.parseInt(idParticipante),idGrupo);
Vector prestamos = new Vector();

sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
double saldo = 0;
%>

<script src="../popcalendar.js"></script>
</head>
<body>
<title>Detalle de Pr&eacute;stamos</title>
<TABLE width="650" BGCOLOR="#0089CF" ALIGN="center">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Detalle de Pr&eacute;stamos</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <center>
                <table cellspacing="2" cellpadding="1" border="0" width="90%">
                    <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Tipo de pr&eacute;stamo</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Monto</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Interes de Pr&eacute;stamo</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Pago Capital</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Pago Interes</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Saldo</td>
                        <%if(null != tipo){%>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">&nbsp;</td>
                        <%}%>
                    </tr>
<%
String color="";

for(int i=0; i<participantes.size(); i++){
    ObjParticipante op = (ObjParticipante)participantes.elementAt(i);

    if(i%2==0){
        color="bgcolor=\"#FFFFFF\"";
    }else{
        color="bgcolor=\"#C9E0ED\"";
    }

    //System.out.println(i + ":" + op.getNombre());

    if(sis.neg.HerramientasStrings.contains(op.getNombre()," normal")){
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("1");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left" <%=color%>>Normal</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Normal','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
    }

    if(sis.neg.HerramientasStrings.contains(op.getNombre()," express") && !(sis.neg.HerramientasStrings.contains(op.getNombre()," menos saldo"))){
        if(!(sis.neg.HerramientasStrings.contains(op.getNombre()," menos saldo express"))){
            ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("2");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left"<%=color%>>Express</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Express','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
    }else if((sis.neg.HerramientasStrings.contains(op.getNombre()," menos saldo express"))){
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("3a");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left"<%=color%>>Menos saldo Express</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Menos Saldo Express','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
     }}


    if(sis.neg.HerramientasStrings.contains(op.getNombre()," menos saldo")){
        if(!(sis.neg.HerramientasStrings.contains(op.getNombre()," menos saldo express"))){
            ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("4");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left"<%=color%>>Menos Saldo</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Menos Saldo','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
    }else if((sis.neg.HerramientasStrings.contains(op.getNombre()," menos saldo express"))){
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("3b");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left"<%=color%>>Menos saldo Express</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Menos saldo Express','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
     }}


    if(sis.neg.HerramientasStrings.contains(op.getNombre()," auto")){
        if(!(sis.neg.HerramientasStrings.contains(op.getNombre()," compras seg auto"))){
            ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("5");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left"<%=color%>>Autom&oacute;vil</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Autom&oacute;vil','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
        }
    else if((sis.neg.HerramientasStrings.contains(op.getNombre()," compras seg auto"))){
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        osmfa = emr.obtenSaldosParticipanteFA(op.getIdParticipante(), idGrupo);
        prestamos.addElement(osmfa);
        //System.out.println("6");
        saldo += osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses;
%>
                    <tr>
                        <td class="texto" align="left"<%=color%>>Compras seguro de Autom&oacute;vil</td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
                        <td class="texto" align="right"<%=color%>><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo+osmfa.intPrestamo-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
                        <%if(null != tipo){%>
                        <td class="texto" align="right" <%=color%>><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquitoPrestamos.jsp?idParticipante=<%=op.getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=plan%>&identificadorBase=<%=identificadorBase%>&nombre=<%=nombre%>&ref=Compras seguro de Autom&oacute;vil','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Detalle</u></a></b></td>
                        <%}%>
                    </tr>
<%
     }}

}
%>
                    <tr>
                        <td class="texto" align="right" style="border-top: 1px solid #000000;" colspan="6"><b>Total Deuda : <%=sis.neg.HerramientasFormato.formatoNumero(saldo)%></b></td>
                    </tr>
                    <tr>
                        <td colspan="4">&nbsp;</td>
                    </tr>
                </table>
            </center>
        </TD>
    </TR>
</TABLE>
</body>
</html>