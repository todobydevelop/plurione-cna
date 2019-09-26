<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
Vector vecRendimientos = (Vector)session.getAttribute("reporteDeRendimientos");

double porcentajeIntMensual = 0;

String color="";
String borderColor = "";
%>
<head>
<link rel="stylesheet" href="../general.css">
</head>
<body>
    <TABLE width="900px" align="center">
    <TR BGCOLOR="#1369A2">
        <TD CLASS="Subseccion" colspan="13" align="center">&nbsp;&nbsp;
            <B>REPORTE DE RENDIMIENTOS</B>
        </TD>
    </TR>
    <TR BGCOLOR="#1369A2">
        <TD CLASS="Subseccion" align="center" width="20px">Periodo</TD>
        <TD CLASS="Subseccion" align="center" width="130px">Mes</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Saldo Inicial</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Aportaciones</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Retiros</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Liquidaciones</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Saldo con Intereses</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Inter&eacute;s periodo</TD>
        <TD CLASS="Subseccion" align="center" width="100px">Inter&eacute;s acumulado</TD>
        <TD CLASS="Subseccion" align="center" width="50px">Inter&eacute;s mensual</TD>
        <TD CLASS="Subseccion" align="center" width="50px">% Rendimiento anual</TD>
        <TD CLASS="Subseccion" align="center" width="50px">Acum. Intereses anual</TD>
        <TD CLASS="Subseccion" align="center" width="50px">Promedio anual</TD>
    </TR>
    <%
    ObjReporteRendimiento objReporteRendimientoAnterior = new ObjReporteRendimiento();
    double acumuladoIntereses = 0;
    
    for(int i=0; i<vecRendimientos.size(); i++){

        ObjReporteRendimiento objReporteRendimiento = (ObjReporteRendimiento)vecRendimientos.elementAt(i);



        if(i==0){
            objReporteRendimiento.setSaldoInicial(0);
            
        }else{
            objReporteRendimiento.setSaldoInicial(objReporteRendimientoAnterior.getAportaciones() - objReporteRendimientoAnterior.getRetiros() - objReporteRendimientoAnterior.getLiquidaciones() + objReporteRendimientoAnterior.getIntereses());
        }

        objReporteRendimientoAnterior.setAportaciones(objReporteRendimiento.getAportaciones()+objReporteRendimientoAnterior.getAportaciones());
        objReporteRendimientoAnterior.setIntereses(objReporteRendimiento.getIntereses()+objReporteRendimientoAnterior.getIntereses());
        objReporteRendimientoAnterior.setRetiros(objReporteRendimiento.getRetiros()+objReporteRendimientoAnterior.getRetiros());
        objReporteRendimientoAnterior.setLiquidaciones(objReporteRendimiento.getLiquidaciones()+objReporteRendimientoAnterior.getLiquidaciones());
        objReporteRendimientoAnterior.setInteresMensual((objReporteRendimiento.getInteresMensual()*12));
        acumuladoIntereses += objReporteRendimientoAnterior.getInteresMensual();

        porcentajeIntMensual = acumuladoIntereses/(i+1);

        if(i%2==0){
            color="bgcolor=\"#C9E0ED\"";
	}else{
            color="bgcolor=\"#dddddd\"";
	}

    %>
    <TR <%=color%>>
        <TD CLASS="texto" align="center"><%=i+1%></TD>
        <TD CLASS="texto"><%=objReporteRendimiento.getMes()%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimiento.getSaldoInicial())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimiento.getAportaciones())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimiento.getRetiros())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimiento.getLiquidaciones())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getSaldoConIntereses())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimiento.getIntereses())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getIntereses())%></TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumeroS$(objReporteRendimiento.getInteresMensual())%>%</TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumeroS$(objReporteRendimiento.getInteresMensual()*12)%>%</TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumeroS$(acumuladoIntereses)%>%</TD>
        <TD CLASS="texto" align="right"><%=HerramientasFormato.formatoNumeroS$(porcentajeIntMensual)%>%</TD>
    </TR>
    <%
    }
    %>
    <TR BGCOLOR="#1369A2">
        <TD CLASS="Subseccion" align="left" width="20px">Total</TD>
        <TD CLASS="Subseccion" align="center" width="130px"></TD>
        <TD CLASS="Subseccion" align="center" width="100px"></TD>
        <TD CLASS="Subseccion" align="right" width="100px"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getAportaciones())%></TD>
        <TD CLASS="Subseccion" align="right" width="100px"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getRetiros())%></TD>
        <TD CLASS="Subseccion" align="right" width="100px"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getLiquidaciones())%></TD>
        <TD CLASS="Subseccion" align="right" width="100px"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getSaldoConIntereses())%></TD>
        <TD CLASS="Subseccion" align="right" width="100px"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getIntereses())%></TD>
        <TD CLASS="Subseccion" align="right" width="100px"><%=HerramientasFormato.formatoNumero(objReporteRendimientoAnterior.getIntereses())%></TD>
        <TD CLASS="Subseccion" align="right" width="50px"> <%=HerramientasFormato.formatoNumeroS$(porcentajeIntMensual)%>%</TD>
        <TD CLASS="Subseccion" align="center" width="50px"></TD>
        <TD CLASS="Subseccion" align="center" width="50px"></TD>
        <TD CLASS="Subseccion" align="center" width="50px"></TD>
    </TR>
</TABLE>

