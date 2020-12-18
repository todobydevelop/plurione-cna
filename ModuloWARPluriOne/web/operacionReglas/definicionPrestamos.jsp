
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
    if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")) {
        request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");
    }
    if (((String) session.getAttribute("plan")).equals("2")) {
        request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");
    }
%>
<%@ include file="../operacion/menu.jsp"%>
<%    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
    String ParametroQuincneas = (String) parametros.get("269"); //MONEXCAMBIOS8 VARIABLE STRING QUE TRAE LO QUE GUARDA EL PARAMETRO 269, QUE SON LAS QUINCNEAS

    String[] quincenas = ParametroQuincneas.split(","); //MONEXCAMBIOS8 SE USA PARA SEPARAR LOS VALORES POR ,

    String parametroInicioFinLimiteEY = (String) parametros.get("266");
    String[] inicioFinLimiteEY = parametroInicioFinLimiteEY.split("\\t|,|;|\\?|!|-|:|@|\\[|\\]|\\(|\\)|\\{|\\}|_|\\*|/"); // ESTA CADENA GUARDA LOS VALORES DE INICIO, FIN Y LÍMITE DE PRÉSTAMO SEPARANDO LA CADENA CON SPLIT , SE OMITIÓ EL "." YA QUE HAY NÚMEROS CON DECIMAL QUE SE GUARDAN
                                                                                                                          // EJEMPLO : 43 - 2 _ 1 , 3 - 3 _ 2.8 , 49 - 60 _ 2.5 , 0 - 0 _ 0 , 61 -*_ 7
                                                                                                                     //EL ARREGLO :   [0]=43,[1]=2 [2]=1 [3]=3 [4]=3  [5]=2.8  [6]=49  [7]=60  [8]=2.5  [9]=0  [10]=0  [11]=0  [12]=61  [13]= -*  [14]=_  [15]=7  EL SPLIT AL NO RECONOCER -*_ LOS TOMA COMO ELEMENTOS DEL ARREGLO POR ESO [13]=-* Y [14]=_
    long fechaMaximaPrestamos = Long.parseLong((String) parametros.get("38"));
    long fechaMaximaPagoPrestamos = Long.parseLong((String) parametros.get("134"));

    long fechaInicialCalculadoraEY = Long.parseLong((String) parametros.get("268")); //MONEXCAMBIOS8 VARIABLE QUE GUARDA LA FECHA INICIAL

    String mensajeTasa = request.getParameter("mensajeTasa");
    String mensajeComision = request.getParameter("mensajeComision");
    String mensajeCorreo = request.getParameter("mensajeCorreo");
    String mensajeOpcionesCombo = request.getParameter("mensajeOpcionesCombo");
    String modoDeCalculo = (String) parametros.get("182");

    //MECANICA DE COBRO DE INTERESES
    //1 - Tasa Variable por Anticipado
    //2 - Tasa Fija por Anticipado
    //3 - Tasa Fija por Préstamo por Anticipado
    //4 - Monto por Préstamo por Anticipado
    //5 - Tasa Variable sobre Saldos Insolutos
    //6 - Tasa Fija sobre Saldos Insolutos
    //7 - Tasa Fija por Préstamo  sobre Saldos Insolutos
    //8 - Tasa Fija por Anticipado sobre Saldos Insolutos
    //MECANICA DE PRESTAMOS MAYORES A SALDO
    //1 - Porcentaje del Monto Ahorrado
    //2 - Meses de Sueldo
    //3 - Porcentaje del Monto que se Ahorrara en el año
    //4 - Saldo con Finiquito
    //5 - Por Tabla de Préstamos con Riesgo
    //6 - Por Ecuacion
    String[] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;
    String[] mecanicaTasaDiferentePorPrestamo = sis.neg.NegConstantes.INDICES_PARAMETROS;
    String[] periodic = {"Semanal", "Quincenal", "Mensual", "Anual", "Bimestral"};

    Vector tiposPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();

