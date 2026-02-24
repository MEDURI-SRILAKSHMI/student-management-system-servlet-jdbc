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

<form action="add.jsp">
<label>Id</label>
<input type="number" value="101" name="id">
<br>
<label>Email</label>
<input type="email" value="chotu@gmail.com" name="email">
<br>
<label>Name</label>
<input type="text" value="chotu" name="name">
<br>
<label>Password</label>
<input type="password" value="chotu@12345" name="password">
<br>
<label>Number</label>
<input type="tel" value="9898765626" name="number">
<br>
<label>Address</label>
<input type="text" value="hyd" name="address">
<br>
<button>Add</button>
</form>
<%  
String ids = request.getParameter("id");
if (ids != null) {
    // 1. Parse the values
    int id = Integer.parseInt(ids);
    String email = request.getParameter("email");
    String name = request.getParameter("name");
    String password = request.getParameter("password");
    long number = Long.parseLong(request.getParameter("number"));
    String address = request.getParameter("address");

    // 2. Database Logic
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/projecty", "root", "root");

    // FIX: Changed to 6 question marks to match your 6 columns
    PreparedStatement preparedStatement = connection.prepareStatement("INSERT INTO student VALUES(?,?,?,?,?,?)");
    
    preparedStatement.setInt(1, id);
    preparedStatement.setString(2, email);
    preparedStatement.setString(3, name);
    preparedStatement.setString(4, password);
    preparedStatement.setLong(5, number);
    preparedStatement.setString(6, address);

    
    int result = preparedStatement.executeUpdate();

    if(result == 1) {
    
        response.sendRedirect("home.jsp");
    } else {
        out.println("<h1>Registration Failed</h1>");
    }
    
    connection.close();
}
 
%>

</body>
</html>