<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.ejb.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
        
    if(objUsuario != null){
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }

    Vector clientesA = new Vector();
    if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
        clientesA =  new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION,objGrupo.getIdGrupo());
    }else{
        clientesA =  new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());
    }

    String plan ="";
    if((String)session.getAttribute("plan") != null){
        plan=(String)session.getAttribute("plan");
    }else{
        plan=(String)request.getParameter("plan");
    }

    int idGrupo = objGrupo.getIdGrupo();
    Vector listaParticipantes = new Vector();
    if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
        listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerParticipantesActDeUnGrupoSeg(idGrupo, plan,(String)session.getAttribute("PatronClasificacion"));
    }else{
        listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerParticipantesActDeUnGrupo(idGrupo, plan);
    }
    
    ResourceBundle texto 	= ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb 			= texto.getString("dirWeb");
    String dirInterno 			= texto.getString("dirInterno");

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
    sis.ejb.EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    Hashtable parametros    = ejbParametros.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        
    EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    String parametroEmpresaJabil = (String)parametros.get("212");

    String etiquetaPatrimonial = "Patrimonial";
    String etiquetaOrdinaria = "Ordinaria";
    String etiquetaUniversitaria = "Universitaria";
    String etiquetaExtraordinaria = "Extraordinaria";

    if((parametroEmpresaJabil.equals("Si"))){ //Empresa tipo Jabil
        Hashtable parametrosEtiquetas = ejbParametros.obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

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
        
    String tipoArchivoAportacion    = (String)parametros.get("59");
    String parametroMaxAPrestar     = (String)parametros.get("40"); //También sirve para ver el tipo de calculadora
    Hashtable informacionParticipantes =  epr.traeInformacionParticipantePorGrupo(objGrupo.getIdGrupo());
    
    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"datosParticipantes.xls\"");
    }else{
	response.setContentType("text/html");
    }
