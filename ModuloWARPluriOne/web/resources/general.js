/* ************************************************
*   FUNCIONES GENERALES DEL PROYECTO
*/

// Funciones para borrar espacios en blanco
function trim(stringToTrim) {
    return stringToTrim.replace(/^\s+|\s+$/g,"");
}

function ltrim(stringToTrim) {
    return stringToTrim.replace(/^\s+/,"");
}

function rtrim(stringToTrim) {
    return stringToTrim.replace(/\s+$/,"");
}

/**
* Funcion que por el metodo post envia los datos a una url determinada
* paramentros es una cadena asi: 'permiso=true&bandera=124564'
* div es el nombre del Id da la etiqueta a cargar
* los parametros y la division son opcionales
*/
function visualizaUrl(url, parametros, div){
    if(url){
        if(parametros==undefined) parametros = "";
        if(div==undefined) div = "contenido";
        if(!parametros.empty() && !parametros.blank()){
            if(parametros.startsWith("&") || parametros.startsWith("?")){
                parametros = parametros.substr(1);
            }
            parametros+="&";
        }
        parametros+= 'rand=' + Math.random();

        if(!url.empty() && !url.blank()){
           // $("loading").show();
            new Ajax.Request(url,
                {
                    method: 'post',
                    parameters: parametros,
                    onSuccess: function(transport){
                        var responseText = transport.responseText || "No hubo respuesta... por favor intentelo mas tarde";
                        $(div).update(responseText);
                       // $("loading").hide();
                    },
                    onFailure: function(){
                      //  $("loading").hide();
                        alert('Por favor intentelo mas tarde');
                    }
                }
            );
        }
    }
}



/**
* Funcion que realiza una peticion mediante post a determinada url y actualiza con la respuesta una division
* Contiene las siguientes opciones
* @param {String} url La URL donde realiza la peticion
* @param {Object} opciones Un objeto con las siguientes funciones {parametros: '', contenedor: 'valor'}
* parametros:       Una serie de parametros definidos con el formato param=valor&maram2=valor2&param3=valor3 (por default una cadena vacia)
* cntenedor:        Identificador de una division en la cual se reflejara la respuesta a la peticion (por default 'contenido')
* loading:          Un identificador de una division que logra el efecto de cargando (por default no aparecera)
* accionPosterior:  Define una funcion que se ejecutara despues de  haber recibido respuesta y haber actualizado el contenido
*/
function visualizaURL(url, opciones){
    if(url){
        var parametros = __$AnalizaValor(opciones, "parametros", "");
        var contenedor = __$AnalizaValor(opciones, "contenedor", "contenido");
        var accionPosterior = __$AnalizaValor(opciones, "accionPosterior");
        var loading = __$AnalizaValor(opciones, "loading");

        if(!parametros.empty() && !parametros.blank()){
            if(parametros.startsWith("&") || parametros.startsWith("?")){
                parametros = parametros.substr(1);
            }
            parametros+="&";
        }
        parametros+= 'rand=' + Math.random();

        if(!url.empty() && !url.blank()){
            if(loading){
                $(loading).show();
            }
            var opcPrototype = {
                method: 'post',
                onSuccess: function(transport){
                    var responseText = transport.responseText || "No hubo respuesta... por favor intentelo mas tarde";
                    $(contenedor).update(responseText);
                    if(loading){ $(loading).hide(); }
                    if(accionPosterior){
                        try{
                            accionPosterior();
                        }catch(error){}
                    }
                },
                onFailure: function(){
                    if(loading){ $(loading).hide(); }
                    alert('Por favor intentelo mas tarde');
                }
            }
            if(parametros!=undefined){
                opcPrototype.parameters = parametros;
            }

            new Ajax.Request(url, opcPrototype);

        }
    }
}


/**
* Funci�n interna que se encarga de entregar un par�metro opcional
* o un valor por defecto desde una colecci�n tipo JSON
*/
function __$AnalizaValor(coleccion, parametro, defecto) {
    if (coleccion==undefined || parametro==undefined) {
        return defecto;
    }
    else{
        var valor = coleccion[parametro];
        if(valor==undefined){
            return defecto;
        }
        return valor;
    }
}




//funcion para crea un poppup direccion,titulo de la ventana,ancho y alto
function ventanaPopPup(URL,titulo,vwidth,vheight){
    window.open(URL,titulo,'width='+vwidth+',height='+vheight+',scrollbars=NO');
}




function aleatorio(inferior,superior){
    numPosibilidades = superior - inferior
    aleat = Math.random() * numPosibilidades
    aleat = Math.round(aleat)
    return parseInt(inferior) + aleat
}

function validarEmail(valor) {
    if (/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/.test(valor)){
        // alert("La direcci�n de email " + valor    + " es correcta.")
        return (true);
    }
    else {
        alert("El email es incorrecto.");
        return (false);
    }
}

function validaNumeros(txtField){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 45 || key > 57 || key == 47 ){//si no es numero o punto
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}

function popupform(myform, windowname)
{
if (! window.focus)return true;
window.open('', windowname, 'height=630,width=800,scrollbars=yes,left=10,top=10,menubar=yes,scrollbars=yes,resizable=yes');
myform.target=windowname;
return true;
}


/* ********************************************
* FUNCIONES PARTICULARES
*/




function visualizaMenu(menu){
    new Ajax.Request('Menu?idpestanas='+menu,
        {
            method:'post',
            onSuccess: function(transport){
                var response = transport.responseText || "No hubo respuesta... por favor intentelo mas tarde";
                $('lateralIzq').update(response);
            },
            onFailure: function(){
                alert('Por favor intentelo mas tarde.')
            }
        }
    );
}

/**
*Funcion que permite realizar la publicacion de una evaluacion al servidor
*/
function publicaEvaluacion(idEvaluacion, fechaInicio, fechaFin){
    var fechaInicio = trim(document.getElementById(fechaInicio).value);
    var fechaFin = trim(document.getElementById(fechaFin).value);

    if(fechaInicio!="" && fechaFin!="" && Date.parse(fechaInicio)<=Date.parse(fechaFin)){
        new Ajax.Request('PublicaEvaluacion',
            {
                method:'post',
                parameters: 'idEvaluacion=' + idEvaluacion + '&fechaInicio=' + fechaInicio + '&fechaFin=' + fechaFin,
                onSuccess: function(transport){
                    var response = transport.responseText || "no response text";
                    alert(response);
                },
                onFailure: function(){
                    alert('Something went wrong...')
                }
            }
        );
    }
    else{
        alert("NO es posible publicar la evaluacion con esas fechas.\n"+
            "NO deben contener solo espacios en blanco y\n"+
            "La fecha de inicio debe ser menor o igual que la fecha de fin.");
    }
}
