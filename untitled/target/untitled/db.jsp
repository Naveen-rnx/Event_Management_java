<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:mysql://localhost:3306/event_db";
    String user = "root";
    String pass = "admin@123";  // change here

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);
%>
