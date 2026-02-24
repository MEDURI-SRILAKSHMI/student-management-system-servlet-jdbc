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
String operator = request.getParameter("opr");

// Put EVERYTHING inside this null check to prevent crashes
if (operator != null) {
    
    // Remove single quotes if they exist (clean the string)
    operator = operator.replace("'", "");

    if (operator.equals("logout")) {
        session.invalidate(); 
        response.sendRedirect("log.jsp");
    } 
    else if (operator.equals("profile")) {
        // Get data from session
        String name = (String)session.getAttribute("name");
        String email = (String)session.getAttribute("email");
        String password = (String)session.getAttribute("password");
        Object numberObj = session.getAttribute("number");

        out.println("<h3>User Profile</h3>");
        out.println("Name: <input type='text' value='" + name + "'><br>");
        out.println("Email: <input type='text' value='" + email + "'><br>");
        out.println("Password: <input type='text' value='" + password + "'><br>");
        out.println("Number: <input type='tel' value='" + numberObj + "'><br>");
    }
    
}
 %>
</body>
</html>