/**
 * Valida que en un campo de texto solo haya n�meros
 * fecha de creaci�n: 23/02/2007
 * @autor Selene Pompeyo Hip�lito sepohi@hotmail.com
 * @descripcion txtField: campo de texto a validar
 */
function validaNumeros(txtField){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 45 || key > 57 || key == 47 ){//si no es numero o punto
		window.event.keyCode=0;//anula la entrada de texto.
	}	
}// JavaScript Document

    var statSend = false;
    function checkSubmit() {
        if(!statSend){
            statSend = true;
            return true;
        }else{
            alert("La solicitud se esta enviando...");
            return false;
        }
    }
    
function float_data(txt){
    if(event.keyCode > 47 && event.keyCode < 58 || event.keyCode == 46){
        var txtbx=document.getElementById(txt);
        var amount = document.getElementById(txt).value;
        var present=0;
        var count=0;
        do{
            present=amount.indexOf(".",present);
            if(present!=-1){
                count++;
                present++;
            }
        }while(present!=-1);
        if(present==-1 && amount.length==0 && event.keyCode == 46){
                event.keyCode=0;//alert("Wrong position of decimal point not  allowed !!");
                return false;
        }
        if(count>=1 && event.keyCode == 46){
                event.keyCode=0;//alert("Only one decimal point is allowed !!");
                return false;
        }
        if(count==1){
            var lastdigits=amount.substring(amount.indexOf(".")+1,amount.length);
            if(lastdigits.length>=2){//alert("Two decimal places only allowed");
                event.keyCode=0;
                return false;
            }
        }
        return true;
    }else{
        event.keyCode=0;//alert("Only Numbers with dot allowed !!");
        return false;
    }
}

    function numerosyDecimales(e,field){
        key = e.keyCode ? e.keyCode : e.which
        // backspace
        if (key == 8) return true;
        // 0-9
        if (key > 47 && key < 58) {
          if (field.value == "") return true;
          regexp = /.[0-9]{6}$/
          return !(regexp.test(field.value));
        }
        // .
        if (key == 46) {
          if (field.value == "") return false;
          regexp = /^[0-9]+$/
          return regexp.test(field.value);
        }
        // other key
        return false;
    }


    function validarEmail( email ) {
        expr = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
        if ( !expr.test(email) )
           alert("El e-mail: " + email + " es incorrecto, verificar");
    }

