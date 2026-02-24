<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
int id = Integer.parseInt(request.getParameter("id"));
String email = request.getParameter("email");
String name = request.getParameter("name");
String password = request.getParameter("password");
long number = Long.parseLong(request.getParameter("number"));
String address = request.getParameter("address");
String originalEmail=request.getParameter("originalemail");

String user = "root";
String passwords = "root";
String url = "jdbc:mysql://localhost:3306/projecty";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection connection = DriverManager.getConnection(url, user, passwords);

// Ensure the column order in SET matches your database schema
PreparedStatement preparedStatement = connection.prepareStatement("UPDATE student SET id=?,email=?,name=?,password=?,number=?,address=? WHERE email=?");
preparedStatement.setInt(1, id);
preparedStatement.setString(2, email);
preparedStatement.setString(3, name);
preparedStatement.setString(4, password);
preparedStatement.setLong(5, number);
preparedStatement.setString(6, address);
preparedStatement.setString(7, originalEmail);
int result=preparedStatement.executeUpdate();
response.sendRedirect("home.jsp");
%>
</body>
</html>