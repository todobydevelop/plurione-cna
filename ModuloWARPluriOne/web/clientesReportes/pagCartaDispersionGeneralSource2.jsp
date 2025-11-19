<%@ page language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
        <title>CARTA DISPERSION FONDO AHORRO CARGO AL CONTRATO</title>
        <style type="text/css">
            .datosTabla { font-size:12px; }
        </style>
    </head>
    <body>
<%
    long t0 = System.currentTimeMillis();
    ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
    response.setContentType("application/word");
    response.setHeader("Content-Disposition", "attachment; filename=\"dispersionCargo.doc\"");

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"), url.length());
    url.delete(url.lastIndexOf("/"), url.length());
    String imagenesurl = url + "/imagenes/";
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
    ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb = texto.getString("dirWeb");
    String dirInterno = texto.getString("dirInterno");
    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();

    String listaNombre[] = request.getParameterValues("nombre");

    if(listaNombre == null){
        listaNombre = (String[]) session.getAttribute("listaNombre");
    }

    String folio = request.getParameter("folio");
    String contrasenia = request.getParameter("contrasenia");
    String tipo = request.getParameter("tipo");

    ArrayList arrayNombre = new ArrayList();
    String numContrato = (String) parametros.get("7");
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    Double acumulado = (Double) session.getAttribute("Acumulado");
    double total = 0;

    if(null != request.getParameter("monto")){
        acumulado = Double.valueOf(request.getParameter("monto"));
    }

    double comision = 0;
    if(((String) parametros.get("146")).equals("Si")){
        comision = (Double.parseDouble((String) parametros.get("147")));
    }

    long t1 = System.currentTimeMillis();
    System.out.println("pagCartaDispercionGeneralSource2.jsp . Tiempo obteniendo los parámetros (1): "+(t1-t0)+"ms");
    String lista[] = (String[]) session.getAttribute("lista");

    if(tipo.equals("0")){
        acumulado = (Double) session.getAttribute("Acumulado");
        total = acumulado.doubleValue();
    }else{
        if(((String)parametros.get("160")).equals("Si")){
            total = acumulado.doubleValue() + (comision*(lista.length-1));
        }else{
            total = acumulado.doubleValue() + ((comision*(lista.length-1)));
        }
    }

    double acumuladoConComision = 0;

    if(tipo.equals("0")){
        acumuladoConComision = acumulado.doubleValue() - ((lista.length-1)*comision);
    }else{
        if(((String)parametros.get("160")).equals("No")){
            acumuladoConComision = acumulado.doubleValue();
        }else{
            acumuladoConComision = acumulado.doubleValue();
        }
    }

    String tipoLiq = request.getParameter("tipoLiq");

    String parteEntera =  String.valueOf((int)acumuladoConComision );
    String parteDecimal = df.format(acumuladoConComision); //String.valueOf(acumulado.doubleValue());
    int punto = parteDecimal.indexOf(".") + 1;
    String centavos = parteDecimal.substring(punto, punto + 2);
    String montoLetra = sis.neg.HerramientasFormato.Convierte(parteEntera, HerramientasFormato.Pronombre);

    sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

    int numeroFirmas = 0;
    int numeroParticipantes = 0;

    //Entre el numero de firmas y participantes para que entren en una hoja
    //debe de ser menor a :
    int espaciosTexto = 11;
    int contadorParticipantes = 0;
    int totalEspaciosPorHoja = 0;
    int topeEspaciosPorHoja = 49;//49
    boolean verificar = true;
    boolean hojaDeFirmas = false;
    int ver = 0;
    boolean yaMostroTexto = false;
    
    int saltoDePagina = 0;

    String delPlan = "";
    String delPlanComillas = "";
    String denominadoPlan = "";
    String elPlan = "";
    String planActual = (String)request.getParameter("plan");

    if(planActual.equals("1")){
        delPlan = "del Fondo de Ahorro";
        delPlanComillas = "del \"Fondo de Ahorro\"";
        denominadoPlan = " denominado el \"Fondo de Ahorro\"";
        elPlan = "el \"Fondo de Ahorro\"";
    }else if(planActual.equals("3")){
        if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
            delPlan = "de la Caja de Ahorro Flexible";
            delPlanComillas = "de la \"Caja de Ahorro Flexible\"";
            denominadoPlan = " denominado la \"Caja de Ahorro Flexible\"";
            elPlan = "la \"Caja de Ahorro Flexible\"";
        }else{
            delPlan = "de la Caja de Ahorro";
            delPlanComillas = "de la \"Caja de Ahorro\"";
            denominadoPlan = " denominado la \"Caja de Ahorro\"";
            elPlan = "la \"Caja de Ahorro\"";
        }
    }
    
    long t2 = System.currentTimeMillis();
    System.out.println("pagCartaDispercionGeneralSource2.jsp . Tiempo obteniendo los parámetros (2): "+(t2-t1)+"ms");
    

