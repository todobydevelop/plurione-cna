function validateFloats(txtField){
    // alert(txtField.value);
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 45 || key > 57 || key == 47 || key == 45 ){//si no es numero punto o signo
        window.event.keyCode=0;//anula la entrada de texto.
    }
    if (key == 46) //Si es punto
        {
            punto = txtField.value.indexOf('.');//�Hay otro punto?
            if (punto != -1) { //Si hay otro punto
                window.event.keyCode=0;//anula la entrada de texto.
            }
        }
    if (key == 45) //Si es guion
        {
            punto = txtField.value.indexOf('-');//�Hay otro guion?
            if (punto != -1) { //Si hay otro guion
                window.event.keyCode=0;//anula la entrada de texto.
            }
        }
    };

function validarEnteros(txtField,e){
//patron =/^-?[0-9\]/;   
patron=/[0-9\-]/;
tecla_codigo = (document.all) ? e.keyCode : e.which;
//alert(tecla_codigo);
if(tecla_codigo==8)
  return true;
tecla_valor = String.fromCharCode(tecla_codigo);
if(tecla_valor == '-'){
    signo = txtField.value.indexOf('-');//�Hay otro signo?
                if (signo != -1) { //Si hay otro signo
                 return false;
                }
}
return patron.test(tecla_valor);    
};

