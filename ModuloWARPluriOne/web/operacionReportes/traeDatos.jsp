<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%
String colores[] = {"0000FF","FF0000",		"00FF00",		"FFFF00",		"00FFFF",		"FF00FF",		"CCCCCC",		"CC0000",
		"00CC00",		"0000CC",		"CCCC00",		"00CCCC",		"CC00CC",		"999999",		"FF0058",		"00FF58",
		"5800FF",		"FFFF58",		"58FFFF",		"FF58FF",		"CCCC58",		"CC0058",		"00CC58",		"5800CC",
		"CCCC58",		"58CCCC",		"CC58CC",		"995858",		"FF0000",		"00FF00",		"0000FF",		"FFFF00",
		"00FFFF",		"FF00FF",		"CCCCCC",		"CC0000",		"00CC00",		"0000CC",		"CCCC00",		"00CCCC",
		"CC00CC",		"999999",		"FF0058",		"00FF58",		"5800FF",		"FFFF58",		"58FFFF",		"FF58FF",
		"CCCC58",		"CC0058",		"00CC58",		"5800CC",		"CCCC58",		"58CCCC",		"CC58CC",		"995858"};

String plan_usuario = request.getParameter("plan_usuario");
int indice = plan_usuario.indexOf('_');
String tipoPlan = plan_usuario.substring(0,indice);
String idUsuario = plan_usuario.substring(indice+1);

Vector grupos = new Vector();

if(idUsuario==null || idUsuario.equals("0")){
  grupos	= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGruposDeUnPlan(tipoPlan);
}else{
  ObjUsuario objUsuario = new ObjUsuario();
  objUsuario.setTipo(2);
  objUsuario.setIdUsuario(Integer.parseInt(idUsuario));
  grupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGruposParaUsuario(objUsuario, tipoPlan);
}

String [] datosMecanicaIntereses = new String []{"Tasa variable por anticipado", "Tasa fija por anticipado", "Tasa fija por préstamo por anticipado", "Monto por préstamo por anticipado", "Tasa variable sobre saldos insolutos", "Tasa fija sobre saldos insolutos", "Tasa fija por préstamo sobre saldos insolutos", "Tasa fija por anticipado sobre saldos insolutos", "Tasa Lineal Global","Monto de Interes Acumulado", "No piden Prestamo"};
int [] valoresMecanicaIntereses = new int[datosMecanicaIntereses.length];

for(int i=0; i<grupos.size();i++){
  ObjGrupo grupo = (ObjGrupo) grupos.elementAt(i);
  Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
  //System.out.println("grupo:"+grupo.getIdGrupo()+", mecanicaIntereses="+((String)parametros.get("34")));
  if(((String)parametros.get("34"))!=null){
    int mecanicaIntereses = 0;
    try{
    mecanicaIntereses = Integer.parseInt((String)parametros.get("34"));
    valoresMecanicaIntereses[mecanicaIntereses]++;
    }catch(NumberFormatException nfe){
      valoresMecanicaIntereses[8]++;
      nfe.printStackTrace();
    }
  }else valoresMecanicaIntereses[8]++;
}

%>
<?xml version="1.0" encoding="UTF-8"?>
<graph  wallThickness='40' cameraY='40' startRotationAngle='160' endRotationAngle='200' baseFontColor='000000' outCnvBaseFontSize='13' showLegend='1' legendMax='5'
legendHorPadding='40' showValues='0' showNames='1'  showPercentageValues='0'
caption='' captionFontSize='' subcaption=''
playMode='' navRefresh='1' navPrint='1'
chartLeftMargin='0' chartRightMargin='0' chartTopMargin='0' chartBottomMargin='0' legendPercentageHDText=''
showLegendPosition='0' showLegendColumn='0' navJog='1' radius='150' numberPrefix='' BrightnessLine='10' BrightnessFill='-10' legendValuesHDText='' formatNumberScale='0' decimalPrecision='0' percentageDecimalPrecision='2'>
	<%	for (int i = 0; i < datosMecanicaIntereses.length; i++){
     // System.out.println("["+i+"]:"+datosMecanicaIntereses[i]+":::"+valoresMecanicaIntereses[i]);
		if(valoresMecanicaIntereses[i]>0){
      %>
		<set name='<%=datosMecanicaIntereses[i]%>'
			value='<%=valoresMecanicaIntereses[i]%>'
			color='<%=colores[i]%>' />
	<%}
  }%>
</graph>
