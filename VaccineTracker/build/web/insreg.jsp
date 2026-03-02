<%-- 
    Document   : insreg
    Created on : Mar 2, 2026, 1:57:02 PM
    Author     : GOOD
--%>

<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            String email=request.getParameter("email");
            String pass=request.getParameter("pass");
            String repass=request.getParameter("repass");
            

       try
         {
      Class.forName("com.mysql.jdbc.Driver"); 
      Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/vaccine?zeroDateTimeBehavior=convertToNull", "root", "");
      Statement s1=con.createStatement();
     
      String sql="insert into reg (email,pass,repass)Values(?,?,?)";
      PreparedStatement ps=con.prepareStatement(sql);
      ps.setString(1, email);
      ps.setString(2, pass);
      ps.setString(3, repass);
      

      int i=ps.executeUpdate();
      if(i>0){
      out.println("<h3>Registration Successfully!</h3>");
        }
        else{
        out.println("<h3>Registration failed!</h3>");
        }
        con.close();
        }
        catch (Exception e) {
            e.printStackTrace();
            out.println("An error occurred: " + e.getMessage());
        } 

                    %>
    </body>
</html>