/*
    Número de participantes por hoja completa: 59
    Renglones parrafo1 = 5;
    Renglones parrafo2 = 5;
    Renglones parrafo3 = 13;
    NOTAS: si solo son 2 participantes, se muestra todo sin saltos de página

*/
%>
    <table border="0" width="100%">
        <tr>
            <td><IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt=""></td>
            <td align="right">M&eacute;xico D.  F., a <%=HerramientasFecha.convierteFechaEspanol(new Date())%></td>
        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>
        <tr>
            <td><p><strong>MONEX CASA DE BOLSA, S.A. DE C.V.,</strong><br>
                <strong>Corporativo de Negocios y Administracion</strong><br>
                <strong>Av. Paseo de la Reforma 284, Piso 15</strong><br>
                <strong>Colonia Ju&aacute;rez</strong><br>
                <strong>Delegaci&oacute;n Cuauht&eacute;moc</strong><br>
                <strong>06600 M&eacute;xico, D.F.</strong></p></td>
            <td align="right"><p>&nbsp;<br>
                                 &nbsp;<br>
                                 &nbsp;<br>
                                 <strong>Folio: <%=folio%></strong><br>
                                 &nbsp;<br>
                                 &nbsp;</p></td>
        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="2" ><p style="text-align:justify">Me refiero al Contrato de Intermediaci&oacute;n Burs&aacute;til No. <%out.print("<u>" + numContrato + "</u>");%> que tiene celebrado la Administradora de Fondos y Cajas Monex A.C. por cuenta y orden <%=delPlan%> de empleados de <% out.print("<b><u>" + objGrupo.getNombre() + "</u></b>");%> (en lo sucesivo <%=denominadoPlan%>) con esa Casa de Bolsa.<BR><BR>
                    Al respecto en este acto les informo que, de conformidad con el Contrato de Prestaci&oacute;n de Servicios celebrado entre <%=elPlan%> y Administradora de Fondos y Cajas Monex A.C., y en mi car&aacute;cter de representante legal debidamente autorizado, les instruyo para que procedan a la venta de valores suficientes depositados al amparo del citado Contrato por un monto de <%=df.format(total)%> y con el producto de la misma realicen los siguientes traspasos de efectivo a las cuentas bancarias de las siguientes personas por un monto total de <%out.print("<u><b>" + df.format(acumuladoConComision) + " (" + montoLetra + " pesos " + centavos + "/100 MN)" + "</b></u>");%> :</p></td>
        </tr>
        <tr>
            <td colspan="2"><br>
                <table border="1" align="center" cellspacing="0" bordercolor="#000000">
                    <tr>
                        <th align="center" class="datosTabla">CONTRATO</th>
                        <th align="center" class="datosTabla">BENEFICIARIO</th>
                        <th align="center" class="datosTabla">IMPORTE</th>
                        <th align="center" class="datosTabla">CUENTA</th>
                        <th align="center" class="datosTabla">BANCO</th>
                    </tr>
                    <%

                    Hashtable bancos = epr.traerBancos();
                    double saldoParticipante = 0;

                    String montoPrestamo[] = (String[]) session.getAttribute("montoPrestamo");

                    int primerContador = 0;
                    boolean parrafo1 = false;
                    boolean parrafo2 = false;
                    boolean parrafo3 = false;

                    //System.out.println("listaNombre.length: " + listaNombre.length);

    
    long t3 = System.currentTimeMillis();
    System.out.println("pagCartaDispercionGeneralSource2.jsp . Tiempo generando encabezado de la carta (1): "+(t3-t2)+"ms");
                    for(int i=1; i<lista.length; i++){

                        contadorParticipantes++;

                        if(contadorParticipantes == 31 & primerContador == 0){
                            contadorParticipantes = 0;
                            primerContador = 1;
                        }
                        if(contadorParticipantes == 59){
                            contadorParticipantes = 0;
                        }


                                            ObjSaldosMovimientosFA objSaldosMovimientosFA = emr.obtenSaldosParticipanteFA(Integer.parseInt((String) lista[i]), objGrupo.getIdGrupo());
                                            ObjParticipante objParticipante = epr.buscaParticipante(Integer.parseInt((String) lista[i]));
                                            sis.dat.DatInformacionParticipante dip = (sis.dat.DatInformacionParticipante) epr.traeInformacionParticipante(objParticipante.getIdParticipante());

                                            if(tipoLiq.equals("Si")){
                                                saldoParticipante = (objSaldosMovimientosFA.getSaldo()) - objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias;
                                            }else{
                                                saldoParticipante = (objSaldosMovimientosFA.getSaldoSinIntereses()) - objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias;
                                            }

                                            String importe = "";
                                        if (tipo.equals("1")) {
                                            if(((String)parametros.get("160")).equals("Si")){
                                                importe = df.format(Double.parseDouble(montoPrestamo[i-1])-comision);
                                            }else{
                                                importe = df.format(Double.parseDouble(montoPrestamo[i-1]));
                                            }
                                        }else{
                                                importe = df.format(saldoParticipante-comision);
                                        }
                            %>
                            <tr>
                                <td align="center" class="datosTabla"><%=numContrato%></td>

                                <td align="left" class="datosTabla"><%=objParticipante.getNombre()%></td>

                                <td align="right" class="datosTabla"><%=importe%>&nbsp;&nbsp;</td>
                                <td class="datosTabla">&nbsp;&nbsp;<%=objParticipante.getClabe()%>&nbsp;&nbsp;</td>
                                <td class="datosTabla"><%=bancos.get(dip.getBanco())%></td>
                            </tr>
                            <%}
                            //Resultado de partifipantes en la última hoja
                            //System.out.println("contadorParticipantes: " + contadorParticipantes);
    long t4 = System.currentTimeMillis();
    System.out.println("pagCartaDispercionGeneralSource2.jsp . Tiempo publicando lista en la carta (1): "+(t4-t3)+"ms");

                            int limiteFirma = 0;
                            if(listaNombre.length == 1 | listaNombre.length == 2 | listaNombre.length == 3){
                                limiteFirma = 0;
                            }else if(listaNombre.length == 4 | listaNombre.length == 5 | listaNombre.length == 6){
                                limiteFirma -= 5;
                            }else{
                                limiteFirma -= 10;
                            }

                            //System.out.println("limiteFirma: " + limiteFirma);

                            
                            
                            if(lista.length < 26){
                            if(lista.length <= 3){
                                parrafo1 = true;
                                parrafo2 = true;
                                parrafo3 = true;
                                if(listaNombre.length == 4 | listaNombre.length == 5 | listaNombre.length == 6){
                                    parrafo1 = true;
                                    parrafo2 = true;
                                    parrafo3 = false;
                                }else if(listaNombre.length == 7 | listaNombre.length == 8 | listaNombre.length == 9){
                                    parrafo1 = true;
                                    parrafo2 = true;
                                    parrafo3 = false;
                                }
                            }else if((lista.length > 3) & (lista.length <= 12)){
                                parrafo1 = true;
                                parrafo2 = true;
                                parrafo3 = false;
                            }else if((lista.length > 12) & (lista.length > 15)){
                                parrafo1 = true;
                                parrafo2 = false;
                                parrafo3 = false;
                            }
                            }else if(lista.length == 26){
                                parrafo1 = false;
                                parrafo2 = false;
                                parrafo3 = false;
                            }else{

                                if(contadorParticipantes <= (30+limiteFirma) ){
                                    parrafo1 = true;
                                    parrafo2 = true;
                                    parrafo3 = true;
                                    //System.out.println("ok1");
                                }else if(contadorParticipantes <= (40+limiteFirma)){
                                    parrafo1 = true;
                                    parrafo2 = true;
                                    parrafo3 = false;
                                    //System.out.println("ok2");
                                }else if(contadorParticipantes <= (50+limiteFirma)){
                                    parrafo1 = true;
                                    parrafo2 = false;
                                    parrafo3 = false;
                                    //System.out.println("ok3");
                                }else{
                                    parrafo1 = false;
                                    parrafo2 = false;
                                    parrafo3 = false;
                                }

                            }

                            %>
                            <tr style="border-color:white" class="datosTabla">
                                <td style="border-color:white" class="datosTabla">&nbsp;</td>
                                <td style="border-color:white" align="right" class="datosTabla">Total:</td>
                                <td style="border-color:white" align="right" class="datosTabla"><%=df.format(acumuladoConComision)%>&nbsp;&nbsp;</td>
                                <td style="border-color:white" class="datosTabla">&nbsp;</td>
                                <td style="border-color:white" class="datosTabla">&nbsp;</td>
                            </tr>
                        </table><br>
                    </td>
                </tr>

                <%if(!parrafo1 & !yaMostroTexto){%>
                <%if(((String)parametros.get("189")).equals("Si")){%>
                <tr>
                    <td colspan="2"><p style="text-align:center">Continúa Hoja de Firmas</p></td>
                </tr>
                <%}%>
                <%if(!(contadorParticipantes == 57)){%>
                <pd4ml:page.break>
                <%}%>
                <%if(((String)parametros.get("189")).equals("Si")){%>
                <tr>
                    <td colspan="2"><p style="text-align:justify">Hoja de firma de la Carta de Instrucción de <% out.print(objGrupo.getNombre());%>, al amparo del contrato <%out.print(numContrato);%>.</p></td>
                </tr>
                <%}%>
                <%
                yaMostroTexto = true;
                }%>
                <tr><td colspan="2">&nbsp;</td></tr>
                <tr>
                    <td colspan="2"><p style="text-align:justify">Cabe aclarar que las personas f&iacute;sicas antes mencionadas son empleados <%=delPlanComillas%> y es responsabilidad <%=delPlanComillas%> pagar solo a los integrantes del Plan que es individualizado por esa Instituci&oacute;n; asimismo, reconozco que esa Casa de Bolsa no se encuentra obligada a cerciorarse de que los titulares de las cuentas bancarias arriba se&ntilde;aladas son las personas f&iacute;sicas mencionadas, ni que los n&uacute;meros de cuenta sean err&oacute;neos o inexistentes.</p></td>
                </tr>
                
                
                <%if(!parrafo2 & !yaMostroTexto){%>
                <%if(((String)parametros.get("189")).equals("Si")){%>
                <tr>
                    <td colspan="2"><p style="text-align:center">Continúa Hoja de Firmas</p></td>
                </tr>
                <%}%>
                <%if(!(contadorParticipantes == 57)){%>
                <pd4ml:page.break>
                <%}%>
                <%if(((String)parametros.get("189")).equals("Si")){%>
                <tr>
                    <td colspan="2"><p style="text-align:justify">Hoja de firma de la Carta de Instrucción de <% out.print(objGrupo.getNombre());%>, al amparo del contrato <%out.print(numContrato);%>.</p></td>
                </tr>
                <%}%>
                <%
                yaMostroTexto = true;
                }%>
                <tr>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2"><p style="text-align:justify">Por otra parte, en este acto <%=elPlan%> manifiesta su voluntad de pagar los costos que erogue esa Casa de Bolsa derivados de los referidos traspasos de efectivo por un importe de
                            <%out.print(df.format(comision));%>
	  por cada uno de ellos, incluyendo el IVA correspondiente. Los cuales le ser&aacute;n cubiertos mediante cargo al contrato. Esta cantidad será aplicada respectivamente a cada uno de los participantes del plan.</p></td>
                </tr>
                

                <%if(!parrafo3 & !yaMostroTexto){%>
                <%if(((String)parametros.get("189")).equals("Si")){%>
                <tr>
                    <td colspan="2"><p style="text-align:center">Continúa Hoja de Firmas</p></td>
                </tr>
                <%}%>
                <%if(!(contadorParticipantes == 57)){%>
                <pd4ml:page.break>
                <%}%>
                <%if(((String)parametros.get("189")).equals("Si")){%>
                <tr>
                    <td colspan="2"><p style="text-align:justify">Hoja de firma de la Carta de Instrucción de <% out.print(objGrupo.getNombre());%>, al amparo del contrato <%out.print(numContrato);%>.</p></td>
                </tr>
                <%}%>
                <%
                yaMostroTexto = true;
                }%>
                <tr>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2"><p style="text-align:justify">Las instrucciones aqu&iacute; contenidas se otorgan bajo la responsabilidad y riesgo de mi representada por lo que, en nombre de mi mandante, en este acto libero a Monex Casa de Bolsa, S.A. de C.V., Corporativo de Negocios y Administracion, sus funcionarios y empleados de cualquier responsabilidad derivada o por derivar de los actos realizados en acato a las instrucciones del suscrito.</p></td>
                </tr>
                <tr>
                    <td colspan="2">Atentamente</td>
                </tr>
                <tr>
                    <td colspan="2"><%
                                int j = 0;
                                String parametroNum95 = (String) parametros.get("95");
                                StringTokenizer listaDeNombres = new StringTokenizer(parametroNum95, ",");
                                while (listaDeNombres.hasMoreElements()) {
                                    String nombre = (String) listaDeNombres.nextToken();
                                    j++;
                                    arrayNombre.add(nombre);
                                }
                                int colspan = 3;
                                if(listaNombre.length == 1)colspan = 1;
                                if(listaNombre.length == 2)colspan = 2;
                                out.print("<table width='100%'>");
                                out.print("<tr><td colspan="+colspan+" align='center'><strong>Representante Legal y/o persona autorizada</strong></td></tr>");
                                if(listaNombre.length == 1){
                                    out.print("<tr>");
                                    out.print("<td align='center'>");
                                    out.print("<br><br>");
                                    out.print("<u>" + arrayNombre.get(Integer.parseInt(listaNombre[0])-1) + "</u>");
                                    out.print("<br><strong>Nombre y Firma </strong><br>");
                                    out.print("</td>");
                                    out.print("</tr>");
                                }else if(listaNombre.length == 2){
                                    out.print("<tr>");
                                    out.print("<td align='center'>");
                                    out.print("<br><br>");
                                    out.print("<u>" + arrayNombre.get(Integer.parseInt(listaNombre[0])-1) + "</u>");
                                    out.print("<br><strong>Nombre y Firma </strong><br>");
                                    out.print("</td>");
                                    out.print("<td align='center'>");
                                    out.print("<br><br>");
                                    out.print("<u>" + arrayNombre.get(Integer.parseInt(listaNombre[1])-1) + "</u>");
                                    out.print("<br><strong>Nombre y Firma </strong><br>");
                                    out.print("</td>");
                                    out.print("</tr>");
                                }else{

                                for (int i = 0; i < listaNombre.length; i++) {
                                    if (i % 3 == 0) {
                                        out.print("<tr>");
                                        out.print("<td align='center'>");
                                        out.print("<br><br>");
                                        out.print("<u>" + arrayNombre.get(Integer.parseInt(listaNombre[i]) - 1) + "</u>");
                                        out.print("<br><strong>Nombre y Firma </strong><br>");
                                        out.print("</td>");
                                    } else {
                                        out.print("<td align='center'>");
                                        out.print("<br><br>");
                                        out.print("<u>" + arrayNombre.get(Integer.parseInt(listaNombre[i]) - 1) + "</u>");
                                        out.print("<br><strong>Nombre y Firma </strong><br>");
                                        out.print("</td>");

                                    }
                                    if(i==2 | i==5){
                                        out.print("</tr>");
                                    }
                                }
                                }
                                out.print("</table>");
                                
    long t5 = System.currentTimeMillis();
    System.out.println("pagCartaDispercionGeneralSource2.jsp . Tiempo publicando final de la carta (3): "+(t5-t4)+"ms");
    
    System.out.println("pagCartaDispercionGeneralSource2.jsp . Tiempo total publicando la carta: "+(t5-t0)+"ms");
                        %></td>
                </tr>
                <tr><td colspan="2">&nbsp;</td></tr>
                <tr>
                    <td align="right" colspan="2"><strong><%=contrasenia%></strong></td>
                </tr>
            </table>
    </body>
</html>