<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
String plan_usuario = request.getParameter("plan_usuario");

int indice = plan_usuario.indexOf('_');
int indice2 = plan_usuario.indexOf('!');
String tipoPlan = plan_usuario.substring(0,indice);
String idUsuario = plan_usuario.substring((indice+1),indice2);
String mecanicaIntereses = plan_usuario.substring(indice2+1);

//System.out.println(tipoPlan+","+idUsuario+","+mecanicaIntereses);

Vector grupos = new Vector();

if(idUsuario==null || idUsuario.equals("0")){
  grupos	= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGruposDeUnPlan(tipoPlan);
}else{
  ObjUsuario objUsuario = new ObjUsuario();
  objUsuario.setTipo(2);
  objUsuario.setIdUsuario(Integer.parseInt(idUsuario));
  grupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGruposParaUsuario(objUsuario, tipoPlan);
}

//System.out.println("idUsuario="+idUsuario+", cantidad de Grupos:"+grupos.size());

String [] datosMecanicaIntereses = new String []{"Tasa variable por anticipado", "Tasa fija por anticipado", "Tasa fija por préstamo por anticipado", "Monto por préstamo por anticipado", "Tasa variable sobre saldos insolutos", "Tasa fija sobre saldos insolutos", "Tasa fija por préstamo sobre saldos insolutos", "Tasa fija por anticipado sobre saldos insolutos", "Tasa Lineal Global","Monto de Interes Acumulado", "No piden Prestamo"};
int [] valoresMecanicaIntereses = new int[datosMecanicaIntereses.length];

double total = 0;
double value = 0;

long diaActual = System.currentTimeMillis();
HerramientasFecha herramientasFecha = new HerramientasFecha();
Date fecha = new Date(diaActual);
Date fechaDateAnterior = herramientasFecha.adicionaDiasAFecha(fecha,-30);


for(int i=0; i<grupos.size();i++){
  ObjGrupo grupo = (ObjGrupo) grupos.elementAt(i);

  Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());

  if(mecanicaIntereses.equals("t") || mecanicaIntereses.equals((String)parametros.get("34"))){
    long ultimaFecha = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(grupo.getIdGrupo(),"1");

    Date fechaPlan = new Date(ultimaFecha);
    int diferencia = fechaDateAnterior.compareTo(fechaPlan);

    String fechaActual = herramientasFecha.convierteFechaEspanol(fechaDateAnterior);
    String fechaPlan1 = herramientasFecha.convierteFechaEspanol(fechaPlan);
    //System.out.println("Diferencia:::"+diferencia+", fechaLimite="+fechaActual+", fechaPlan1="+fechaPlan1);
    total++;
    if(diferencia==1) value++;
  }
}

//String titulo = "Avance de empresas que estan por finalizar";
String titulo = "";
%>
<?xml version="1.0" encoding="UTF-8"?>
<graph>
	<set titulo='<%=titulo%>'
         total='<%=total%>'
		 value='<%=value%>'/>
</graph>
