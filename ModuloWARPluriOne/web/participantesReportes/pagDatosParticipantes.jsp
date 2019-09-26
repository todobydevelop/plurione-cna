<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

    if(objUsuario != null){

        ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }
        
        
        String plan ="";
        if((String)session.getAttribute("plan") != null){
            plan=(String)session.getAttribute("plan");
        }else{
            plan=(String)request.getParameter("plan");
        }
        
        Vector listaParticipantes   = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerParticipantesActDeUnGrupo(objGrupo.getIdGrupo(), plan);
        ResourceBundle texto        = ResourceBundle.getBundle("sis.pro.rutas");
        String dirInterno           = texto.getString("dirInterno");
                
        sis.ejb.EjbParametrosRemote eparametrosr    = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        sis.ejb.EjbMovimientosRemote emr            = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbGruposRemote egr                 = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
       
        Hashtable parametros    = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        
       

        Hashtable nombresImagenes       = eparametrosr.obtenerNombresImagenes();
        String parametroMaxAPrestar     = (String)parametros.get("40"); //También sirve para ver el tipo de calculadora
        String parametroEmpresaJabil    = (String)parametros.get("212");
        String tipoArchivoAportacion    = (String)parametros.get("59");

        String etiquetaPatrimonial      = "Patrimonial";
        String etiquetaOrdinaria        = "Ordinaria";
        String etiquetaUniversitaria    = "Universitaria";
        String etiquetaExtraordinaria   = "Extraordinaria";

        if((parametroEmpresaJabil.equals("Si"))){ //Empresa tipo Jabil
            Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

            if((parametrosEtiquetas.get("1001"))!=null){
                etiquetaPatrimonial = (String)parametrosEtiquetas.get("1001");
            }
            if((parametrosEtiquetas.get("1002"))!=null){
                etiquetaOrdinaria = (String)parametrosEtiquetas.get("1002");
            }
            if((parametrosEtiquetas.get("1003"))!=null){
                etiquetaUniversitaria = (String)parametrosEtiquetas.get("1003");
            }
            if((parametrosEtiquetas.get("1026"))!=null){
                etiquetaExtraordinaria = (String)parametrosEtiquetas.get("1026");
            }
        } 
        String region = "";
        String sucursal = "";
        String tipoNomina = "";
        
        Hashtable codigos       = new Hashtable();
        
        String segmentosS = "";
        int numeroSegmentosS = 0;

        if(!parametros.get("93").equals("No")){
            segmentosS = (String)parametros.get("93");
            for(int g=0; g<segmentosS.length(); g++){
                if(segmentosS.charAt(g) == '1'){
                    numeroSegmentosS++;
                }
            }
        }
        
        String fechaDeIngresoVal = "";
        String salarioMensualVal = "";
        String salarioNetoQuincenalVal = "";
        String porcentajePensionadaVal = "";
        
    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"estatusParticipantes.xls\"");
    }else{
	response.setContentType("text/html");
    }
        
%>
<%if(request.getParameter("descarga") == null){%>
<link rel="stylesheet" href="../general.css">
<%}%>
<script src="../popcalendar.js" ></script>
<title>Datos de Participantes</title>
<BR>
<BR>
<CENTER>
    <TABLE width="80%" BGCOLOR="#0089CF">
        <tr>
                        <%if(request.getParameter("descarga") == null){%>
                        <TD rowspan="3" BGCOLOR="#FFFFFF" CLASS="lista" align="center"><IMG SRC="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" WIDTH="80" HEIGHT="40" BORDER=0 ALT=""></TD>
			<%}else{%>
                        <TD rowspan="3" BGCOLOR="#FFFFFF" CLASS="lista" align="center"></TD>
                        <%}%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Empresa: </TD>
			<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objGrupo.getNombre() %></TD>
		</tr>
    </TABLE>