%>
<script src="../popcalendar.js" type=""></script>
<script src="../resources/general.js" type="text/javascript"></script>
<script src="../resources/validaciones.js" type="text/javascript"></script>
<script type="text/javascript" src="../resources/tiny_mce/tiny_mce.js"></script>
<script language="Javascript">

    tinyMCE.init({
        // General options
        mode: "textareas",
        theme: "advanced",
        plugins: "safari,pagebreak,style,layer,table,save,advhr,advimage,advlink,emotions,iespell,insertdatetime,preview,media,searchreplace,print,contextmenu,paste,directionality,fullscreen,noneditable,visualchars,nonbreaking,xhtmlxtras,template,inlinepopups",
        // Theme options
        theme_advanced_buttons1: "bold,italic,underline,strikethrough,|,justifyleft,justifycenter,justifyright,justifyfull,|,formatselect,fontselect,fontsizeselect",
        theme_advanced_buttons2: "bullist,numlist,|,outdent,indent,blockquote,|,undo,redo,|,preview,|,forecolor,backcolor",
        theme_advanced_buttons3: "tablecontrols,|,sub,sup,|,charmap,emotions",
        theme_advanced_toolbar_location: "top",
        theme_advanced_toolbar_align: "left",
        theme_advanced_statusbar_location: "bottom",
        theme_advanced_resizing: true,
        // Example word content CSS (should be your site CSS) this one removes paragraph margins
        content_css: "../resources/css/word.css",
        // Replace values for the template plugin
        template_replace_values: {
            username: "Some User",
            staffid: "991234"
        }
    });

    function deshabilitarTodo()
    {
        if (document.definicionPrestamos.admitePrestamos.options[document.definicionPrestamos.admitePrestamos.selectedIndex].value == 'No') {
            document.definicionPrestamos.aniosEmpresa.disabled = true;
            document.definicionPrestamos.mesesCapital.disabled = true;
            document.definicionPrestamos.fechamaximaPrestamos.disabled = true;
            document.definicionPrestamos.maximoPrestamos.disabled = true;
            document.definicionPrestamos.numeroPrestamos.disabled = true;
            document.definicionPrestamos.cobroIntereses.disabled = true;
            document.definicionPrestamos.tasa.disabled = true;
            document.definicionPrestamos.comision.disabled = true;
            document.definicionPrestamos.porcentajeDeducciones.disabled = true;
            document.definicionPrestamos.porcentajeDeduccionesRespecto.disabled = true;
            document.definicionPrestamos.descontarIntereses.disabled = true;
            document.definicionPrestamos.descontarComision.disabled = true;
            document.definicionPrestamos.periodicidad.disabled = true;
            document.definicionPrestamos.prestamoAfectaIntFondo.disabled = true;
            document.definicionPrestamos.distrIntSinTomarPrestamos.disabled = true;
            document.definicionPrestamos.dispersionPorIgual.disabled = true;
            document.definicionPrestamos.repartirInteresesFinFondo.disabled = true;
            document.definicionPrestamos.considerarInteresesNegativos.disabled = true;
            document.definicionPrestamos.prestamosMayores.disabled = true;
            document.definicionPrestamos.mecanicaPrestamosMayores.disabled = true;
            for (i = 0; i < document.definicionPrestamos.mecanicaPrestamosMayores.length; i++) {
                document.definicionPrestamos.mecanicaPrestamosMayores[i].disabled = true;
            }

            document.definicionPrestamos.cumplirReglas.disabled = true;
            document.definicionPrestamos.opcionPrestamo43.disabled = true;
            document.definicionPrestamos.opcionPrestamo44.disabled = true;
            document.definicionPrestamos.opcionPrestamo45.disabled = true;
        } else {
            document.definicionPrestamos.aniosEmpresa.disabled = false;
            document.definicionPrestamos.mesesCapital.disabled = false;
            document.definicionPrestamos.fechamaximaPrestamos.disabled = false;
            document.definicionPrestamos.maximoPrestamos.disabled = false;
            document.definicionPrestamos.numeroPrestamos.disabled = false;
            document.definicionPrestamos.cobroIntereses.disabled = false;
            document.definicionPrestamos.tasa.disabled = false;
            document.definicionPrestamos.comision.disabled = false;
            document.definicionPrestamos.porcentajeDeducciones.disabled = false;
            document.definicionPrestamos.porcentajeDeduccionesRespecto.disabled = false;
            document.definicionPrestamos.descontarIntereses.disabled = false;
            document.definicionPrestamos.descontarComision.disabled = false;
            document.definicionPrestamos.periodicidad.disabled = false;
            document.definicionPrestamos.prestamoAfectaIntFondo.disabled = false;
            document.definicionPrestamos.distrIntSinTomarPrestamos.disabled = false;
            document.definicionPrestamos.dispersionPorIgual.disabled = false;
            document.definicionPrestamos.repartirInteresesFinFondo.disabled = false;
            document.definicionPrestamos.considerarInteresesNegativos.disabled = false;
            document.definicionPrestamos.prestamosMayores.disabled = false;
            for (i = 0; i < document.definicionPrestamos.mecanicaPrestamosMayores.length; i++) {
                document.definicionPrestamos.mecanicaPrestamosMayores[i].disabled = false;
            }
            document.definicionPrestamos.cumplirReglas.disabled = false;
            document.definicionPrestamos.opcionPrestamo43.disabled = false;
            document.definicionPrestamos.opcionPrestamo44.disabled = false;
            document.definicionPrestamos.opcionPrestamo45.disabled = false;
            document.definicionPrestamos.opcionPrestamo98.disabled = false;
        }
        deshabilitarMayores();
    }
    function deshabilitarMayores()
    {
        if (document.definicionPrestamos.prestamosMayores.options[document.definicionPrestamos.prestamosMayores.selectedIndex].value == 'No') {
            for (i = 0; i < document.definicionPrestamos.mecanicaPrestamosMayores.length; i++) {
                document.definicionPrestamos.mecanicaPrestamosMayores[i].disabled = true;
            }
            document.definicionPrestamos.opcionPrestamo43.disabled = true;
            document.definicionPrestamos.opcionPrestamo44.disabled = true;
            document.definicionPrestamos.opcionPrestamo45.disabled = true;
            document.definicionPrestamos.opcionPrestamo98.disabled = true;
        } else {
            for (i = 0; i < document.definicionPrestamos.mecanicaPrestamosMayores.length; i++) {
                document.definicionPrestamos.mecanicaPrestamosMayores[i].disabled = false;
            }
            document.definicionPrestamos.opcionPrestamo43.disabled = false;
            document.definicionPrestamos.opcionPrestamo44.disabled = false;
            document.definicionPrestamos.opcionPrestamo45.disabled = false;
            document.definicionPrestamos.opcionPrestamo98.disabled = false;
        }
    }

    function deshabilitarTasaSobretasa()
    {
        if (document.definicionPrestamos.cobroIntereses.selectedIndex == 9) {
            document.definicionPrestamos.tasa.value = 0;
            document.definicionPrestamos.tasa.disabled = true;
        } else {
            document.definicionPrestamos.tasa.disabled = false;
        }
    }

    function habilitarTodo()
    {
        document.definicionPrestamos.aniosEmpresa.disabled = false;
        document.definicionPrestamos.mesesCapital.disabled = false;
        document.definicionPrestamos.fechamaximaPrestamos.disabled = false;
        document.definicionPrestamos.maximoPrestamos.disabled = false;
        document.definicionPrestamos.numeroPrestamos.disabled = false;
        document.definicionPrestamos.cobroIntereses.disabled = false;
        document.definicionPrestamos.tasa.disabled = false;
        document.definicionPrestamos.comision.disabled = false;
        document.definicionPrestamos.porcentajeDeducciones.disabled = false;
        document.definicionPrestamos.porcentajeDeduccionesRespecto.disabled = false;
        document.definicionPrestamos.descontarIntereses.disabled = false;
        document.definicionPrestamos.descontarComision.disabled = false;
        document.definicionPrestamos.periodicidad.disabled = false;
        document.definicionPrestamos.prestamoAfectaIntFondo.disabled = false;
        document.definicionPrestamos.distrIntSinTomarPrestamos.disabled = false;
        document.definicionPrestamos.dispersionPorIgual.disabled = false;
        document.definicionPrestamos.repartirInteresesFinFondo.disabled = false;
        document.definicionPrestamos.considerarInteresesNegativos.disabled = false;
        document.definicionPrestamos.prestamosMayores.disabled = false;
        for (i = 0; i < document.definicionPrestamos.mecanicaPrestamosMayores.length; i++) {
            document.definicionPrestamos.mecanicaPrestamosMayores[i].disabled = false;
        }
        document.definicionPrestamos.cumplirReglas.disabled = false;
        document.definicionPrestamos.opcionPrestamo43.disabled = false;
        document.definicionPrestamos.opcionPrestamo44.disabled = false;
        document.definicionPrestamos.opcionPrestamo45.disabled = false;
        document.definicionPrestamos.opcionPrestamo98.disabled = false;
    }

    function enviar() {

        habilitarTodo();
        document.definicionPrestamos.submit();
    }

    var mensajes = "";
    num = 0;
    numpromotor = 0;
    function crear(obj) {
        num++;
        fi = document.getElementById('fiel');
        contenedor = document.createElement('div');
        contenedor.id = 'div' + num;
        fi.appendChild(contenedor);

        ele = document.createElement('input');
        ele.type = 'image';
        ele.src = '../imagenes/personal.gif';
        contenedor.appendChild(ele);

        ele = document.createElement('span');
        ele.innerHTML = '&nbsp;';
        contenedor.appendChild(ele);

        ele = document.createElement('input');
        ele.type = 'text';
        ele.size = '40';
        ele.name = 'text';
        contenedor.appendChild(ele);

        ele = document.createElement('span');
        ele.innerHTML = '&nbsp;';
        contenedor.appendChild(ele);

        ele = document.createElement('input');
        ele.type = 'image';
        ele.value = 'Borrar';
        ele.name = 'div' + num;
        ele.src = '../imagenes/button_cancel.gif';
        ele.onclick = function () {
            borrar(this.name)
        }
        contenedor.appendChild(ele);

    }
    function crearPromotor(obj) {
        numpromotor++;
        fi2 = document.getElementById('fielPromotor');
        contenedor = document.createElement('div');
        contenedor.id = 'divPromotor' + numpromotor;
        fi2.appendChild(contenedor);

        ele = document.createElement('input');
        ele.type = 'image';
        ele.src = '../imagenes/personal.gif';
        contenedor.appendChild(ele);

        ele = document.createElement('span');
        ele.innerHTML = '&nbsp;';
        contenedor.appendChild(ele);

        ele = document.createElement('input');
        ele.type = 'text';
        ele.size = '40';
        ele.name = 'textPromotor';
        contenedor.appendChild(ele);

        ele = document.createElement('span');
        ele.innerHTML = '&nbsp;';
        contenedor.appendChild(ele);

        ele = document.createElement('input');
        ele.type = 'image';
        ele.value = 'Borrar';
        ele.name = 'divPromotor' + numpromotor;
        ele.src = '../imagenes/button_cancel.gif';
        ele.onclick = function () {
            borrarPromotor(this.name)
        }
        contenedor.appendChild(ele);

    }
    function borrar(obj) {
        fi = document.getElementById('fiel');
        fi.removeChild(document.getElementById(obj));
    }
    function borrarPromotor(obj) {
        fi2 = document.getElementById('fielPromotor');
        fi2.removeChild(document.getElementById(obj));
    }
    function borrarComponente(id) {
        var campoBorrar = document.getElementById('borrar' + id);
        var campoNombre = document.getElementById('text' + id);
        campoNombre.disabled = "disabled";
        return false;

    }
    function borrarComponentePromotor(id) {
        var campoBorrarPromotor = document.getElementById('borrarPromotor' + id);
        var campoNombrePromotor = document.getElementById('textPromotor' + id);
        campoNombrePromotor.disabled = "disabled";
        return false;
    }
    function activarComponente(id) {
        var str = id;
        var numtext = str.substring(7, str.length);
        var text = "text" + numtext;
        var campoNombre = document.getElementById(text);
        campoNombre.disabled = false;
        return false;

    }
    function activarComponentePromotor(id) {
        var str = id;
        var numtext = str.substring(7, str.length);
        var text = "textPromotor" + numtext;
        var campoNombre = document.getElementById(text);
        campoNombre.disabled = false;
        return false;

    }


    function habilitaSimulador() {

        var labeltiempoEmpresa2 = document.getElementById('LabeltiempoEmpresa2');
        var labeltiempoCaja2 = document.getElementById('LabeltiempoCaja2');
        labeltiempoEmpresa2.style.display = '';
        labeltiempoCaja2.style.display = '';


        var maxOrdin = document.getElementById('maxOrdinarios');
        var maxGaran = document.getElementById('maxGarantia');
        var labelOrdin = document.getElementById('LabelmaxOrdinarios');
        var labelGaran = document.getElementById('LabelmaxGarantia');

        var tiempoEmpresa = document.getElementById('tiempoEmpresa');
        var tiempoCaja = document.getElementById('tiempoCaja');
        var labeltiempoEmpresa = document.getElementById('LabeltiempoEmpresa');
        var labeltiempoCaja = document.getElementById('LabeltiempoCaja');

        var mesesCapital = document.getElementById('mesesCapital');
        var aniosEmpresa = document.getElementById('aniosEmpresa');

        var maximoPrestamos = document.getElementById('maximoPrestamos');
        var maximoPrestamosAnalista = document.getElementById('maximoPrestamosAnalista');
        var numeroPrestamos = document.getElementById('numeroPrestamos');

        var comodin1 = document.getElementById('comodinLinea1');
        var comodin2 = document.getElementById('comodinLinea2');
        var comodin3 = document.getElementById('comodinLinea3');

        maximoPrestamos.disabled = true;
        maximoPrestamosAnalista.disabled = true;
        numeroPrestamos.disabled = true;

        comodin1.style.display = '';
        comodin2.style.display = '';
        comodin3.style.display = '';
        maxOrdin.style.display = '';
        labelOrdin.style.display = '';
        maxGaran.style.display = '';
        labelGaran.style.display = '';
        tiempoEmpresa.style.display = '';
        labeltiempoEmpresa.style.display = '';
        tiempoCaja.style.display = '';
        labeltiempoCaja.style.display = '';


        mesesCapital.disabled = true;
        aniosEmpresa.disabled = true;


    }

    function habilitaSimuladorCalculadoraEY() { //MONEXCAMBIOS8 FUNCION PARA HABILITAR LOS ELEMENTOS PARA LA OPCIÓN DE CALCULADORA EY
        var tablacalculadoradatos = document.getElementById('bloqueCalculadoraEYdatos');
        var tablacalculadora = document.getElementById('bloqueCalculadoraEY');
        var porcentajeCalculadoraEY = document.getElementById('bloquePorcentajeCalculadoraEY');
        var bloquefechainicio = document.getElementById('bloquefechainicioEY');

        tablacalculadora.style.display = 'block';
        // document.getElementById('bloqueCalculadoraEY').style.display='block';
        porcentajeCalculadoraEY.style.display = 'block';
        bloquefechainicio.style.display = 'block';
        tablacalculadoradatos.style.display = 'block';
        //document.getElementById('bloquePorcentajeCalculadoraEY').style.display='block';
    }


    function deshabilitaSimulador() {
        var maxOrdin = document.getElementById('maxOrdinarios');
        var maxGaran = document.getElementById('maxGarantia');
        var labelOrdin = document.getElementById('LabelmaxOrdinarios');
        var labelGaran = document.getElementById('LabelmaxGarantia');
        var mesesCapital = document.getElementById('mesesCapital');
        var aniosEmpresa = document.getElementById('aniosEmpresa');

        var tiempoEmpresa = document.getElementById('tiempoEmpresa');
        var tiempoCaja = document.getElementById('tiempoCaja');
        var labeltiempoEmpresa = document.getElementById('LabeltiempoEmpresa');
        var labeltiempoCaja = document.getElementById('LabeltiempoCaja');
        var labeltiempoEmpresa2 = document.getElementById('LabeltiempoEmpresa2');
        var labeltiempoCaja2 = document.getElementById('LabeltiempoCaja2');

        var comodin1 = document.getElementById('comodinLinea1');
        var comodin2 = document.getElementById('comodinLinea2');
        var comodin3 = document.getElementById('comodinLinea3');

        if (maxOrdin != null) {
            maxOrdin.style.display = 'none'; /*mesesCapital aniosEmpresa*/
            labelOrdin.style.display = 'none';
        }

        if (maxGaran != null) {
            maxGaran.style.display = 'none';
            labelGaran.style.display = 'none';
        }


        if (comodin1 != null) {
            comodin1.style.display = 'none';
        }

        if (comodin2 != null) {
            comodin2.style.display = 'none';
        }
        if (comodin3 != null) {
            comodin3.style.display = 'none';
        }

        if (tiempoEmpresa != null) {
            tiempoEmpresa.style.display = 'none';
            labeltiempoEmpresa.style.display = 'none';

            labeltiempoEmpresa2.style.display = 'none';
        }

        if (tiempoCaja != null) {
            tiempoCaja.style.display = 'none';
            labeltiempoCaja.style.display = 'none';

            labeltiempoCaja2.style.display = 'none';
        }

        var maximoPrestamos = document.getElementById('maximoPrestamos');
        var maximoPrestamosAnalista = document.getElementById('maximoPrestamosAnalista');
        var numeroPrestamos = document.getElementById('numeroPrestamos');

        maximoPrestamos.disabled = false;
        maximoPrestamosAnalista.disabled = false;
        numeroPrestamos.disabled = false;

        mesesCapital.disabled = false;
        aniosEmpresa.disabled = false;


    }

    function deshabilitaSimuladorCalculadoraEY() { //MONEXCAMBIOS8 FUNCION PARA HABILITAR LOS ELEMENTOS PARA LA OPCIÓN DE CALCULADORA EY

        var tablacalculadoradatos = document.getElementById('bloqueCalculadoraEYdatos');
        var tablacalculadora = document.getElementById('bloqueCalculadoraEY');
        var porcentajeCalculadoraEY = document.getElementById('bloquePorcentajeCalculadoraEY');
        var bloquefechainicio = document.getElementById('bloquefechainicioEY');
        if (tablacalculadora != null) {
            tablacalculadora.style.display = 'none';
        }
        if (porcentajeCalculadoraEY != null) {
            porcentajeCalculadoraEY.style.display = 'none';
        }
        if (bloquefechainicio != null) {
            bloquefechainicio.style.display = 'none';
        }
        if (tablacalculadoradatos != null) {
            tablacalculadoradatos.style.display = 'none';
        }

    }

