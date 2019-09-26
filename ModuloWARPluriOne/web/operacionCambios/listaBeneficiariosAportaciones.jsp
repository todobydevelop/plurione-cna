<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
	request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
}
if (((String) session.getAttribute("plan")).equals("2")) {
	request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
}
%>
<%@include file="../operacion/menu.jsp"%>
<%
int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
Map nombres = new TreeMap();
ObjAportacionesBeneficiario oabTotal = new ObjAportacionesBeneficiario();

Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Aportacion");

Vector listaBeneficiarios = new Vector();
boolean existe = false;

try{

for (int i = 0; i < listaObjPC.size(); i++) {
	int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
	ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
	existe = false;
	Iterator a = nombres.entrySet().iterator();
	while(a.hasNext()) {

		Map.Entry e = (Map.Entry)a.next();
		ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)e.getValue();
		if(objBeneficiario.getNombre().equals(oab.nombre)){
			existe=true;
		}
	}
	if(!existe){
		ObjAportacionesBeneficiario oab = new ObjAportacionesBeneficiario();
		oab.descripcion = objBeneficiario.getDescripcion();
		oab.nombre = objBeneficiario.getNombre();

		if((objBeneficiario.getEdad())==1){
			oab.patrimonial = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 2){
			oab.ordinaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 3){
			oab.universitaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 4){
			oab.extraordinaria = objBeneficiario.getPorcentaje();
		}
		nombres.put(objBeneficiario.getNombre(),oab);
	}else{
		ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)nombres.get(objBeneficiario.getNombre());
		oab.descripcion = objBeneficiario.getDescripcion();
		oab.nombre = objBeneficiario.getNombre();

		if((objBeneficiario.getEdad())==1){
			oab.patrimonial = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 2){
			oab.ordinaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 3){
			oab.universitaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 4){
			oab.extraordinaria = objBeneficiario.getPorcentaje();
		}
		nombres.put(objBeneficiario.getNombre(),oab);
	}
}
}catch(Exception e){
e.printStackTrace();
}

	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

int total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
String mensaje = request.getParameter("mensaje");

Hashtable tipoMovimiento = null;
Hashtable parametrosEtiquetas = null;
if(plan.equals("3")||plan.equals("4")){
    parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
	tipoMovimiento = new Hashtable();
	tipoMovimiento.put("1","Aportación Patrimonial");
	tipoMovimiento.put("2","Aportación Ordinaria");
	tipoMovimiento.put("3","Aportación Universitaria");
	tipoMovimiento.put("4","Aportación Extraordinaria");
}

%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>BENEFICIARIOS POR TIPO DE APORTACION</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (!(nombres.isEmpty())) {%>
					<%if (mensaje != null) {%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}%>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH rowspan="2">NOMBRE</TH>
						<TH colspan="4">APORTACION </TH>
						<TH rowspan="2">PARENTESCO</TH>
						<TH rowspan="2">MODIFICAR</TH>
						<TH rowspan="2">ELIMINAR</TH>
					</TR>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH><%=(String)parametrosEtiquetas.get("1001")%></TH>
						<TH><%=(String)parametrosEtiquetas.get("1002")%></TH>
						<TH><%=(String)parametrosEtiquetas.get("1003")%></TH>
						<TH><%=(String)parametrosEtiquetas.get("1026")%></TH>
					</TR>
						<%Iterator a = nombres.entrySet().iterator();

						while(a.hasNext()) {
							Map.Entry e = (Map.Entry)a.next();
							ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)e.getValue();

							oabTotal.patrimonial += oab.patrimonial;
							oabTotal.ordinaria += oab.ordinaria;
							oabTotal.universitaria += oab.universitaria;
							oabTotal.extraordinaria += oab.extraordinaria;

							%>
							<TR BGCOLOR="#EAF4FF" class="lista">
								<TH ><%=oab.nombre%></TH>
								<TH><%=oab.patrimonial%>%</TH>
								<TH><%=oab.ordinaria%>%</TH>
								<TH><%=oab.universitaria%>%</TH>
								<TH><%=oab.extraordinaria%>%</TH>
								<TH><%=oab.descripcion%></TH>
								<TH><A HREF = "modificarBeneficiariosAportaciones.jsp?patrimonial=<%=oab.patrimonial%>&ordinaria=<%=oab.ordinaria%>&universitaria=<%=oab.universitaria%>&extraordinaria=<%=oab.extraordinaria%>&parentesco=<%=oab.descripcion%>&nombre=<%=oab.nombre%>&idParticipante=<%=idParticipante%>">
									Modificar
								</A></TH>
								<TH><A HREF = "confirmaEliminarBeneficiarioAportaciones.jsp?patrimonial=<%=oab.patrimonial%>&ordinaria=<%=oab.ordinaria%>&universitaria=<%=oab.universitaria%>&extraordinaria=<%=oab.extraordinaria%>&parentesco=<%=oab.descripcion%>&nombre=<%=oab.nombre%>&idParticipante=<%=idParticipante%>">
									Eliminar
								</A></TH>
							</TR>
							<%}%>
							<TR  class="lista">
								<TH >Total</TH>
								<TH><%=oabTotal.patrimonial%>%</TH>
								<TH><%=oabTotal.ordinaria%>%</TH>
								<TH><%=oabTotal.universitaria%>%</TH>
								<TH><%=oabTotal.extraordinaria%>%</TH>
								<TH>&nbsp;</TH>
							</TR>
							<%} else { //fin del if		%>
							Este participante no tiene Beneficiarios de Aportaciones
							<%}	%>
							<tr>
								<table>
									<TR><TD align="center">
										<A HREF="agregarBeneficiarioAportaciones.jsp?idParticipante=<%= idParticipante %>">
											<img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
										</A>
									</TD>
									<TD ALIGN="RIGHT">
										<A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
									</TD>
									</TR>
								</table>
							</tr>
				</TABLE>
				</CENTER>
				<BR>
</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
