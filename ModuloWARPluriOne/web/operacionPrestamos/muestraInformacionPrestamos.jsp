<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String lista[] = request.getParameterValues("lista");
	if(lista==null){
%>
<jsp:forward page="../operacionPrestamos/mostrarParticipantesConPrestamo.jsp"></jsp:forward>
<%}else{
sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String color = "C9E0ED";
%>
<BR><BR>
<CENTER>
<form name="listaPrepago" method="post" action="../operacionPrestamos/actualizaInformacionPrestamos.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma Depósito Actual</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma Depósito Nueva</TD>
			</TR>
			<%	for (int i=0; i<lista.length; i++){
                                    Vector prestamos = epr.obtenerInfPrestamoParticipante(objGrupo.getIdGrupo(),Integer.parseInt(lista[i]),2);
			            for(int j=0; j<prestamos.size();j++){
                                    ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamos.elementAt(j) ;
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=oip.getNombreParticipante()%></TD>
                                        <input type="hidden" name="idCuenta" value="<%=oip.getIdCuenta()%>">
                                        <input type="hidden" name="monto" value="<%=oip.getMonto()%>">
                                        <input type="hidden" name="fecha" value="<%=oip.getFecha()%>">
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMonto())%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(oip.getFecha()))%></TD>

                                        <%
                        StringTokenizer listaDeOpciones2 = new StringTokenizer((String)parametros.get("132"), ",");
                        int k=0;
                        while(listaDeOpciones2.hasMoreElements()){
                            String nombre=(String)listaDeOpciones2.nextToken();
                            if((((String)parametros.get("133")).charAt(k)) == '1'){
                                if(oip.getFormaDeposito().equals(nombre)){ color = "32CD32";%>
                                 
                                <%}%>
                                <%}k++;}%>
                                <TD BGCOLOR="#<%=color%>" CLASS="lista"><%=oip.getFormaDeposito()%></TD>

                                        <TD bgcolor="#C9E0ED"><SELECT size="1" name="opcionesDePago">
					<%color = "C9E0ED";
                        StringTokenizer listaDeOpciones = new StringTokenizer((String)parametros.get("132"), ",");
                        int h=0;
                        while(listaDeOpciones.hasMoreElements()){
                            String nombre=(String)listaDeOpciones.nextToken();
                            if((((String)parametros.get("133")).charAt(h)) == '1'){
                                if(oip.getFormaDeposito().equals(nombre)){%>
                                <OPTION value="<%=h%>" selected ><%=nombre%></OPTION>
                            <%}else{%>
						<OPTION value="<%=h%>"><%=nombre%></OPTION>
						<%
                        }}h++;}%>
					</SELECT></TD>
				</TR>
			<%}}%>
			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
