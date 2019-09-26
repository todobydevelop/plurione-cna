<table border="0"  width="100%" cellspacing="0"  class="tabla_borde" >
<%
/*APORTACIONES*/
if(valoresReporte.charAt(0)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(2)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(4)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(6)=='1') {colSpanApo++;colSpanIngresos++;}
if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')) {colSpanApo++;colSpanIngresos++;}

/*INTERESES*/
if(valoresReporte.charAt(1)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(3)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(5)=='1') {colSpanInt++;colSpanIngresos++;}
if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')) {colSpanInt++;colSpanIngresos++;}
//if(valoresReporte.charAt(30)=='1') colSpanInt++;//
if(valoresReporte.charAt(31)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(7)=='1') {colSpanInt++;colSpanIngresos++;}

// para solectron
int resultSolectron=nombreSolectron.indexOf("SOLECTRON");
if(resultSolectron >= 0){ colSpanInt=1; isSolectron=true; }


/*TOTAL RECIBIDO*/
if(valoresReporte.charAt(21)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(19)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(20)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(26)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(27)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(38)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}//Premio al Ahorro

/*PRESTAMOS*/
if(valoresReporte.charAt(8)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(9)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(10)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(11)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(12)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(13)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(25)=='1') {colSpanPre++;colSpanEgresos++;}

/*PRIMA*/
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(34)=='1') {colSpanPrimas++;colSpanEgresos++;}

/*COMISIONES*/
if(valoresReporte.charAt(35)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(37)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(39)=='1') colSpanComisiones++;//
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(33)=='1') {colSpanComisiones++;colSpanEgresos++;}
//if(valoresReporte.charAt(34)=='1') {colSpanComisiones++;colSpanEgresos++;}

/*RETIROS*/
if(valoresReporte.charAt(14)=='1') colSpanRet++;//
if(valoresReporte.charAt(15)=='1') colSpanRet++;//
if(valoresReporte.charAt(22)=='1') colSpanRet++;//
if(valoresReporte.charAt(43)=='1') colSpanRet++;//
if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1') colSpanRet++;//
if(valoresReporte.charAt(16)=='1') colSpanRet++;//

/*TRANSITO*/
if(valoresReporte.charAt(17)=='1') {colSpanMovs++;colSpanEgresos++;}
if(valoresReporte.charAt(18)=='1') {colSpanMovs++;colSpanEgresos++;}

colSpanApo2 = colSpanApo;
colSpanInt2 = colSpanInt;
%>

		<%valorColspan++;%>
		<%if(colSpanApo>0){%>
		<%}%>
		<%if(colSpanInt>0){%>
		 <% if (isSolectron){
			if(valoresReporte.charAt(31)=='1'){colSpanInt=2;}  %>
		 <% colSpanInt=1; }else{%>
		<%}%>

		<%}if(colSpanTotalRecibido>0){%>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<%valorColspan++;%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<%valorColspan++;%>
		<%}%>
		<%valorColspan++;%>
		<%if(colSpanPre>0){%>
		<%}%>
		<%if(colSpanComisiones>0){%>
		<%}if(colSpanPrimas>0){%>
		<%valorColspan++;}%>
		<%if(colSpanRet>0){%>
		<%}%>
		<%if(valoresReporte.charAt(30)=='1'){%>
		<%valorColspan++;}%>
        <%if(valoresReporte.charAt(44)=='1'){%>
		<%valorColspan++;}%>
		<%if(colSpanMovs>0){%>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<%valorColspan++;valorColspan++;%>
		<%}%>
		<%
		String ap1="Empresa";
		String ap2="Participante";
		String ap3="Voluntaria";
        String ap4="Extraordinaria";
		if(tipoArchivoAportacion.equals("3") | tipoArchivoAportacion.equals("6")){
            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

			ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
			ap2=ap2.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
			ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
            ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
		}

		if(valoresReporte.charAt(0)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<%valorColspan++; } if(valoresReporte.charAt(6)=='1'){%>
		<%valorColspan++; } %>

		 <% if (isSolectron){ %>
		 <%valorColspan++;}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<%valorColspan++; } if(valoresReporte.charAt(7)=='1'){%>
		<%valorColspan++; }%>
		<%}%>

		<% if(valoresReporte.charAt(31)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(19)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(26)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(38)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(27)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(8)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(9)=='1'){%>
		<%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<%valorColspan++; } if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<%valorColspan++; } if(valoresReporte.charAt(37)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(39)=='1'){%>
		<%valorColspan++; }  if(valoresReporte.charAt(35)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(15)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(22)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(43)=='1'){%>
		<%valorColspan++; } if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(16)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(17)=='1'){%>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<%valorColspan++; }	%>
	<%String color="";
     String borderColor = "";
	int j=0;

	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
	double ahorroLiqTot = 0.0;
%>

        <%if(valoresReporte.charAt(0)=='1'){%>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<%}%>

			<% if (isSolectron){
				interesSolectron=totalesAcumulados.saldoIntereses-totalesAcumulados.intRecibidosPorPrestamo;
				%>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1'){%>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<%}%>
<%valorColspan++;valorColspan++;valorColspan++;%>

<%

if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(23)=='1') colSpanApo--;
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(24)=='1') colSpanInt--;
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(32)=='1') colSpanRet--;
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(33)=='1') colSpanComisiones--;
%>

<jsp:include page="../clientesReportes/cifrasControl_FA_1.jsp" flush="true">
    <jsp:param name="colSpanApo" value="<%=colSpanApo%>" />
    <jsp:param name="colSpanInt" value="<%=colSpanInt%>" />
    <jsp:param name="isSolectron" value="<%=isSolectron%>" />
    <jsp:param name="colSpanTotalRecibido" value="<%=colSpanTotalRecibido%>" />
    <jsp:param name="colSpanPre" value="<%=colSpanPre%>" />
    <jsp:param name="colSpanComisiones" value="<%=colSpanComisiones%>" />
    <jsp:param name="colSpanPrimas" value="<%=colSpanPrimas%>" />
    <jsp:param name="colSpanRet" value="<%=colSpanRet%>" />
    <jsp:param name="colSpanMovs" value="<%=colSpanMovs%>" />
    <jsp:param name="valorColspan" value="<%=valorColspan%>" />
    <jsp:param name="fechaSeleccionada" value="<%=fechaSeleccionada%>" />
    <jsp:param name="fechaFinFondo" value="<%=fechaFinFondo%>" />
    <jsp:param name="ap1" value="<%=ap1%>" />
    <jsp:param name="ap2" value="<%=ap2%>" />
    <jsp:param name="ap3" value="<%=ap3%>" />
    <jsp:param name="ap4" value="<%=ap4%>" />
    <jsp:param name="plan" value="<%=plan%>" />
    <jsp:param name="cadFechaInicio" value="<%=cadFechaInicio%>" />
    <jsp:param name="cadFechaFin" value="<%=cadFechaFin%>" />
    <jsp:param name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
</jsp:include>
<% if(request.getParameter("descarga")==null){ %>
	<table style="width: 32cm">
	<tr>
		<td class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"></DIV></td>
	</tr>
	<tr>
		<td class="texto">
          <DIV id="panel2" style ="display: block" align="center">
            Imprimir
            <%--br />
			<a href="estadoDeCuentaEmpresaFA.jsp?plan=1&fechaElegida=<%= fechaEnCalendario %>&descarga=yes">Descargar</a--%>
          </DIV>
        </td>
	</tr>
	</table>
<% } %>
</body>
</html>