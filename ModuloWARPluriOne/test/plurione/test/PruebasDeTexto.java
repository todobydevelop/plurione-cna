/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package plurione.test;

/**
 *
 * @author Cesar
 */
public class PruebasDeTexto {

    public static void main(String[] args) {
        int meses = 72;
        double maxMeses = 0;
        String parametroRangoMeses = "12-24_1,25-48_1.5,49-60_2.5,61-100_3";
        if (parametroRangoMeses != null) {
            String[] rangosMesesSeparados = parametroRangoMeses.split(",");
            for (int i = 0; i < rangosMesesSeparados.length; i++) {
                System.out.println("rangosMesesSeparados[" + i + "]=" + rangosMesesSeparados[i]);
                String[] rangoMesesValor = rangosMesesSeparados[i].split("_");
                String[] rangoMeses = rangoMesesValor[0].split("-");
                double valor = Double.parseDouble(rangoMesesValor[1]);
                int rangoMesInicial = Integer.parseInt(rangoMeses[0]);
                if (rangoMeses[1].equals("*")) {
                    if (meses >= rangoMesInicial) {
                        maxMeses = valor;
                    }
                } else {
                    int rangoMesFinal = Integer.parseInt(rangoMeses[1]);
                    if (meses >= rangoMesInicial && meses <= rangoMesFinal) {
                        maxMeses = valor;
                    }
                }
            }
            System.out.println("maxMeses=" + maxMeses);
        }
    }
}
