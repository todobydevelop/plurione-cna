//	Escrito por Alejandro Montoya Martìnec el 10 de Agosto de 2006 para Grupo Plurimarketing
//	ùltima actualizaciòn:
//	email :	amonmar2000@gmail.com

function ocultaFila(elemento, numFila)
{
  
    var valor = elemento.value;	
    var visibilidad = "block";
    
    if (valor == "No")
		visibilidad = "none";
    
  try
  {
    var variable = document.getElementById ('fila' + numFila);
    variable.style.display = visibilidad;
  }catch (err)
  {
    alert (err.description);
  }
}

/**
 * Muestra y oculta elementos
 * fecha de creación: 30/10/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion s: id del elemento a mostrar, h: id del elemento a ocultar
 */    
function show_hide_Elemento(s,h){
    document.getElementById(s).style.display='block'
    document.getElementById(h).style.display='none'
}
/**
 * Muestra un elemento
 * fecha de creación: 30/10/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion s: id del elemento a mostrar, con ayuda de un css en el elemento como style:"display:none;"
 */ 
function showElemento(s)
{
		document.getElementById(s).style.display='block'
}
/**
 * Oculta un elemento
 * fecha de creación: 30/10/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion  h: id del elemento a ocultar
 */ 
function hideElemento(h)
{
		document.getElementById(h).style.display='none'
}
/**
 * Muestra u oculta capas (grupos de elementos)
 * fecha de creación: 30/10/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion estado = 1 (visible), estado = 0 (hidden), con ayuda de un css en el elemento como style:"visibility:hidden;"
 */    

function show_hide_Capa(id_div, estado) 
{			
	try
	{
		if(document.layers)	   //NN4+
		{
		   document.layers[id_div].visibility = estado ? "show" : "hide";
		}
		else if(document.getElementById)	  //gecko(NN6) + IE 5+
		{
			var obj = document.getElementById(id_div);
			obj.style.visibility = estado ? "visible" : "hidden";
		}
		else if(document.all)	// IE 4
		{
			document.all[id_div].style.visibility = estado ? "visible" : "hidden";
		}
	}catch (err)
	{
		alert (err.description);
	}
}

/**
 * Muestra y oculta capas 
 * fecha de creación: 31/10/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion s: id del elemento a mostrar, h: id del elemento a ocultar
 */ 
function show_hide_Capas(s,h)
{
	show_hide_Capa(s,1);
	show_hide_Capa(h,0);
}