<%-- 
    Document   : inslog
    Created on : Mar 2, 2026, 3:32:07 PM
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
            

             try
         {
      Class.forName("com.mysql.jdbc.Driver"); 
      Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/vaccine?zeroDateTimeBehavior=convertToNull", "root", "");
      //Statement s1=con.createStatement();
     
      String sql="select * from reg where email=? and pass=?";
      PreparedStatement ps=con.prepareStatement(sql);
      ps.setString(1, email);
      ps.setString(2, pass);
    
      ResultSet rs=ps.executeQuery();
      

      //int i=ps.executeUpdate();
      if(rs.next()){
      out.println("<h3>Login Successfully!  Welcome, "+email+"</h3>");
        }
        else{
        out.println("<h3 style ='color:'red;'>Invalid email or password</h3>");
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
