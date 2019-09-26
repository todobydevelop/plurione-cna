<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*,sis.ejb.*" session="true"%>
<%@page import="java.util.Map.Entry"%>
<html>
<head>
<title>heramientaClasificacion</title>
</head>
<body>
<%
  ArrayList arrayIdGrupo = new ArrayList();
  boolean aplico = false;
  boolean aplicarDefault=false;
  Map params = request.getParameterMap();
  Set set = params.entrySet();
  Iterator iter = set.iterator();
  while (iter.hasNext()) {
    Entry n = (Entry) iter.next();
    String valor[] = (String[]) n.getValue();
    for (int i = 0; i < valor.length; i++) {
      out.print(n.getKey().toString() + "," + valor[i] + "<br>");
      if (n.getKey().toString().equals("grupo")) {
        arrayIdGrupo.add(new Integer(valor[i]));
      }
      if (n.getKey().toString().equals("Default")) {
        aplicarDefault=true;
      }
    }
  }
  /**/
  if (arrayIdGrupo.size() > 0) {
    aplico = new sis.neg.NegGrupos().AplicarMigracionClasificacion(arrayIdGrupo);
    if (aplico) {
      out.print("SE APLICO MIGRACION");
    }
    else {
      out.print("NO SE APLICO MIGRACION");
    }
  }
  if(aplicarDefault){
	  aplico=new sis.ejb.AccesoEJB().inicializaEjbGrupos().aplicarParametrosPorDefaultClasificaciones();
	  if(aplico){
	   out.println("se aplico default");
	  }else{
	   out.println("No se aplico default");
	  }
  }
  //  out.print(arrayIdGrupo.size());
%>
<form action="heramientaClasificacion.jsp" method="POST">
<select name="grupo" id="grupo" multiple="multiple" size="40">
<%
  ArrayList listaObjGrupo = new NegGrupos().getListaObjGrupos();
  Iterator iterObjGrupo = listaObjGrupo.iterator();
  while (iterObjGrupo.hasNext()) {
    ObjGrupo objGrupo = (ObjGrupo) iterObjGrupo.next();
%>
	<option value="<%=objGrupo.getIdGrupo()%>"><%=objGrupo.getIdGrupo()%>-<%=objGrupo.getNombre()%>	</option>
<%}%>
</select>
<input type="submit" value="Aplicar Migracion"/>
</form>
<form action="heramientaClasificacion.jsp" method="POST">
<input type="submit" value="Aplicar Valores Default" name="Default"/>
</form>
</body>
</html>
