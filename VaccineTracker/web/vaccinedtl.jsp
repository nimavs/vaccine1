<%-- 
    Document   : vaccinedtl
    Created on : Mar 1, 2026, 11:01:06 PM
    Author     : GOOD
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<style>
table {
  font-family: arial, sans-serif;
  border-collapse: collapse;
  width: 100%;
}

td, th {
  border: 1px solid #dddddd;
  text-align: left;
  padding: 8px;
}

tr:nth-child(even) {
  background-color: #dddddd;
}
</style>
</head>
<body>

<h2>RECOMMENDED VACCINE</h2>

<%
       
       Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;
        try {
          
               Class.forName("com.mysql.jdbc.Driver");
               String url = "jdbc:mysql://localhost:3306/vaccine";
               String user = "root";
               String password = "";
               connection = DriverManager.getConnection(url, user, password);
                 statement = connection.createStatement();
                  String sql = "SELECT name, age, valid_age, dosage FROM rcommvaccine";
                  resultSet = statement.executeQuery(sql);

           %>  
             <table>
  <tr>
    <th>Name</th>
    <th>Age Group(Weeks)</th>
    <th>Valid Age Range(Weeks)</th>
    <th>Dose Required</th>
  </tr>
 <% while (resultSet.next()) { %>
  <tr>
    <td><%= resultSet.getString("name") %></td>
    <td><%= resultSet.getString("age") %></td>
    <td><%= resultSet.getString("valid_age") %></td>
    <td><%= resultSet.getString("dosage") %></td>
  </tr>
  <% } %>
 
 
</table>
 <%
        } catch (Exception e) {
            e.printStackTrace();
            out.println("An error occurred: " + e.getMessage());
        } 
    %>
</body>
</html>


