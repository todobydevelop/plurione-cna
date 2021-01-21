/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdTest extends TestCase {
    
    public MbdTest(String testName) {
        super(testName);
    }
    
    @Override
    protected void setUp() throws Exception {
        super.setUp();
    }
    
    @Override
    protected void tearDown() throws Exception {
        super.tearDown();
    }

    /**
     * Test of getConexion method, of class Mbd.
     */
    public void testGetConexion() throws Exception {
        System.out.println("getConexion");
        Mbd instance = new Mbd();
        instance.getConexion();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getConexionMonex method, of class Mbd.
     */
    public void testGetConexionMonex() throws Exception {
        System.out.println("getConexionMonex");
        Mbd instance = new Mbd();
        instance.getConexionMonex();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of returnConexion method, of class Mbd.
     */
    public void testReturnConexion_4args() {
        System.out.println("returnConexion");
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rst = null;
        Statement stmt = null;
        Mbd instance = new Mbd();
        instance.returnConexion(conn, ps, rst, stmt);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of returnConexion method, of class Mbd.
     */
    public void testReturnConexion_5args() {
        System.out.println("returnConexion");
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rst = null;
        Statement stmt = null;
        CallableStatement ocs = null;
        Mbd instance = new Mbd();
        instance.returnConexion(conn, ps, rst, stmt, ocs);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
