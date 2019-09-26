/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.neg;

import java.util.ArrayList;
import java.util.Date;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjFechasMancera;

/**
 *
 * @author Cesar
 */
public class HerramientasFechaTest extends TestCase {
    
    public HerramientasFechaTest(String testName) {
        super(testName);
    }

    /**
     * Test of convierteLongACadenaMesDiaAnio method, of class HerramientasFecha.
     */
    public void testConvierteLongACadenaMesDiaAnio() {
        System.out.println("convierteLongACadenaMesDiaAnio");
        long fecha = 1514700000000L;
        String expResult = "";
        String result = HerramientasFecha.convierteLongACadenaMesDiaAnio(fecha);
        assertEquals(expResult, result);
    }
    
}