</CENTER>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">   
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PARTICIPANTES - <%=objGrupo.getNombre() %></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">ID</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">RFC</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Login</TD>                        
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Password</TD>
                                <%if(parametroMaxAPrestar.equals("7") || parametroMaxAPrestar.equals("11") ){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Máximo a prestar</TD>
				<%}%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Region</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Sucursal</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de nomina</TD>
                                <%if(parametroMaxAPrestar.equals("9")){ // Límite calculadora por descuentos mensuales%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de Ingreso</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportación Ordinaria</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Capital</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Interés</TD>
                                <%} else if(parametroMaxAPrestar.equals("10")){ // Calculadora E|Y%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de Ingreso</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Salario Mensual</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Capacidad de Descuento</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Porcentaje de Descuento Pensionada</TD>
                                <%}%>
                                <%if(parametroEmpresaJabil.equals("Si")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaPatrimonial%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaOrdinaria%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaUniversitaria%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaExtraordinaria%></TD>
                                <%}%>
                                <%if(((String)parametros.get("248")).equals("Si")){
                                    if(tipoArchivoAportacion.equals("3")){
                                    %>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaPatrimonial%></TD>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaOrdinaria%></TD>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaUniversitaria%></TD>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento <%=etiquetaExtraordinaria%></TD>
                                    <%}else{%>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento Empleado</TD>
                                    <%}%>
                                <%}%>
                                <%if(parametroMaxAPrestar.equals("11")){ // Descuentos Ordinarios%>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de Ingreso</TD>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Salario Mensual</TD>
                                <%}%>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Cuenta CLABE</TD>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aguinaldo</TD>
			</TR><%
                        sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
			Hashtable lista = epr.traeDatClasificacionParticipante(objGrupo);
                        Hashtable informacionParticipantes =  epr.traeInformacionParticipantePorGrupo(objGrupo.getIdGrupo());
			for(int i=0;i<listaParticipantes.size();i++){
				ObjParticipante op = (ObjParticipante)listaParticipantes.elementAt(i);
                                String maxAPrestarCadena = (String)informacionParticipantes.get(op.getIdParticipante()+",1");
                                double maxAPrestar = maxAPrestarCadena==null?0.0:Double.parseDouble(maxAPrestarCadena);
                              
                                %>                               
                                <tr>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i+1 %></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>                                  
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                    <%if(parametroMaxAPrestar.equals("7") || parametroMaxAPrestar.equals("11")){%>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(maxAPrestar)%></TD>                                   
                                    <%}
                                    String FILA_TD="<TD BGCOLOR='#C9E0ED' CLASS='lista' align='center'></TD>";
                                    DatClasificacionParticipante datClasificacionParticipante = null;
                                    if(((DatClasificacionParticipante)lista.get(""+op.getIdParticipante())) != null){
                                            datClasificacionParticipante=((DatClasificacionParticipante)lista.get(""+op.getIdParticipante()));
                                    }

                                    if(datClasificacionParticipante!=null){//si el objeto no es nulo
                                        
                                        region = "";
                                        sucursal = "";
                                        tipoNomina = "";
                                    
                                        %>
                                        
                                        
                                        <%if(!((String)parametros.get("93")).equals("No")){
                                                //Clasificacion
                                                ObjSaldosMovimientosFA osmfaST = new ObjSaldosMovimientosFA();
                                                osmfaST = new sis.neg.NegReporteFiniquito().obtenerInformacionClasificacion(parametros, objGrupo.getIdGrupo(), plan, op.getIdParticipante(), emr);
                        
                                                if(((String)parametros.get("185")).equals("Si")){
                                                    codigos = egr.obtenerEtiquetasDeCodigo("",objGrupo.getIdGrupo(),numeroSegmentosS, osmfaST);
                                                    osmfaST = (ObjSaldosMovimientosFA)codigos.get("osmfaFinal");
                                                }
                                                
                                                
                                                if(osmfaST.region!=null){
                                                    region = osmfaST.getRegion();
                                                }else{
                                                    region = "-";
                                                }
                                                
                                                if(osmfaST.sucursal!=null){
                                                    sucursal = osmfaST.getSucursal();
                                                }else{
                                                    sucursal = "-";
                                                }
                                                
                                                if(osmfaST.nomina!=null){
                                                    tipoNomina = osmfaST.getNomina();
                                                }else{
                                                    tipoNomina = "-";
                                                }

                                            }else{
                                                if(datClasificacionParticipante.getRegion()!=null){
                                                    region = datClasificacionParticipante.getRegion();
                                                }
                                                if(datClasificacionParticipante.getSucursal()!=null){
                                                    sucursal = datClasificacionParticipante.getSucursal();
                                                }
                                                if(datClasificacionParticipante.getTipoNomina()!=0){
                                                    tipoNomina = "" +datClasificacionParticipante.getTipoNomina();
                                                }
                                            }
                                        
                                        out.print("<TD BGCOLOR='#C9E0ED' CLASS='lista' align='center'>"+region+"</Td>");
                                        out.print("<TD BGCOLOR='#C9E0ED' CLASS='lista' align='center'>"+sucursal+"</Td>");
                                        out.print("<TD BGCOLOR='#C9E0ED' CLASS='lista' align='center'>"+tipoNomina+"</Td>");
                                        %>

                                        <%

					

				}else{
					for(int td=1;td<=6;td++){
					out.print(FILA_TD);
					}
				}
				%>
                            <%if(parametroMaxAPrestar.equals("9")){ // Límite calculadora por descuentos mensuales
                                String fechaIngreso = (String)informacionParticipantes.get(op.getIdParticipante()+",47");
                                String aportacionOrdinaria = (String)informacionParticipantes.get(op.getIdParticipante()+",59");
                                String pagoCapital = (String)informacionParticipantes.get(op.getIdParticipante()+",60");
                                String pagoInteres = (String)informacionParticipantes.get(op.getIdParticipante()+",61");
                            %>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>                                                   
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=aportacionOrdinaria==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(aportacionOrdinaria))%></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=pagoCapital==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(pagoCapital))%></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=pagoInteres==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(pagoInteres))%></TD>
                            <%} else if(parametroMaxAPrestar.equals("10")){ // Calculadora E|Y      56: Salario Mensual, 57: Salario Neto Sueldo Quincenal, 58: Porcentaje de Descuento Pensionada
                                String fechaIngreso = (String)informacionParticipantes.get(op.getIdParticipante()+",47");
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                String salarioNetoQuincenal = (String)informacionParticipantes.get(op.getIdParticipante()+",57");
                                String porcentajePensionada = (String)informacionParticipantes.get(op.getIdParticipante()+",58");
                            %>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>                                                   
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":salarioMensual%></TD>                            
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioNetoQuincenal==null?"":salarioNetoQuincenal%></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=porcentajePensionada==null?"":porcentajePensionada%></TD>
                            <%}%>
                            <%if(parametroEmpresaJabil.equals("Si")){
                                String descuentoApo1 = (String)informacionParticipantes.get(op.getIdParticipante()+",48");
                                String descuentoApo2 = (String)informacionParticipantes.get(op.getIdParticipante()+",49");
                                String descuentoApo3 = (String)informacionParticipantes.get(op.getIdParticipante()+",50");
                                String descuentoApo4 = (String)informacionParticipantes.get(op.getIdParticipante()+",51");
                            %>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo1==null?"":descuentoApo1%></TD>                          
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo2==null?"":descuentoApo2%></TD>                           
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo3==null?"":descuentoApo3%></TD>                           
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo4==null?"":descuentoApo4%></TD>   
                         
                            <%}%>
                            <%if(((String)parametros.get("248")).equals("Si")){
                                    if(tipoArchivoAportacion.equals("3")){
                                        String descuentoApo1 = (String)informacionParticipantes.get(op.getIdParticipante()+",48");
                                        String descuentoApo2 = (String)informacionParticipantes.get(op.getIdParticipante()+",49");
                                        String descuentoApo3 = (String)informacionParticipantes.get(op.getIdParticipante()+",50");
                                        String descuentoApo4 = (String)informacionParticipantes.get(op.getIdParticipante()+",51");
                                    %>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo1==null?"-":sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(descuentoApo1))%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo2==null?"-":sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(descuentoApo2))%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo3==null?"-":sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(descuentoApo3))%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo4==null?"-":sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(descuentoApo4))%></TD>
                                    <%}else{
                                        String descuentoApo2 = (String)informacionParticipantes.get(op.getIdParticipante()+",49");
                                    %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descuentoApo2==null?"-":sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(descuentoApo2))%></TD>
                                    <%}%>
                            <%}%>          
                            <%if(parametroMaxAPrestar.equals("11")){ // Descuentos Ordinarios
                                String fechaIngreso = (String)informacionParticipantes.get(op.getIdParticipante()+",47");
                                //Luis agregó esto, pero... porqué?
                                //String fechaIngreso = HerramientasFecha.convierteLongACadenaCorta(op.getFechaIngreso()); // String.valueOf( (op.getFechaIngreso()));

                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                            %>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                            <%}%>
                           
                            
                            
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getEtiquetaClabe()%></TD>  
                             <%
                            String aguinaldoParticiante = (String) informacionParticipantes.get(op.getIdParticipante() + ",62"); 
                      if (aguinaldoParticiante != null) {
 
                            %>
                             <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">$<%=aguinaldoParticiante%></TD> 
                   <%} else{%>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">-</TD> 
                     <%}%>
			</tr>
			<%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>