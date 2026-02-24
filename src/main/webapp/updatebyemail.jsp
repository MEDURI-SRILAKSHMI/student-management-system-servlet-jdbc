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
   String originalEmailParam = request.getParameter("email");

    String user = "root";
    String passwords = "root";
    String url = "jdbc:mysql://localhost:3306/projecty";
    
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection connection = DriverManager.getConnection(url, user, passwords);
    
    // Ensure the column order in SET matches your database schema
    PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM student WHERE email=?");
    preparedStatement.setString(1, originalEmailParam);
    ResultSet resultSet=preparedStatement.executeQuery();
    
    if(resultSet.next()) {
        int id=resultSet.getInt("id");
        String email=resultSet.getString("email");
        String name=resultSet.getString("name");
        String password=resultSet.getString("password");
        long number=resultSet.getLong("number");
        String address=resultSet.getString("address");
        %>
        <form action="update.jsp">
        <label>Id</label>
<input type="number" value="<%=id %>" name="id">
<br>
<label>Email</label>
<input type="email" value="<%=email %>" name="email">
<br>
<label>Name</label>
<input type="text" value="<%=name %>" name="name">
<br>
<label>Password</label>
<input type="password" value="<%=password %>" name="password">
<br>
<label>Number</label>
<input type="tel" value="<%=number %>" name="number">
<br>
<label>Address</label>
<input type="text" value="<%=address %>" name="address">
<br>
<input type="hidden" value=<%=originalEmailParam %> name="originalemail">
<input type="hidden" value="email" name="redirect">
<button>Add</button>
        </form>
     <%    
    } else{
    	%>
    	<% 
    }
    %>
    

</body>
</html>