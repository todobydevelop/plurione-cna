<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.ejb.*,java.util.*" session="true"%>
<%
    String plan = request.getParameter("plan");
    String idParticipante = request.getParameter("idParticipante");
    int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
    int count = 0;

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");
%>
<link rel="stylesheet" href="../general.css">
<title>Reporte de Informaci&oacute;n de Aportaciones Universitarias</title>
<TABLE width="100%" height="1">
    <TR>
        <TD><IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38"></TD>
    </TR>
    <TR>
        <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
        <BR>
        <CENTER>
        <TABLE BORDER="0" CELLSPACING="0" CELLPADDING="0" WIDTH="90%">
            <TR><TD>
                <table>
                    <TD BGCOLOR="#4675BB" CLASS="Subseccion" align="left">Clave</TD>
                    <TD BGCOLOR="#4675BB" CLASS="Subseccion" align="left">Nombre del Participante</TD>
                </table>
            </TD></TR>
            <%
            EjbParametrosCuentasRemote ejbParametrosCuentasRemote = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
            EjbCuentasRemote ejbCuentasRemote = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
            EjbSegurosRemote ejbSegurosRemote = new sis.ejb.AccesoEJB().inicializaEjbSeguros();
            EjbBeneficiariosRemote ejbBeneficiarios = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
            EjbParametrosRemote ejbParametrosRemote = new sis.ejb.AccesoEJB().inicializaEjbParametros();
            
            ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaObjParticipantePorId(idParticipante, idGrupo, plan);
            %>
            <TR><TD>
            <table bgcolor="#B0C2DC" width="100%" border="0" cellpadding="0" cellspacing="0">
                <TR>
                    <TD style="width: 35px">
                        <A CLASS="texto"><%=objParticipante.getClave()%></A>
                    </TD>
                    <TD align="left">
                        <A CLASS="texto"><%=objParticipante.getNombre()%></A>
                    </TD>
                </TR>
                <%
                Vector listaObjPCPersonasDesignadas = ejbParametrosCuentasRemote.traerParametrosDeCuenta(objParticipante.getIdParticipante(), plan, "Beneficiario");
                Vector listaBeneficiariosPersonasDesignadas = new Vector();
                for (int j1 = 0; j1 < listaObjPCPersonasDesignadas.size(); j1++) {
                    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPCPersonasDesignadas.get(j1)).getValor());
                    ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);
                    listaBeneficiariosPersonasDesignadas.add(objBeneficiario);
                }
                int totalPersonasDesignadas = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
                if (listaBeneficiariosPersonasDesignadas.size() > 0) {
                    count++;
                %>
                <TR>
                    <TD>&nbsp;</TD>
                    <TD style="font: italic; font-size: x-small; font-weight: bold">Personas Designadas</TD>
                </TR>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
                    <TD style="font-size: x-small; font-weight: bold" valign="bottom">Total:</TD>
                    <TD>
                    <table width="100%" border="0" cellpadding="0" cellspacing="0">
                    <TR BGCOLOR="#4675BB" CLASS="Subseccion">
                        <TH>NOMBRE</TH>
                        <TH>PARENTESCO</TH>
                        <TH>EDAD</TH>
                        <TH>OBJETIVO</TH>
                        <TH>AHORRO MENSUAL</TH>
                    </TR>
                    <%
                    for (int j2 = 0; j2 < listaBeneficiariosPersonasDesignadas.size(); j2++) {
                        ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiariosPersonasDesignadas.get(j2);
                        totalPersonasDesignadas += objBeneficiario.getPorcentaje();
                    %>
                        <TR>
                            <TD class="texto">
                                <%= objBeneficiario.getNombre() %>
                            </TD>
                            <TD class="texto">
                                <%= objBeneficiario.getDescripcion() %>
                            </TD>
                            <TD align="right" class="texto">
                                <%= ((int)((( new Date().getTime() -objBeneficiario.getFechaNacimiento())/(1000 * 60 * 60 * 24))/365))%>
                            </TD>
                            <%
                            boolean value=true;
                            try{
                                sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(objBeneficiario.getObjetivo()));
                            }catch (NumberFormatException e){
                                //e.printStackTrace();
                                value = false;
                            }
                            if (value){
                            %>
                                <TD align="right" class="texto"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(objBeneficiario.getObjetivo()))%></TD>
                            <%}else{%>
                                <TD align="right" class="texto" style="color: red; font-weight: bold">Error en valor '<%=objBeneficiario.getObjetivo()%>',<br>debe ser numérico.</TD>
                            <%}%>
                            <TD align="right" class="texto">
                                <%=sis.neg.HerramientasFormato.formatoNumero(objBeneficiario.getPorcentaje())%>
                            </TD>
                        </TR>
                    <%}%>
                    <TR>
                        <TD align="right" class="texto" colspan="5"><%=sis.neg.HerramientasFormato.formatoNumero(totalPersonasDesignadas)%></TD>
                    </TR>
                    </table>
                    </TD>
                </TR>
                <%}%>
                <%
                Vector listaObjPCBeneficiariosSeguros = ejbParametrosCuentasRemote.traerParametrosDeCuenta(objParticipante.getIdParticipante(), plan, "Seguro");
                Vector listaBeneficiariosSeguros = new Vector();
                for (int j1 = 0; j1 < listaObjPCBeneficiariosSeguros.size(); j1++) {
                    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPCBeneficiariosSeguros.get(j1)).getValor());
                    ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);
                    listaBeneficiariosSeguros.add(objBeneficiario);
                }
                int totalPersonasBeneficiariosSeguros = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
                if (listaBeneficiariosSeguros.size() > 0) {
                    count++;
                %>
                <TR>
                    <TD>&nbsp;</TD>
                    <TD style="font: italic; font-size: x-small; font-weight: bold">Beneficiarios Seguro de Vida</TD>
                </TR>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
                    <TD style="font-size: x-small; font-weight: bold" valign="bottom">Total:</TD>
                    <TD>
                    <table width="100%" border="0" cellpadding="0" cellspacing="0">
                        <TR BGCOLOR="#4675BB" CLASS="Subseccion">
                            <TH>NOMBRE</TH>
                            <TH>PARENTESCO</TH>
                            <TH>PORCENTAJE</TH>
                        </TR>
                        <%
                        for (int j2 = 0; j2 < listaBeneficiariosSeguros.size(); j2++) {
                            ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiariosSeguros.get(j2);
                            totalPersonasBeneficiariosSeguros += objBeneficiario.getPorcentaje();
                        %>
                            <TR>
                                <TD class="texto">
                                    <%= objBeneficiario.getNombre() %>
                                </TD>
                                <TD class="texto">
                                    <%= objBeneficiario.getDescripcion() %>
                                </TD>
                                <TD class="texto" align="right">
                                    <%=objBeneficiario.getPorcentaje() %>%
                                </TD>
                            </TR>
                        <%}%>
                        <TR>
                            <TD align="right" class="texto" colspan="3"><%=totalPersonasBeneficiariosSeguros%>%</TD>
                        </TR>
                    </table>
                    </TD>
                </TR>
                <%}%>
                <%
                Map nombres = new TreeMap();
                ObjAportacionesBeneficiario oabTotal = new ObjAportacionesBeneficiario();
                Vector listaObjPC = ejbParametrosCuentasRemote.traerParametrosDeCuenta(objParticipante.getIdParticipante(), plan, "Aportacion");
                boolean existe = false;
                try{
                    for (int j1 = 0; j1 < listaObjPC.size(); j1++) {
                        int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j1)).getValor());
                        ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);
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
                    //e.printStackTrace();
                }

                Hashtable tipoMovimiento = null;
                Hashtable parametrosEtiquetas = null;
                if(plan.equals("3")||plan.equals("4")){
                    parametrosEtiquetas = ejbParametrosRemote.obtenerParametrosEtiquetas(idGrupo);
                    tipoMovimiento = new Hashtable();
                    tipoMovimiento.put("1","Aportación Patrimonial");
                    tipoMovimiento.put("2","Aportación Ordinaria");
                    tipoMovimiento.put("3","Aportación Universitaria");
                    tipoMovimiento.put("4","Aportación Extraordinaria");
                }
                if (!(nombres.isEmpty())) {
                    count++;
                %>
                <TR>
                    <TD>&nbsp;</TD>
                    <TD style="font: italic; font-size: x-small; font-weight: bold">Beneficiarios por Tipo de Aportaci&oacute;n</TD>
                </TR>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
                    <TD style="font-size: x-small; font-weight: bold" valign="bottom">Total:</TD>
                    <TD>
                    <table width="100%" border="0" cellpadding="0" cellspacing="0">
                        <TR BGCOLOR="#4675BB" CLASS="Subseccion">
                            <TH rowspan="2">NOMBRE</TH>
                            <TH colspan="4">APORTACION </TH>
                            <TH rowspan="2">PARENTESCO</TH>
                        </TR>
                        <TR BGCOLOR="#4675BB" CLASS="Subseccion">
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
                            <TR class="texto">
                                <TD><%=oab.nombre%></TD>
                                <TD><%=oab.patrimonial%>%</TD>
                                <TD><%=oab.ordinaria%>%</TD>
                                <TD><%=oab.universitaria%>%</TD>
                                <TD><%=oab.extraordinaria%>%</TD>
                                <TD><%=oab.descripcion%></TD>
                            </TR>
                        <%}%>
                        <TR class="texto">
                            <TD>&nbsp;</TD>
                            <TD><%=oabTotal.patrimonial%>%</TD>
                            <TD><%=oabTotal.ordinaria%>%</TD>
                            <TD><%=oabTotal.universitaria%>%</TD>
                            <TD><%=oabTotal.extraordinaria%>%</TD>
                            <TD>&nbsp;</TD>
                        </TR>
                    </table>
                    </TD>
                </TR>
                <%}%>
                <%
                int idCuenta = ejbCuentasRemote.obtieneIdCuenta(objParticipante.getIdParticipante(), plan);
                Vector listaSeguros = ejbSegurosRemote.traerSeguros(idCuenta);
                if (listaSeguros.size() > 0) {
                    count++;
                %>
                <TR>
                    <TD>&nbsp;</TD>
                    <TD  style="font: italic; font-size: x-small; font-weight: bold">Seguros Participante</TD>
                </TR>
                <TR>
                    <TD colspan="3">&nbsp;</TD>
                    <TD>
                    <table width="100%" border="0" cellpadding="0" cellspacing="0">
                        <TR BGCOLOR="#4675BB" CLASS="Subseccion">
                            <TH>DESCRIPCION</TH>
                            <TH>FORMA DE PAGO</TH>
                            <TH>MONTO</TH>
                            <TH>NUMERO DE POLIZA</TH>
                            <TH>ASEGURADORA</TH>
                            <TH>INICIO VIGENCIA</TH>
                            <TH>FIN VIGENCIA</TH>
                        </TR>
                        <%
                        for (int j1 = 0; j1 < listaSeguros.size(); j1++) {
                            ObjSeguro objSeguro = (ObjSeguro) listaSeguros.get(j1);
                        %>
                            <TR>
                                <TD class="texto">
                                    <%= objSeguro.getMecanica() %>
                                </TD>
                                <TD class="texto">
                                <% String formaDePago = "";
                                    if(objSeguro.getFormaPago()!=null){
                                        if((objSeguro.getFormaPago()).equals("1")){
                                            formaDePago = "Mensual";
                                        }else if((objSeguro.getFormaPago()).equals("2")){
                                            formaDePago = "Anual";
                                        }
                                    }
                                %>
                                    <%=formaDePago%>
                                </TD>
                                <TD align="center" class="texto">
                                    <%= sis.neg.HerramientasFormato.formatoNumero(objSeguro.getMonto()) %>
                                </TD>
                                <TD align="center" class="texto">
                                    <%= objSeguro.getNumeroPoliza() %>
                                </TD>
                                <TD align="center" class="texto">
                                    <%= objSeguro.getAseguradora() %>
                                </TD>
                                <TD align="center" class="texto">
                                    <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getInicioVigencia())%>
                                </TD>
                                <TD align="center" class="texto">
                                    <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getFinVigemcia())%>
                                </TD>
                            </TR>
                        <%}%>
                    </table>
                    </TD>
                </TR>
                <%}%>
            </table>
            </TD></TR>
            <%if (count==0){%>
                <TR><TD>&nbsp;</TD></TR>
                <TR><TD style="font-size: small; font-weight: bold; color: red;" valign="bottom">No se tiene información registrada.</TD></TR>
            <%}%>
        </TABLE>
        </CENTER>
        <BR>
        </TD>
</TABLE>