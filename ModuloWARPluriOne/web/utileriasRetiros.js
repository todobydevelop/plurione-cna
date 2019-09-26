/**
 * Valida flotantes
 * fecha de creación: 05/12/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion txtField: campo de texto a validar
 */
function validaFlotantes(txtField){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 45 || key > 57 || key == 47 ){//si no es numero o punto
		window.event.keyCode=0;//anula la entrada de texto.
	}
	if (key == 46) //Si es punto
	{
		punto = txtField.value.indexOf('.');//¿Hay otro punto?
		if (punto != -1) { //Si hay otro punto
			window.event.keyCode=0;//anula la entrada de texto.
		}
	}

}
/**
 * Valida que un retiro solicitado sea válido, este script es utilizado en:
 * operacionRetiros->listaParticipantesRetiros y operacionRetiros->solicitarPorCSVConfirmado
 * fecha de creación: 05/12/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 * @descripcion retiro: campo de texto de retiro, id: id del mensaje de error, saldo: saldo disponible para el retiro
 */
function validaRetiro(retiro,id,saldo){
	try
	{
		var r = retiro.value;

		if(r > saldo) //El retiro es mayor al saldo?
		{
			showElemento(id); //Muestra mensaje "Cantidad no disponible"
			//document.all("enviar").disabled = true; //Desabilita el boton
			retiro.focus();//Pon el foco en el cuadro de texto
		}
		else //El retiro es menor al saldo?
		{
			hideElemento(id); //Oculta el mensaje "Cantidad no disponible"
			//document.all("enviar").disabled = false; //Habilita el boton enviar
		}

	}catch(err){
		alert(err.description);
	}
}
/**
 * Modifica la opcion del contenido
 * operacionRetiros->subirArchivoCSV.jsp
 * fecha de creación: 21/12/2006
 * @autor Selene Pompeyo Hipólito sepohi@hotmail.com
 */
 function cambiaOpcion(valor)
 {
 	alert(valor);
 	document.all("opc").value = valor;
 }