</script>
<BR><BR>
<CENTER>
    <TABLE width="70%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion"><B>REGLAS DE LOS PRESTAMOS</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <FORM METHOD="POST" ACTION="definicionPrestamosAceptado.jsp" name="definicionPrestamos">
                    <CENTER>
                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <%if (mensajeTasa != null) {%>
                            <TR>
                                <TD CLASS="instruccion" colspan="2" ALIGN="center"><%=mensajeTasa%></TD>
                            </TR>
                            <%}%>
                            <%if (mensajeComision != null) {%>
                            <TR>
                                <TD CLASS="instruccion" colspan="2" ALIGN="center"><%=mensajeComision%></TD>
                            </TR>
                            <%}%>
                            <%if (mensajeCorreo != null) {%>
                            <TR>
                                <TD CLASS="instruccion" colspan="2" ALIGN="center"><%=mensajeCorreo%></TD>
                            </TR>
                            <%}%>
                            <%if (mensajeOpcionesCombo != null) {%>
                            <TR>
                                <TD CLASS="instruccion" colspan="2" ALIGN="center"><%=mensajeOpcionesCombo%></TD>
                            </TR>
                            <%}%>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" width="800">Admite pr&eacute;stamos:</TD>
                                <TD width="400" align="left">
                                    <SELECT size="1" name="admitePrestamos" onclick="deshabilitarTodo();">
                                        <OPTION selected value="<%=parametros.get("10")%>"><%=parametros.get("10")%></OPTION>
                                            <%if (((String) (parametros.get("10"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value="Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">En el perfil de participantes, se podrá solicitar préstamos:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="participantePrestamos">
                                        <OPTION selected><%=parametros.get("190")%></OPTION>
                                            <%if (((String) (parametros.get("190"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR class="campo">
                                <TD CLASS="campo">Antigüedad en la empresa (empleado):</TD>
                                <TD width="400" align="left"><SELECT size="1" id="aniosEmpresa" name="aniosEmpresa"                                                                     
                                                                     <% if (((String) parametros.get("40")).equals("11")) { %>    
                                                                     disabled
                                                                     <% }%>                      
                                                                     >
                                        <OPTION selected><%=parametros.get("36")%></OPTION>
                                            <%for (int j = 0; j <= 24; j++) {%>
                                        <option><%=j%></option>
                                        <%}%>
                                    </SELECT> meses
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Meses para acumular capital (empresa):</TD>
                                <TD width="200" align="left"><SELECT size="1" id="mesesCapital" name="mesesCapital"
                                                                     <% if (((String) parametros.get("40")).equals("11")) { %>    
                                                                     disabled
                                                                     <% }%>  >

                                        <OPTION selected><%=parametros.get("37")%></OPTION>
                                            <%for (int j = 0; j <= 24; j++) {%>
                                        <option><%=j%></option>
                                        <%}%>
                                    </SELECT></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" >Fecha m&aacute;xima para solicitud pr&eacute;stamos:</TD>
                                <TD><input name="fechamaximaPrestamos" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaMaximaPrestamos)%>" readonly="readonly"><SCRIPT type=""> <!--
                                        if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionPrestamos.fechamaximaPrestamos,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                        }//-->
                                    </SCRIPT></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" >Fecha m&aacute;xima para pago de pr&eacute;stamos:</TD>
                                <TD><input name="fechamaximaPagoPrestamos" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaMaximaPagoPrestamos)%>" readonly="readonly"><SCRIPT type=""> <!--
                                        if (!document.layers) {                          
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionPrestamos.fechamaximaPagoPrestamos,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                        }//-->
                                    </SCRIPT></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" >N&uacute;mero m&aacute;ximo de pr&eacute;stamos:</TD>
                                <TD >
                                    <SELECT  size="1" id="maximoPrestamos" name="maximoPrestamos" 

                                             <% if (((String) parametros.get("40")).equals("11")) { %>    
                                             disabled
                                             <% }%>   

                                             >
                                        <OPTION selected><%=parametros.get("42")%></OPTION>
                                            <%for (int j = 1; j <= 40; j++) {%>
                                        <option><%=j%></option>
                                        <%}%>
                                    </SELECT></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">N&uacute;mero m&aacute;ximo de pr&eacute;stamos (analista):</TD>
                                <TD width="200" align="left"><SELECT id="maximoPrestamosAnalista" size="1" name="maximoPrestamosAnalista" 
                                                                     <% if (((String) parametros.get("40")).equals("11")) { %>    
                                                                     disabled
                                                                     <% }%>  >
                                        <OPTION selected><%=parametros.get("255")%></OPTION>
                                            <%for (int j = 1; j <= 40; j++) {%>
                                        <option><%=j%></option>
                                        <%}%>
                                    </SELECT></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">N&uacute;mero de pr&eacute;stamos simult&aacute;neos:</TD>
                                <TD width="200" align="left"><SELECT size="1" id="numeroPrestamos" name="numeroPrestamos" 
                                                                     <% if (((String) parametros.get("40")).equals("11")) { %>    
                                                                     disabled
                                                                     <% }%>  >
                                        <OPTION selected><%=parametros.get("39")%></OPTION>
                                            <%for (int j = 1; j <= 40; j++) {%>
                                        <option><%=j%></option>
                                        <%}%>
                                    </SELECT></TD>
                            </TR>

                            <TR>
                                <TD CLASS="campo">Conteo de Préstamos entre planes</TD> <%-- Se agregó un nuevo parámetro para que realice el conteo de préstamos a nivel general MONEXCAMBIOS8--%>
                                <TD>
                                    <script type="text/javascript">
                                        <!--
                                        function decisionMaximosPrestamos() {
                                            var elemento = document.getElementById("prestamosentreplanes").value;
                                            if (elemento == "No") {
                                                document.getElementById("prestamosmaximos").style.display = 'none';
                                                /*
                                                 document.getElementById("secRegion").checked = false;
                                                 document.getElementById("secSucursal").checked = false;
                                                 document.getElementById("secNomina").checked = false;
                                                 document.getElementById("secContrato").checked = false;
                                                 document.getElementById("secParticipante").checked = false;
                                                 */
                                            } else {
                                                document.getElementById("prestamosmaximos").style.display = 'block';
                                            }
                                        }
                                        //-->
                                    </script>
                                    <select name="prestamosentreplanes" id="prestamosentreplanes" onChange="decisionMaximosPrestamos()">
                                        <option value="No" <%= parametros.get("264").equals("No") ? "selected" : ""%>>No</option>
                                        <option value="Si" <%= !parametros.get("264").equals("No") ? "selected" : ""%>>Si</option>
                                    </select><br>
                                </TD>
                            </TR>

                            <TR>

                                <TD width="200" align="left">

                                    <div class="campo" id="prestamosmaximos" style="display: block">

                                        N&uacute;mero m&aacute;ximo de pr&eacute;stamos:

                                        <SELECT  size="1" id="maximoPrestamosconteo" name="maximoPrestamosconteo" 

                                                 >
                                            <OPTION selected><%=parametros.get("265")%></OPTION>
                                                <%for (int j = 1; j <= 40; j++) {%>
                                            <option><%=j%></option>
                                            <%}%>
                                        </SELECT>


                                    </div>
                                    <script type="text/javascript">
                                        <!--
                                        decisionMaximosPrestamos();
                                        //-->
                                    </script>

                            </TR>                 
                            <TR>
                                <TD CLASS="campo">Para conteo de pr&eacute;stamos considerar solicitudes de participantes (en su perfil):</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="conteoPrestamos">
                                        <OPTION selected><%=parametros.get("245")%></OPTION>
                                            <%if (((String) (parametros.get("245"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Utilizar Id Préstamo en solicitudes:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="idEnDolicitudes">
                                        <OPTION selected><%=parametros.get("246")%></OPTION>
                                            <%if (((String) (parametros.get("246"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <tr>
                                <td class="campo">Se utilizarán autorizaciones de préstamos: </td>
                                <td width="200" align="left">
                                    <select name="autPrestamos">
                                        <option selected=""><%=parametros.get("254")%></option>
                                        <% if (((String) parametros.get("254")).equals("Si")) { %>
                                        <option value="No">No</option>
                                        <% } else { %>
                                        <option value="Si">Si</option>
                                        <% }%>
                                    </select>
                                </td>
                            </tr>
                            <TR>
                                <TD CLASS="campo">Mec&aacute;nica de cobro de intereses:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="cobroIntereses"  onclick="deshabilitarTasaSobretasa();">
                                        <OPTION selected><%=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]%></OPTION>
                                            <%for (int i = 0; i < mecanicaIntereses.length; i++) {
                                                    if (!mecanicaIntereses[i].equals(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])) {%>
                                        <OPTION><%=mecanicaIntereses[i]%></OPTION>
                                            <%}
                                                }%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Especificaci&oacute;n variable:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="especificacionVariable">
                                        <OPTION selected><%=(String) parametros.get("49")%></OPTION>
                                            <%for (int i = 0; i < mecanicaTasaDiferentePorPrestamo.length; i++) {
                                                    if (!mecanicaTasaDiferentePorPrestamo[i].equals((String) parametros.get("49"))) {%>
                                        <OPTION><%=mecanicaTasaDiferentePorPrestamo[i]%></OPTION>
                                            <%}
                                                }%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Tasa/Sobretasa:</TD>
                                <TD><input type="text" value="<%=parametros.get("8")%>" name="tasa" size="20" onKeypress="LP_data()"></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Periodicidad:</TD>
                                <TD width="200" align="left"><SELECT size="1" name="periodicidad">
                                        <%
                                            for (int i = 0; i < periodic.length; i++) {
                                                String cad = "";
                                                if (parametros.get("69").equals(periodic[i])) {
                                                    cad = "selected";
                                                }%>
                                        <OPTION <%=cad%>><%=periodic[i]%></OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Se capitalizarán intereses de préstamos:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="capitalizarIntereses">
                                        <OPTION selected><%=parametros.get("191")%></OPTION>
                                            <%if (((String) (parametros.get("191"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Se guardaran Historicos de Movimientos de Intereses:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="historicosRetroactivos">
                                        <OPTION selected><%=parametros.get("184")%></OPTION>
                                            <%if (((String) (parametros.get("184"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Modo de cálculo de diferencia de días:</TD>
                                <TD>
                                    <SELECT name="modoDeCalculo">
                                        <OPTION value="0" selected>Modo Inicial</OPTION>
                                        <OPTION value="1" <%if (modoDeCalculo.equals("1")) {%>selected<%}%>>Modo Final</OPTION>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Mostrar cronograma Tipo Infonavit:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="cronogramaInfonavit">
                                        <OPTION selected><%=parametros.get("177")%></OPTION>
                                            <%if (((String) (parametros.get("177"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" width="800">Se segmentará la información de préstamos para (Tasa fija por préstamo)/(Variable N puntos) sobre saldos insolutos:</TD>
                                <TD width="400" align="left">
                                    <SELECT size="1" name="segmentarPrestamos">
                                        <OPTION selected value="<%=parametros.get("168")%>"><%=parametros.get("168")%></OPTION>
                                            <%if (((String) (parametros.get("168"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value="Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" width="800">Se utilizar&aacute; IdPrestamo de la empresa:</TD>
                                <TD width="400" align="left">
                                    <SELECT size="1" name="idPrestamoEmpresa">
                                        <OPTION selected value="<%=parametros.get("254")%>"><%=parametros.get("254")%></OPTION>
                                            <%if (((String) (parametros.get("254"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value="Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo" width="800">Información para Referencias de Préstamos - Fija por Préstamo Saldos Insolutos</TD>
                                <TD width="400" align="left" class="campo">
                                    <%for (int i = 0; i < tiposPrestamos.size(); i++) {
                                            ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo) tiposPrestamos.get(i);
                                    %>
                                    <%=objTipoPrestamo.getId()%> - <%=objTipoPrestamo.getDescripcion()%><br>
                                    <%}%>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Comisi&oacute;n:</TD>
                                <TD><input type="text" value="<%=parametros.get("9")%>" name="comision" size="20" onKeypress="LP_data()"></TD>
                            </TR>
                            <input type="hidden" value="0" name="porcentajeDeducciones">
                            <input type="hidden" value="0" name="porcentajeDeduccionesRespecto">

                            <TR>
                                <TD CLASS="campo">Descontar Intereses del Monto Solicitado:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="descontarIntereses">
                                        <OPTION selected><%=parametros.get("27")%></OPTION>
                                            <%if (((String) (parametros.get("27"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Descontar Comisión del Monto Solicitado:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="descontarComision">
                                        <OPTION selected><%=parametros.get("26")%></OPTION>
                                            <%if (((String) (parametros.get("26"))).equals("Si")) {%>
                                        <OPTION>No</OPTION>
                                            <%} else {%>
                                        <OPTION>Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Repartir Intereses por Anticipado:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="repartirIntereses">
                                        <OPTION selected value = "<%=parametros.get("86")%>"><%=parametros.get("86")%></OPTION>
                                            <%if (((String) (parametros.get("86"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <input type="hidden" name="prestamoAfectaIntFondo" value="No">
                            <TR>
                                <TD CLASS="campo">Distribuir los intereses de los préstamos sin considerar los pr&eacute;stamos (Intereses Devengados por Préstamo - Saldos Brutos):</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="distrIntSinTomarPrestamos">
                                        <OPTION selected value = "<%=parametros.get("76")%>"><%=parametros.get("76")%></OPTION>
                                            <%if (((String) (parametros.get("76"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <%if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {%>
                            <TR>
                                <TD CLASS="campo">Repartir intereses de préstamo a participantes con Aportación <%=(String) parametrosEtiquetas.get("1001")%>:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="intPrestAportPatrimoniales">
                                        <OPTION selected value = "<%=parametros.get("124")%>"><%=parametros.get("124")%></OPTION>
                                            <%if (((String) (parametros.get("124"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <%}%>
                            <TR>
                                <TD CLASS="campo">Dispersion de intereses de pr&eacute;stamos por igual:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="dispersionPorIgual">
                                        <OPTION selected value = "<%=parametros.get("71")%>"><%=parametros.get("71")%></OPTION>
                                            <%if (((String) (parametros.get("71"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Para el parámetro anterior considerar participantes sin saldo de aportaciones:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="dispersionPorIgualATodos">
                                        <OPTION selected value = "<%=parametros.get("118")%>"><%=parametros.get("118")%></OPTION>
                                            <%if (((String) (parametros.get("118"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Repartir intereses al final del fondo:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="repartirInteresesFinFondo">
                                        <OPTION selected value = "<%=parametros.get("72")%>"><%=parametros.get("72")%></OPTION>
                                            <%if (((String) (parametros.get("72"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Repartir intereses de prestamo a participantes con saldo negativo:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="considerarInteresesNegativos">
                                        <OPTION selected value = "<%=parametros.get("73")%>"><%=parametros.get("73")%></OPTION>
                                            <%if (((String) (parametros.get("73"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Porcentaje de Intereses Recibidos por Préstamos a Cuenta de Reserva:</TD>
                                <TD><input type="text" value="<%=parametros.get("152")%>" name="porcentajeIntRecPresFondoContingencia" size="20" onKeypress="LP_data()">%</TD>
                            </TR>

                            <TR>
                                <TD CLASS="campo">Se mostrará la comisión de préstamo en "comisiones":</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="mostrarComisionPrestamoEnComisiones">
                                        <OPTION selected value = "<%=parametros.get("199")%>"><%=parametros.get("199")%></OPTION>
                                            <%if (((String) (parametros.get("199"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>

                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Mensaje a mostrar para solicitudes de Participantes</TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Mensaje:</TD>
                                <TD ><textarea id="elm1" name="elm1" rows="20" cols="150" style="width: 80%"><%=parametros.get("130")%></textarea></TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>

                            <TR>
                                <TD CLASS="campo">Mensaje en la solicitud de pr&eacute;stamos:</TD>
                                <TD><input type="text" value="<%=parametros.get("260")%>" name="msjSolicitudPrestamos" size="80" ></TD>
                            </TR>


                            <TR>
                                <TD CLASS="campo">Mostrar mensaje en secci&oacute;n participantes:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="mostrarMensaje">
                                        <OPTION selected value = "<%=parametros.get("131")%>"><%=parametros.get("131")%></OPTION>
                                            <%=(((String) (parametros.get("131"))).equals("Si")) ? "<OPTION value='No'>No</OPTION>" : "<OPTION value = 'Si'>Si</OPTION>"%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Mostrar el máximo a prestar con centavos:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="mostrarCentavos">
                                        <OPTION selected value = "<%=parametros.get("162")%>"><%=parametros.get("162")%></OPTION>
                                            <%=(((String) (parametros.get("162"))).equals("Si")) ? "<OPTION value='No'>No</OPTION>" : "<OPTION value = 'Si'>Si</OPTION>"%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Para el combo de opciones de pago cuando se accede como participante:</TD>
                                <TD class="2">
                                    <%
                                        int y = 0;
                                        StringTokenizer listaDeOpciones = new StringTokenizer((String) parametros.get("132"), ",");
                                    %>
                                    <fieldset id="fielOpcion">
                                        <%while (listaDeOpciones.hasMoreElements()) {
                                                String nombre = (String) listaDeOpciones.nextToken();

                                        %>
                                        <div>
                                            <input type="checkbox" name="textMensaje<%=y%>" id="textMensaje<%=y%>" <%if (((String) parametros.get("133")).charAt(y) == '1') {%>checked="checked"<%}%>>
                                            <input type="text" value="<%=nombre%>" name="textOpcion" id="textOpcion<%=y%>" size="65" maxlength="100"/>
                                        </div>
                                        <%y++;
                                            }%>
                                    </fieldset>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">1a parte texto confirmación de envío de solicitud:</TD>
                                <TD ><textarea id="elm2" name="elm2" rows="20" cols="150" style="width: 80%"><%=parametros.get("174")%></textarea></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">2a parte texto confirmación de envío de solicitud:</TD>
                                <TD ><textarea id="elm3" name="elm3" rows="20" cols="150" style="width: 80%"><%=parametros.get("175")%></textarea></TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>



                            <TR>
                                <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Informaci&oacute;n para enviar correo de notificaci&oacute;n de solicitudes de pr&eacute;stamos</TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD class="2" colspan="2" >
                                    <%
                                        int x = 0;
                                        String parametroNum125 = (String) parametros.get("125");
                                        StringTokenizer listaDeNombresPromotores = new StringTokenizer(parametroNum125, ",");
                                    %>
                                    <fieldset id="fielPromotor" style="background:#C9E0ED" >
                                        <%while (listaDeNombresPromotores.hasMoreElements()) {
                                                String nombre = (String) listaDeNombresPromotores.nextToken();
                                                x++;
                                        %>
                                        <div>
                                            <input type="image" src="../imagenes/personal.gif" >
                                            <input type="text" value="<%=nombre.trim()%>" name="textPromotor" id="textPromotor<%=x%>" size="40" maxlength="50"/>
                                            <input  type="image" value="Borrar" name="borrarPromotor" id="<%=x%>" onclick='return borrarComponentePromotor(this.id)' src="../imagenes/button_cancel.gif">
                                            <input  type="image" value="Activar" name="activar<%=x%>" id="activar<%=x%>" onclick='return activarComponentePromotor(this.name)' src="../imagenes/button_ok.gif">
                                        </div>
                                        <%}%>
                                    </fieldset>
                                </TD>
                            </TR>
                            <TR>
                                <TD class="2"><input type="button" value="Agregar" onClick="crearPromotor(this)" ></TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Mec&aacute;nica para pr&eacute;stamos diferentes del monto actual</TD>
                            </TR>
                            <TR>
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Se validará una mecánica de límite de préstamos:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="prestamosMayores" onchange="deshabilitarMayores();">
                                        <OPTION selected value = "<%=parametros.get("41")%>"><%=parametros.get("41")%></OPTION>
                                            <%if (((String) (parametros.get("41"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Los montos m&aacute;ximos se aplicar&aacute;n por pr&eacute;stamo:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="validarXPrestamo" onchange="deshabilitarMayores();">
                                        <OPTION selected value = "<%=parametros.get("136")%>"><%=parametros.get("136")%></OPTION>
                                            <%if (((String) (parametros.get("136"))).equals("Si")) {%>
                                        <OPTION value="No">No</OPTION>
                                            <%} else {%>
                                        <OPTION value = "Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>

                            <TR>
                                <TD CLASS="campo" colspan="2">Mec&aacute;nica de pr&eacute;stamos con límites:</TD>
                            </TR>
                            <%for (int i = 0; i < sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES.length; i++) {
                                    if (!sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals(sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[Integer.parseInt((String) parametros.get("40"))])) {%>
                            <TR>
                                <TD width="700" align="left" CLASS="campo">
                                    <label>&nbsp;&nbsp;&nbsp;&nbsp;<input name="mecanicaPrestamosMayores" type="radio" value="<%=sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i]%>" onclick="
                                                                          <% if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Simulador préstamos ordinarios")) {%>
                                            habilitaSimulador();
                                                                          <%   } else {%>
                                            deshabilitaSimulador();
                                                                          <%}//MONEXCAMBIOS8 CAMBIOS AL MOMENTO DE SELECCIONAR LA OPCION DE CALCULADORA EY SE ABREN OTROS CAMPOS PARA EL NUEVO CALNEDARIO Y LAS QUINCENAS %>
                                                                          <% if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Calculadora E|Y")) {%>
                                            habilitaSimuladorCalculadoraEY(); // MONEXCAMBIOS8 SE OCUPA LA NUEVA FUNCION PARA HABILITAR LOS ELEMENTOS 
                                                                          <%   } else {%>
                                            deshabilitaSimuladorCalculadoraEY(); //MONEXCAMBIOS8 SE OCUPA LA NUEVA OPCIÓN PARA DESHABILITAR LOS ELEMENTOS
                                                                          <%}%>
                                                                          "                       

                                                                          /><%=sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i]%></label>
                                </TD>
                                <%if (i == 0) {%>
                                <TD><input type="text" value="<%=(String) parametros.get("43")%>" name="opcionPrestamo43" size="20" onKeypress="LP_data()"></TD>
                                    <%} else if (i == 1) {%>
                                <TD><input type="text" value="<%=(String) parametros.get("44")%>" name="opcionPrestamo44" size="20" onKeypress="LP_data()"></TD>
                                    <%} else if (i == 2) {%>
                                <TD><input type="text" value="<%=(String) parametros.get("45")%>" name="opcionPrestamo45" size="20" onKeypress="LP_data()"></TD>
                                    <%} else if (i == sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES.length - 6) {%>
                                <TD><input type="text" value="<%=(String) parametros.get("98")%>" name="opcionPrestamo98" size="20" onKeypress="LP_data()"></TD>
                                    <%}%>
                                    <%
                                        if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Simulador préstamos ordinarios")) {

                                    %>
                            <TR style="display:none" id="comodinLinea" > 
                                <TD align="right" width="700" class="2">&nbsp;</TD> 
                            </TR> 
                            <TD style="display:none" id="LabelmaxGarantia" align="right" CLASS="campo">N&uacute;mero m&aacute;ximo de pr&eacute;stamos (GARANTIA):</TD>
                            <TD >
                                <SELECT style="display:none"  id="maxGarantia" name="maxGarantia" >
                                    <OPTION selected value = "<%=parametros.get("256")%>"><%=parametros.get("256")%></OPTION>

                                    <% for (int varNum = 0; varNum < 10; varNum++) {%>
                                    <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                    <%}%>
                                </SELECT>
                            </TD> 

                            <TR style="display:none" id="comodinLinea1">
                                <TD class="2">&nbsp;</TD>
                            </TR>
                            <TD style="display:none" id="LabelmaxOrdinarios" align="right"  CLASS="campo">N&uacute;mero m&aacute;ximo de pr&eacute;stamos (ORDINARIOS):</TD>
                            <TD >
                                <SELECT style="display:none" id="maxOrdinarios" name="maxOrdinarios" >
                                    <OPTION selected value = "<%=parametros.get("257")%>"><%=parametros.get("257")%></OPTION>

                                    <% for (int varNum = 0; varNum < 10; varNum++) {%>
                                    <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                    <%}%>
                                </SELECT>
                            </TD>  
                            <TR style="display:none" id="comodinLinea2">
                                <TD class="2">&nbsp;</TD>
                            </TR>

                            <TD style="display:none" id="LabeltiempoEmpresa" align="right"  CLASS="campo">Tiempo en la empresa</TD>
                            <TD style="display:none" id="LabeltiempoEmpresa2" >
                                <SELECT style="display:none" id="tiempoEmpresa" name="tiempoEmpresa" >
                                    <OPTION selected value = "<%=parametros.get("258")%>"><%=parametros.get("258")%></OPTION>

                                    <% for (int varNum = 1; varNum < 17; varNum++) {%>
                                    <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                    <%}%>
                                </SELECT> a&ntilde;os
                            </TD> 
                            <TR style="display:none" id="comodinLinea3">
                                <TD class="2">&nbsp;</TD>
                            </TR> 
                            <TD style="display:none"  id="LabeltiempoCaja" align="right"  CLASS="campo">Tiempo en la caja</TD>
                            <TD class="campo" style="display:none" id="LabeltiempoCaja2">
                                <SELECT style="display:none" id="tiempoCaja" name="tiempoCaja" >
                                    <OPTION selected value = "<%=parametros.get("259")%>"><%=parametros.get("259")%></OPTION>

                                    <% for (int varNum = 0; varNum < 25; varNum++) {%>
                                    <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                    <%}%>
                                </SELECT> meses
                            </TD> 

                            <%  } else if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Calculadora E|Y")) { //MONEXCAMBIOS8 en caso que se seleccione se vean las nuevas opciones para configurar la calculadora EY--%>
                            <TR id="bloquePorcentajeCalculadoraEY" style="display: none" CLASS="campo">

                                <TD CLASS="campo">L&iacute;mite de Sueldo(a,b):</TD>
                                <TD><input type="text" value="<%=parametros.get("267")%>" name="bloquePorcentajeCalculadoraEY" id="bloquePorcentajeCalculadoraEY" size="20" CLASS="campo">%</TD> <%-- MONEXCAMBIOS8 NUEVO PARAMETRO EN DONDE SE GUARDARÁ EL PORCENTAJE QUE SE USARÁ PARA LA CALCULADORA EY --%>

                            </TR>
                            <TR  BGCOLOR="#FFFFFF" id="bloqueCalculadoraEY" style="display: none" align="center" CLASS="campo"> <%--MONEXCAMBIOS8 AQUÍ EMPIEZA EL PRIMER BLOQUE(TABLA) EN LA QUE SE PONDRÁ LA ANTIGUEDAD, FECHA INICIAL Y FINAL   --%>
                                <%--TODO LO QUE ESTÁ PENDIENTE ES GUARDAR POR BLOQUES LA ANTIGUEDAD, FECHA INICIAL Y FINAL EN LA BD EN EL PARAMETRO 266--%>
                                <%--LOS BLOQUES SE CONFORMARÁN POR EJEMPLO 6-12-1,13-15-1.5,16-24-2.5,25-*-3 "
                                    OCUPANDO.split(","). SE OBTIENE EL ARREGLO DE CADA UNA DE LAS 4 LINEAS.
                                       Y PARA CADA UN HACEMOS SPLIT PARA OBTENER EL ARREGLO EN DONDE [0] es el inicio [1] es el final y [2] es el valor.--%>
                                <TD>
                                    <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%" CLASS="campo">
                                        <tr CLASS="campo">
                                            <td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="3" width="30%">Antig&uuml;edad</td>
                                        </tr>
                                        <tr CLASS="campo">
                                            <td>&nbsp;</td>
                                        </tr>
                                        <tr CLASS="campo">
                                            <td BGCOLOR="#1369A2" CLASS="Subseccion2">Inicial</td>
                                            <td BGCOLOR="#1369A2" CLASS="Subseccion2">Final</td>
                                            <td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="2" width="30%">L&iacute;mite de Pr&eacute;stamo</td>
                                        </tr>
                                        <tr CLASS="campo">
                                            <td  align="left" >

                                                <input type="text" align="left" maxlength="2" size="3" name="MesInicial1" value="<%=inicioFinLimiteEY[0]%>"/>
                                            </td>
                                            <td  align="left" ><input type="text" align="left" maxlength="2" size="3" name="MesFinal1" value="<%=inicioFinLimiteEY[1]%>"/></td>
                                            <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" name="LimitePrestamo1" value="<%=inicioFinLimiteEY[2]%>"/></td>
                                        </tr>
                                        <tr CLASS="campo" id="bloqueCalculadoraEY_2">
                                            <td  align="left" >

                                                <input type="text" align="left" maxlength="2" size="3" id="MesInicial2" name="MesInicial2" value="<%=inicioFinLimiteEY[3]%>"/>
                                            </td>
                                            <td  align="left" ><input type="text" align="left" maxlength="2" size="3" id="MesFinal2" name="MesFinal2" value="<%=inicioFinLimiteEY[4]%>"/></td>
                                            <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" id="LimitePrestamo2" name="LimitePrestamo2" value="<%=inicioFinLimiteEY[5]%>"/></td>
                                        </tr>
                                        <tr CLASS="campo" id="bloqueCalculadoraEY_3">
                                            <td  align="left" >

                                                <input type="text" align="left" maxlength="2" size="3" id="MesInicial3" name="MesInicial3" value="<%=inicioFinLimiteEY[6]%>"/></td>
                                            <td  align="left" ><input type="text" align="left" maxlength="2" size="3" id="MesFinal3" name="MesFinal3" value="<%=inicioFinLimiteEY[7]%>"/>
                                            </td>
                                            <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" id="LimitePrestamo3" name="LimitePrestamo3" value="<%=inicioFinLimiteEY[8]%>"/></td>
                                        </tr>
                                        <tr CLASS="campo" id="bloqueCalculadoraEY_4">
                                            <td  align="left" >

                                                <input type="text" align="left" maxlength="2" size="3" id="MesInicial4" name="MesInicial4" value="<%=inicioFinLimiteEY[9]%>"/>
                                            </td>
                                            <td  align="left" ><input type="text" align="left" maxlength="2" size="3" id="MesFinal4" name="MesFinal4" value="<%=inicioFinLimiteEY[10]%>"/></td>
                                            <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" id="LimitePrestamo4" name="LimitePrestamo4" value="<%=inicioFinLimiteEY[11]%>"/></td>
                                        </tr>
                                        <tr CLASS="campo">
                                            <td  align="left" >

                                                <input type="text" align="left" maxlength="2" size="3" name="MesInicial5" value="<%=inicioFinLimiteEY[12]%>"/>
                                            </td>
                                            <td></td>
                                            <td align="right"><input type="text" align="left" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" name="LimitePrestamo5" value="<%=inicioFinLimiteEY[15]%>"/></td>
                                        </tr>
                                        <tr CLASS="campo">
                                        <button CLASS="campo" type="button" onclick="agregarRenglonDeLimite()">Agregar</button>
                                        <button CLASS="campo" type="button" onclick="ocultarRenglonDeLimite()">Eliminar</button>
                            </tr>
                        </table>
                        </TD>

                        </TR> <%-- AQUI TERMINA EL BLOQUE DE LA PRIMERA TABLA PARA PONER ANTIGUEDAD, FECHA INICIAL Y FINAL DE LA CALCULADORA EY --%>

                        <TR  BGCOLOR="#FFFFFF" id="bloqueCalculadoraEYdatos" style="display: none" CLASS="campo"> <%--MONEXCAMBIOS8 AQUÍ EMPIEZA EL PRIMER BLOQUE(TABLA) EN LA QUE SE PONDRÁ LA ANTIGUEDAD, FECHA INICIAL Y FINAL   --%>


                            <TD>
                                <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                                    <tr CLASS="campo">
                                    </tr>
                                    <tr CLASS="campo">
                                        <td ></td>
                                    </tr>
                                </table>
                            </TD>
                        </TR> <%-- AQUI TERMINA EL BLOQUE DE LA PRIMERA TABLA PARA PONER ANTIGUEDAD, FECHA INICIAL Y FINAL DE LA CALCULADORA EY --%>
                        <TR id="bloquefechainicioEY" style="display: none" CLASS="campo">
                            <TD>
                                <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%" CLASS="campo">

                                    <tr>
                                        <TD  align="left" CLASS="campo" >Fecha inicial:</TD>
                                        <TD><input name="fechainicial" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaInicialCalculadoraEY)%>" readonly="readonly" align="left"><SCRIPT type=""> <!--
                                                if (!document.layers) {                                
                                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionPrestamos.fechainicial,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                }//--> 
                                            </SCRIPT></TD>

                                    </tr>

                                    <%for (int contquincenas = 0; contquincenas < quincenas.length; contquincenas++) { // MONEXCAMBIOS8 ES EL FOR PARA RECORRER LAS FECHAS QUE SE TIENEN EN EL PARAMETRO 269
                                            int conteoQuincenas = contquincenas + 1; //MONEXCAMBIOS8 ES LA VARIABLE PARA QUE SE CAMBIE EL NOMBRE DE CADA QUINCENA Y PODER IDENTIFICARLOS AL MOMENTO DE GUARDARLOS 
                                            ParametroQuincneas = (String) parametros.get("269"); //LA VARIABLE QUE GUARDA LAS FECHAS DE LAS QUINCENAS%>

                                    <tr>
                                        <TD  align="left" CLASS="campo" >Quincena <%=conteoQuincenas%></TD> <%-- MONEXCAMBIOS8 conteoQuincenas ES LA VARIABLE QUE NOS SIRVE PARA IDENTIFICAR Y PARA QUE EN CADA ELEMENTO DEL FOR CAMBIE EL NOMBRE DE LAS QUINCENAS--%>
                                        <TD><input name="quincenasCalculadoraEY<%=conteoQuincenas%>" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) quincenas[contquincenas]))%>" readonly="readonly" align="left"><SCRIPT type=""> <!--

                                                if (!document.layers) {
                                                // ESTE BLOQUE DE CÓDIGO SE CREA UNA VARIABLE PARA IDENTIFICAR EL NOMBRE DE CADA BOTON Y QUE CADA UNO SEA DIFERENTE

                                                //EL PROBLEMA ES QUE POR EL FOR ESTÁ IMPRIMIENDO 20 BOTONES EN CAA FECHA, EL BOTON 2 MODIFICA LA FECHA 2 Y ASI SUCESIVAMENTE, SE PROBÓ SIN EL FOR
                                                //PERO COMO LA VARIABLE conteoQuincenas ESTÁ FUERA DEL IF NO LA TOMA EN CUENTA
                                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionPrestamos.quincenasCalculadoraEY<%=conteoQuincenas%>,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />");
                                                }


                                                //-->
                                            </SCRIPT></TD>

                                    </tr>



                                    <%}%>
                                </TABLE>
                            </TD>

                            <%  } %>

                        </TR>



                        <%} else {%>
                        <TR>
                            <TD width="700" align="left" CLASS="campo">
                                <label>&nbsp;&nbsp;&nbsp;&nbsp;<input name="mecanicaPrestamosMayores" type="radio" value="<%=sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i]%>" 
                                                                      onclick="<% if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Simulador préstamos ordinarios")) {%>
                                                habilitaSimulador();
                                                                      <%   } else {%>
                                                deshabilitaSimulador();
                                                                      <%}%>
                                                                      <% if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Calculadora E|Y")) {%>
                                                habilitaSimuladorCalculadoraEY();
                                                                      <%   } else {%>
                                                deshabilitaSimuladorCalculadoraEY();
                                                                      <%}%>
                                                                      " checked="checked"
                                                                      /><%=sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i]%></label>
                            </TD>

                            <%
                                if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Simulador préstamos ordinarios")) {

                            %>
                        <TR > 
                            <TD align="right" width="700" class="2">&nbsp;</TD> 
                        </TR> 
                        <TD  id="LabelmaxGarantia" align="right" CLASS="campo">N&uacute;mero m&aacute;ximo de pr&eacute;stamos (GARANTIA):</TD>
                        <TD >
                            <SELECT  id="maxGarantia" name="maxGarantia" >
                                <OPTION selected value = "<%=parametros.get("256")%>"><%=parametros.get("256")%></OPTION>

                                <% for (int varNum = 0; varNum < 10; varNum++) {%>
                                <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                <%}%>
                            </SELECT>
                        </TD>  

                        <TR  id="comodinLinea1"> 
                            <TD align="right" width="700" class="2">&nbsp;</TD> 
                        </TR> 


                        <TD  id="LabelmaxOrdinarios" align="right"  CLASS="campo">N&uacute;mero m&aacute;ximo de pr&eacute;stamos (ORDINARIOS):</TD>
                        <TD >
                            <SELECT id="maxOrdinarios" name="maxOrdinarios" >
                                <OPTION selected value = "<%=parametros.get("257")%>"><%=parametros.get("257")%></OPTION>

                                <% for (int varNum = 0; varNum < 10; varNum++) {%>
                                <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                <%}%>
                            </SELECT>
                        </TD>  
                        <TR  id="comodinLinea2"> 
                            <TD align="right" width="700" class="2">&nbsp;</TD> 
                        </TR> 

                        <TD  id="LabeltiempoEmpresa" align="right"  CLASS="campo">Tiempo en la empresa</TD>
                        <TD id="LabeltiempoEmpresa2" >
                            <SELECT id="tiempoEmpresa" name="tiempoEmpresa" >
                                <OPTION selected value = "<%=parametros.get("258")%>"><%=parametros.get("258")%></OPTION>

                                <% for (int varNum = 1; varNum < 16; varNum++) {%>
                                <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                <%}%>
                            </SELECT> a&ntilde;os
                        </TD> 

                        <TR  id="comodinLinea3"> 
                            <TD align="right" width="700" class="2">&nbsp;</TD> 
                        </TR> 


                        <TD  id="LabeltiempoCaja" align="right"  CLASS="campo">Tiempo en la caja</TD>
                        <TD id="LabeltiempoCaja2">
                            <SELECT id="tiempoCaja" name="tiempoCaja" >
                                <OPTION selected value = "<%=parametros.get("259")%>"><%=parametros.get("259")%></OPTION>

                                <% for (int varNum = 0; varNum < 25; varNum++) {%>
                                <OPTION value = "<%=varNum%>"><%=varNum%></OPTION>

                                <%}%>
                            </SELECT> meses
                        </TD> 


                        <%  } else if (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i].equals("Calculadora E|Y")) {%>
                        <TR id="bloquePorcentajeCalculadoraEY" >

                            <TD CLASS="campo">L&iacute;mite de Sueldo(a,b):</TD>
                            <TD><input type="text" value="<%=parametros.get("267")%>" name="bloquePorcentajeCalculadoraEY" id="bloquePorcentajeCalculadoraEY" size="20">%</TD>

                        </TR>
                        <TR  BGCOLOR="#FFFFFF" id="bloqueCalculadoraEY"  align="center">
                            <TD>
                                <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                                    <tr CLASS="campo">
                                        <td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="3" width="30%">Antig&uuml;edad</td>

                                    </tr>
                                    <tr CLASS="campo">


                                    </tr>
                                    <tr CLASS="campo">
                                        <td BGCOLOR="#1369A2" CLASS="Subseccion2">Inicial</td>
                                        <td BGCOLOR="#1369A2" CLASS="Subseccion2">Final</td>
                                        <td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="2" width="30%">L&iacute;mite de Pr&eacute;stamo</td>
                                    </tr>
                                    <tr CLASS="campo">


                                        <td  align="left" ><input type="text" align="left" maxlength="2" size="3" name="MesInicial1" value="<%=inicioFinLimiteEY[0]%>"/></td>
                                        <td  align="left" ><input type="text" align="left" maxlength="2" size="3" name="MesFinal1" value="<%=inicioFinLimiteEY[1]%>"/></td>

                                        <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" name="LimitePrestamo1" value="<%=inicioFinLimiteEY[2]%>"/></td>


                                    </tr>
                                    <tr CLASS="campo" id="bloqueCalculadoraEY_2">
                                        <td  align="left" >

                                            <input type="text" align="left" maxlength="2" size="3" id="MesInicial2" name="MesInicial2" value="<%=inicioFinLimiteEY[3]%>"/>
                                        </td>
                                        <td  align="left" ><input type="text" align="left" maxlength="2" size="3" id="MesFinal2" name="MesFinal2" value="<%=inicioFinLimiteEY[4]%>"/></td>
                                        <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" id="LimitePrestamo2" name="LimitePrestamo2" value="<%=inicioFinLimiteEY[5]%>"/></td>
                                    </tr>
                                    <tr CLASS="campo" id="bloqueCalculadoraEY_3">
                                        <td  align="left" >

                                            <input type="text" align="left" maxlength="2" size="3" id="MesInicial3" name="MesInicial3" value="<%=inicioFinLimiteEY[6]%>"/></td>
                                        <td  align="left" ><input type="text" align="left" maxlength="2" size="3" id="MesFinal3" name="MesFinal3" value="<%=inicioFinLimiteEY[7]%>"/>
                                        </td>
                                        <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" id="LimitePrestamo3" name="LimitePrestamo3" value="<%=inicioFinLimiteEY[8]%>"/></td>
                                    </tr>
                                    <tr CLASS="campo" id="bloqueCalculadoraEY_4">
                                        <td  align="left" >

                                            <input type="text" align="left" maxlength="2" size="3" id="MesInicial4" name="MesInicial4" value="<%=inicioFinLimiteEY[9]%>"/>
                                        </td>
                                        <td  align="left" ><input type="text" align="left" maxlength="2" size="3" id="MesFinal4" name="MesFinal4" value="<%=inicioFinLimiteEY[10]%>"/></td>
                                        <td align="right"><input type="text" align="right" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" id="LimitePrestamo4" name="LimitePrestamo4" value="<%=inicioFinLimiteEY[11]%>"/></td>
                                    </tr>

                                    <tr CLASS="campo">
                                        <td  align="left" ><input type="text" align="left" maxlength="2" size="3" name="MesInicial5" value="<%=inicioFinLimiteEY[12]%>"/></td>
                                        <td></td>
                                        <td align="right"><input type="text" align="left" maxlength="4" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" name="LimitePrestamo5" value="<%=inicioFinLimiteEY[15]%>"/></td>
                                    </tr>
                                    <tr CLASS="campo">
                                    <button  CLASS="campo" type="button" onclick="agregarRenglonDeLimite()">Mostrar</button>
                                   
                                    <button   CLASS="campo" type="button" onclick="ocultarRenglonDeLimite()">Eliminar</button>
                        </TR>
                        </table>
                        </TD>

                        <TR  BGCOLOR="#FFFFFF" id="bloqueCalculadoraEYdatos" > <%--MONEXCAMBIOS8 AQUÍ EMPIEZA EL PRIMER BLOQUE(TABLA) EN LA QUE SE PONDRÁ LA ANTIGUEDAD, FECHA INICIAL Y FINAL   --%>

                            <TD>

                            </TD>
                        </TR>
                        <TR id="bloquefechainicioEY">
                            <TD>
                                <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">

                                    <tr>
                                        <TD  align="left" CLASS="campo" >Fecha inicial:</TD>
                                        <TD><input name="fechainicial" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaInicialCalculadoraEY)%>" readonly="readonly" align="left"><SCRIPT type=""> <!--
                                                if (!document.layers) {                                
                                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionPrestamos.fechainicial,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                }//-->
                                            </SCRIPT></TD>

                                    </tr>

                                    <%for (int contquincenas = 0; contquincenas < quincenas.length; contquincenas++) {
                                            int conteoQuincenas = contquincenas + 1;
                                            ParametroQuincneas = (String) parametros.get("269");%>

                                    <tr>
                                        <TD  align="left" CLASS="campo" >Quincena <%=conteoQuincenas%></TD>
                                        <TD><input name="quincenasCalculadoraEY<%=conteoQuincenas%>" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) quincenas[contquincenas]))%>" readonly="readonly" align="left"><SCRIPT type=""> <!--
                                                if (!document.layers) {


                                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionPrestamos.quincenasCalculadoraEY<%=conteoQuincenas%>,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />");
                                                } 
                                                //-->
                                            </SCRIPT></TD>

                                    </tr>



                                    <%}%>
                                </TABLE>
                            </TD>

                        </TR>


                        <%
                        } else {  %>


                        <%
                            }
                        %>
                        <%if (i == 0) {%>
                        <TD><input type="text" value="<%=(String) parametros.get("43")%>" name="opcionPrestamo43" size="20" onKeypress="LP_data()"></TD>
                            <%} else if (i == 1) {%>
                        <TD><input type="text" value="<%=(String) parametros.get("44")%>" name="opcionPrestamo44" size="20" onKeypress="LP_data()"></TD>
                            <%} else if (i == 2) {%>
                        <TD><input type="text" value="<%=(String) parametros.get("45")%>" name="opcionPrestamo45" size="20" onKeypress="LP_data()"></TD>
                            <%} else if (i == sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES.length - 6) {%>
                        <TD><input type="text" value="<%=(String) parametros.get("98")%>" name="opcionPrestamo98" size="20" onKeypress="LP_data()"></TD>
                            <%}%>
                        </TR>
                        <%}%>
                       
                        <%}%>
                        <TR>
                            <TD class="2">&nbsp;</TD>
                        </TR>


                        <TR>
                            <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Aplicabilidad de Reglas</TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Se validarán las reglas de préstamos:</TD>
                            <TD width="200" align="left">
                                <SELECT size="1" name="cumplirReglas">
                                    <OPTION selected><%=parametros.get("60")%></OPTION>
                                        <%if (((String) (parametros.get("60"))).equals("Si")) {%>
                                    <OPTION>No</OPTION>
                                        <%} else {%>
                                    <OPTION>Si</OPTION>
                                        <%}%>
                                </SELECT>
                            </TD>
                        </TR>
                        <TR>
                            <TD colspan="2">&nbsp;</TD>
                        </TR>
                        <TR>
                            <TD ALIGN="CENTER" colspan="2">
                                <A HREF="javascript:enviar();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>&nbsp;&nbsp;
                                <A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                            </TD>
                        </TR>
                        </TABLE>
                    </CENTER>
                </FORM>
            </TD>
        </TR>
    </TABLE>
</CENTER>
                                <BR><BR><BR><BR><BR>
                                         <script language="Javascript">
                            function ready(callback){
                                // in case the document is already rendered
                                if (document.readyState!='loading') callback();
                                    // modern browsers
                                else if (document.addEventListener) document.addEventListener('DOMContentLoaded', callback);
                                    // IE <= 8
                                else document.attachEvent('onreadystatechange', function(){
                                    if (document.readyState=='complete') callback();
                                });
                            }




                            var contadorRenglonesDeLimites = 1;
                            ready(function(){
                                mostrarRenglonesDeLimites();
                               
                            });

                            function mostrarRenglonesDeLimites() {
                                var bloqueCalculadoraEY2 = document.getElementById('bloqueCalculadoraEY_2');
                                var bloqueCalculadoraEY3 = document.getElementById('bloqueCalculadoraEY_3');
                                var bloqueCalculadoraEY4 = document.getElementById('bloqueCalculadoraEY_4');
                            <%if (parametroInicioFinLimiteEY != null) {%>

                            <%if (inicioFinLimiteEY[3].equals("0") && inicioFinLimiteEY[4].equals("0") && inicioFinLimiteEY[5].equals("0")) {%>
                                bloqueCalculadoraEY2.style.display = 'none';
                               
                            <%} else {%>
                                bloqueCalculadoraEY2.style.display = '';
                                contadorRenglonesDeLimites++;
                                 //alert("VALOR DE LOS RENGLONES DE LOS LÍMITES primer bloque: "+contadorRenglonesDeLimites);
                            <%}%>

                            <%if (inicioFinLimiteEY[6].equals("0") && inicioFinLimiteEY[7].equals("0") && inicioFinLimiteEY[8].equals("0")) {%>
                                bloqueCalculadoraEY3.style.display = 'none';
                                
                            <%} else {%>
                                bloqueCalculadoraEY2.style.display = '';
                                contadorRenglonesDeLimites++;
                               // alert("VALOR DE LOS RENGLONES DE LOS LÍMITES segundo bloque: "+contadorRenglonesDeLimites);
                            <%}%>

                            <%if (inicioFinLimiteEY[9].equals("0") && inicioFinLimiteEY[10].equals("0") && inicioFinLimiteEY[11].equals("0")) {%>
                                bloqueCalculadoraEY4.style.display = 'none';
                                 
                            <%} else {%>
                                bloqueCalculadoraEY2.style.display = '';
                                contadorRenglonesDeLimites++;
                                //alert("VALOR DE LOS RENGLONES DE LOS LÍMITES tercer bloque: "+contadorRenglonesDeLimites);
                            <%}%>

                            <%}%>
                            }

                            function agregarRenglonDeLimite() {
                             
                                if (contadorRenglonesDeLimites < 4) {
                                   
                                   contadorRenglonesDeLimites++;
                                    var bloqueCalculadoraEYAdd = document.getElementById('bloqueCalculadoraEY_' + contadorRenglonesDeLimites);              
                                    bloqueCalculadoraEYAdd.style.display = '';
                                   
                                }
                            }

                            function ocultarRenglonDeLimite() {
                             
                                if (contadorRenglonesDeLimites > 1) {
                                    
                                    <%if (inicioFinLimiteEY[3].equals("0") && inicioFinLimiteEY[4].equals("0") && inicioFinLimiteEY[5].equals("0")) {%>
                                               
                                                var bloqueCalculadoraEYAdd = document.getElementById('bloqueCalculadoraEY_2');
                                bloqueCalculadoraEYAdd.style.display = 'none';                               
                                    document.getElementById('MesInicial2').value = "0";
                                    document.getElementById('MesFinal2').value = "0";
                                    document.getElementById('LimitePrestamo2').value = "0";
                                    contadorRenglonesDeLimites--;
                                
                                 <%}%>
                                 //2
                                   <%if (inicioFinLimiteEY[6].equals("0") && inicioFinLimiteEY[7].equals("0") && inicioFinLimiteEY[8].equals("0")) {%>
                                       
                              var bloqueCalculadoraEYAdd = document.getElementById('bloqueCalculadoraEY_3');                                                         
                                    bloqueCalculadoraEYAdd.style.display = 'none';
                                    document.getElementById('MesInicial3').value = "0";
                                    document.getElementById('MesFinal3').value = "0";
                                    document.getElementById('LimitePrestamo3').value = "0";
                                    contadorRenglonesDeLimites--;
                                
                                 <%}%>
                                 //3
                                   <%if (inicioFinLimiteEY[9].equals("0") && inicioFinLimiteEY[10].equals("0") && inicioFinLimiteEY[11].equals("0")) {%>
                                  
                              var bloqueCalculadoraEYAdd = document.getElementById('bloqueCalculadoraEY_4');                                                      
                                    bloqueCalculadoraEYAdd.style.display = 'none';
                                    document.getElementById('MesInicial4').value = "0";
                                    document.getElementById('MesFinal4').value = "0";
                                    document.getElementById('LimitePrestamo4').value = "0";
                                    contadorRenglonesDeLimites--;
                                
                                 <%}%>
                            }
                            }
                            
                            

                        </script>
<%@ include file="../operacion/base.jsp"%>