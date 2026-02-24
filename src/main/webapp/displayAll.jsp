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
String user="root";
String password="root";
String url="jdbc:mysql://localhost:3306/projecty";
Class.forName("com.mysql.cj.jdbc.Driver");
Connection connection=DriverManager.getConnection(url,user,password);
PreparedStatement preparedStatement=connection.prepareStatement("SELECT * FROM student");
ResultSet set=preparedStatement.executeQuery();
if(set.next())
{
	do{
		%>
		<h4>Id:<%= set.getInt("id") %>
		Name:<%=set.getString("name") %>
		Email:<%=set.getString("email") %>
		Password:<%=set.getString("password")%>
		Address:<%=set.getString("address") %>
		Number:<%=set.getLong("number") %>
		<a href="delete.jsp?redirect=displayall&id=<%=set.getInt("id")%>"><button>Delete</button></a>
		<a href="supdate.jsp?email=<%=set.getInt("email")%>"><button>Update</button></a>
		<%-- Inside your while loop in displayAll.jsp --%>

		</h4>
		<% 
	}while(set.next());
}else{
	%>
	<h1>No Record Found</h1>
	<% 
}
%>


</body>
</html>