%>
<%if(request.getParameter("descarga")==null){%>
<link rel="stylesheet" href="../general.css">
<%}%>
<script src="../popcalendar.js" ></script>
<title>Reporte informacion Participantes</title>
<%if(request.getParameter("descarga")==null){%>
<table width="100%">
    <TR>
        <TD>
            <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
        </TD>
    </TR>
    <TR>
        <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
    </TR>
</table>
<%}%>
<CENTER>
<TABLE width="90%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PARTICIPANTES - <%=objGrupo.getNombre() %></B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="95%">
                    <TR>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">RFC</TD>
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
                                    <%if(parametroMaxAPrestar.equals("11")){ // Descuentos Ordinarios%>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de Ingreso</TD>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Salario Mensual</TD>
                                    <%}%>  
                                    
                                    
                                <%}%>
                                
                    </TR>
                    <%
                    if (parametros.get("185").equals("No")){ //Si NO se usa Clasificacion por Códigos
                        for(int i=0;i<listaParticipantes.size();i++){
                        ObjParticipante op = (ObjParticipante)listaParticipantes.elementAt(i);%>
			<tr>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                        
			</tr>
                        <%}
                    
                    }else if(parametros.get("185").equals("Si")){ //Si se usa la Clasificacion por Códigos
                        EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
                        Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
                        ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
                        ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
                        ObjTipoClasificacion objTipoClasificacion3 = (ObjTipoClasificacion)htTipoClasificacion.get("3");
                        ObjTipoClasificacion objTipoClasificacion4 = (ObjTipoClasificacion)htTipoClasificacion.get("4");
                        ObjTipoClasificacion objTipoClasificacion5 = (ObjTipoClasificacion)htTipoClasificacion.get("5");
                        ObjTipoClasificacion objTipoClasificacion6 = (ObjTipoClasificacion)htTipoClasificacion.get("6");
                        Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);
                        
                        String codigo1="", codigo2="", codigo3="", codigo4="", codigo5="", codigo6="";
                        
                        //System.out.println("nivelUno.size():"+nivelUno.size());
                        for(int i1=0;i1<nivelUno.size();i1++){
                            ObjClasificacion oc1 = new ObjClasificacion();
                            oc1 = (ObjClasificacion) (nivelUno.elementAt(i1));
                            codigo1 = oc1.getCodigo()+".0.0.0.0.0.";
                            %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%></td></tr><%
                            Vector listaParticipantesNivel2 = new Vector();
                            for(int j1=0;j1<listaParticipantes.size();j1++){
                                ObjParticipante op = (ObjParticipante)listaParticipantes.elementAt(j1);
                                //System.out.println(codigo1+" - "+op.getPasswordOriginal());
                                if (codigo1.equals(op.getPasswordOriginal())){%>
                                    <tr>
                                        
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                    </tr>
                                    <%
                                }else{
                                    listaParticipantesNivel2.add(op);
                                }
                            }
                            Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), oc1.getId());
                            if (nivelDos.size()>0){
                                //System.out.println("nivelDos.size():"+nivelDos.size());
                                for(int i2=0;i2<nivelDos.size();i2++){
                                    ObjClasificacion oc2 = new ObjClasificacion();
                                    oc2 = (ObjClasificacion) (nivelDos.elementAt(i2));
                                    codigo2 = oc1.getCodigo()+"."+oc2.getCodigo()+".0.0.0.0.";
                                    %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%></td></tr><%
                                    Vector listaParticipantesNivel3 = new Vector();
                                    for(int j2=0;j2<listaParticipantesNivel2.size();j2++){
                                        ObjParticipante op = (ObjParticipante)listaParticipantesNivel2.elementAt(j2);
                                        //System.out.println(codigo2+" - "+op.getPasswordOriginal());
                                        if (codigo2.equals(op.getPasswordOriginal())){%>
                                            <tr>
                                                
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                        
                                            </tr>
                                            <%
                                        }else{
                                            listaParticipantesNivel3.add(op);
                                        }
                                    }
                                    Vector nivelTres = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion3.getId(), oc2.getId());
                                    if (nivelTres.size()>0){
                                        //System.out.println("nivelTres.size():"+nivelTres.size());
                                        for(int i3=0;i3<nivelTres.size();i3++){
                                            ObjClasificacion oc3 = new ObjClasificacion();
                                            oc3 = (ObjClasificacion) (nivelTres.elementAt(i3));
                                            codigo3 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+".0.0.0.";
                                            %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%></td></tr><%
                                            Vector listaParticipantesNivel4 = new Vector();
                                            for(int j3=0;j3<listaParticipantesNivel3.size();j3++){
                                                ObjParticipante op = (ObjParticipante)listaParticipantesNivel3.elementAt(j3);
                                                //System.out.println(codigo3+" - "+op.getPasswordOriginal());
                                                if (codigo3.equals(op.getPasswordOriginal())){%>
                                                    <tr>
                                                        
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                        
                                                    </tr>
                                                    <%
                                                }else{
                                                    listaParticipantesNivel4.add(op);
                                                }
                                            }
                                            Vector nivelCuatro = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion4.getId(), oc3.getId());
                                            if (nivelCuatro.size()>0){
                                                //System.out.println("nivelCuatro.size():"+nivelCuatro.size());
                                                for(int i4=0;i4<nivelCuatro.size();i4++){
                                                    ObjClasificacion oc4 = new ObjClasificacion();
                                                    oc4 = (ObjClasificacion) (nivelCuatro.elementAt(i4));
                                                    codigo4 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+"."+oc4.getCodigo()+".0.0.";
                                                    %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%>>> Segmento <%=oc4.getIdTipoClasificacion()%>: <%=oc4.getDescripcion()%></td></tr><%
                                                    Vector listaParticipantesNivel5 = new Vector();
                                                    for(int j4=0;j4<listaParticipantesNivel4.size();j4++){
                                                        ObjParticipante op = (ObjParticipante)listaParticipantesNivel4.elementAt(j4);
                                                        //System.out.println(codigo4+" - "+op.getPasswordOriginal());
                                                        if (codigo4.equals(op.getPasswordOriginal())){%>
                                                            <tr>
                                                                
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                        
                                                            </tr>
                                                            <%
                                                        }else{
                                                            listaParticipantesNivel5.add(op);
                                                        }
                                                    }
                                                    Vector nivelCinco = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion5.getId(), oc4.getId());
                                                    if (nivelCinco.size()>0){
                                                        //System.out.println("nivelCinco.size():"+nivelCinco.size());
                                                        for(int i5=0;i5<nivelCinco.size();i5++){
                                                            ObjClasificacion oc5 = new ObjClasificacion();
                                                            oc5 = (ObjClasificacion) (nivelCinco.elementAt(i5));
                                                            codigo5 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+"."+oc4.getCodigo()+"."+oc5.getCodigo()+".0.";
                                                            %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%>>> Segmento <%=oc4.getIdTipoClasificacion()%>: <%=oc4.getDescripcion()%>>> Segmento <%=oc5.getIdTipoClasificacion()%>: <%=oc5.getDescripcion()%></td></tr><%
                                                            Vector listaParticipantesNivel6 = new Vector();
                                                            for(int j5=0;j5<listaParticipantesNivel5.size();j5++){
                                                                ObjParticipante op = (ObjParticipante)listaParticipantesNivel5.elementAt(j5);
                                                                //System.out.println(codigo5+" - "+op.getPasswordOriginal());
                                                                if (codigo5.equals(op.getPasswordOriginal())){%>
                                                                    <tr>
                                                                        
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                        
                                                                    </tr>
                                                                    <%
                                                                }else{
                                                                    listaParticipantesNivel6.add(op);
                                                                }
                                                            }
                                                            Vector nivelSeis = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion6.getId(), oc5.getId());
                                                            if (nivelSeis.size()>0){
                                                                //System.out.println("nivelSeis.size():"+nivelSeis.size());
                                                                for(int i6=0;i6<nivelSeis.size();i6++){
                                                                    ObjClasificacion oc6 = new ObjClasificacion();
                                                                    oc6 = (ObjClasificacion) (nivelSeis.elementAt(i6));
                                                                    codigo6 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+"."+oc4.getCodigo()+"."+oc5.getCodigo()+"."+oc6.getCodigo()+".";
                                                                    %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%>>> Segmento <%=oc4.getIdTipoClasificacion()%>: <%=oc4.getDescripcion()%>>> Segmento <%=oc5.getIdTipoClasificacion()%>: <%=oc5.getDescripcion()%>>> Segmento <%=oc6.getIdTipoClasificacion()%>: <%=oc6.getDescripcion()%></td></tr><%
                                                                    for(int j6=0;j6<listaParticipantesNivel6.size();j6++){
                                                                        ObjParticipante op = (ObjParticipante)listaParticipantesNivel6.elementAt(j6);
                                                                        //System.out.println(codigo6+" - "+op.getPasswordOriginal());
                                                                        if (codigo6.equals(op.getPasswordOriginal())){%>
                                                                            <tr>
                                                                                
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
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
                                String salarioMensual = (String)informacionParticipantes.get(op.getIdParticipante()+",56");
                                %>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaIngreso==null?"":fechaIngreso%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=salarioMensual==null?"":""+sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(salarioMensual))%></TD>
                                <%}%>
                                        
                                                                            </tr>
                                                                            <%
                                                                        }
                                                                    }
                                                                }
                                                            } //Termina nivelSeis
                                                        }
                                                    } //Termina nivelCinco
                                                }
                                            } //Termina nivelCuatro
                                        }
                                    } //Termina nivelTres
                                }
                            } //Termina nivelDos
                        } //Termina nivelUno
                        %>
                    <%}%>
                </TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>