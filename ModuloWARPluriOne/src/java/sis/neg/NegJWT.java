/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.neg;
import javax.crypto.spec.SecretKeySpec;
import javax.xml.bind.DatatypeConverter;
import java.security.Key;

import io.jsonwebtoken.*;

import java.util.Date;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.Claims;
/**
 *
 * @author Cesar
 */
public class NegJWT {
    private final static String SECRET_KEY = "#aLaViboraV1boraDeLaMar_";

    public static String createJWT(String id, String issuer, String subject, long ttlMillis) {

        //The JWT signature algorithm we will be using to sign the token
        SignatureAlgorithm signatureAlgorithm = SignatureAlgorithm.HS256;

        long nowMillis = System.currentTimeMillis();
        Date now = new Date(nowMillis);

        //We will sign our JWT with our ApiKey secret
        byte[] apiKeySecretBytes = DatatypeConverter.parseBase64Binary(SECRET_KEY);
        Key signingKey = new SecretKeySpec(apiKeySecretBytes, signatureAlgorithm.getJcaName());

        //Let's set the JWT Claims
        JwtBuilder builder = Jwts.builder().setId(id)
                .setIssuedAt(now)
                .setSubject(subject)
                .setIssuer(issuer)
                .signWith(signatureAlgorithm, signingKey);

        //if it has been specified, let's add the expiration
        if (ttlMillis > 0) {
            long expMillis = nowMillis + ttlMillis;
            Date exp = new Date(expMillis);
            builder.setExpiration(exp);
        }

        //Builds the JWT and serializes it to a compact, URL-safe string
        return builder.compact();
    }

    public static Claims decodeJWT(String jwt) {
        //This line will throw an exception if it is not a signed JWS (as expected)
        Claims claims = Jwts.parser()
                .setSigningKey(DatatypeConverter.parseBase64Binary(SECRET_KEY))
                .parseClaimsJws(jwt).getBody();
        return claims;
    }
    
    public static void main(String[] args) {
        String id = "4ab85806-16f0-46ef-97a8-3d2c52f3e445";
        String issuer = "Vitalis";
        String subject = "280220201217";
        long ttlMillis = System.currentTimeMillis();
        
        String cadJWT = createJWT(id, issuer, subject, ttlMillis);
        System.out.println("cadJWT = " + cadJWT);
        
        String cadJWT_2 = "eyJhbGciOiJIUzI1NiJ9.eyJqdGkiOiI0YWI4NTgwNi0xNmYwLTQ2ZWYtOTdhOC0zZDJjNTJmM2U0NDUiLCJpYXQiOjE1ODI5MzI4MTEsInN1YiI6IjI4MDIyMDIwMTIxNyIsImlzcyI6IlZpdGFsaXMiLCJleHAiOjMxNjU4NjU2MDl9.1F3v8jb0d5pLhFeAnVPa73FvvecBh-dkfCADBff4GCw";
        //String cadJWT_2 = "eyJhbGciOiJIUzI1NiJ9.eyjqdGkiOiI0YWI4NTgwNi0xNmYwLTQ2ZWYtOTdhOC0zZDJjNTJmM2U0NDUiLCJpYXQiOjE1ODI5MzI4MTEsInN1YiI6IjI4MDIyMDIwMTIxNyIsImlzcyI6IlZpdGFsaXMiLCJleHAiOjMxNjU4NjU2MDl9.1F3v8jb0d5pLhFeAnVPa73FvvecBh-dkfCADBff4GCw";
        Claims claims = decodeJWT(cadJWT_2);
        System.out.println("Id = " + claims.getId());
        System.out.println("Issuer = " + claims.getIssuer());
        System.out.println("Subject = " + claims.getSubject());
        
        String quienFirma = "Vitalis";
        String user = "crodriguez";
        String password = "4ab85806";
        
        String token = createJWT(password, quienFirma, user, ttlMillis);
        System.out.println("token = " + token);
        
        Claims respuesta = decodeJWT(token);
        System.out.println("user = " + respuesta.getSubject());
        System.out.println("password = " + respuesta.getId());
        System.out.println("quienFirma = " + respuesta.getIssuer());
    }
}
