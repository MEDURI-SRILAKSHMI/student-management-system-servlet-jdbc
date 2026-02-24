
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h3>Hello.......<%= session.getAttribute("name") %></h3>
<a href="test.jsp?opr=logout"><button>Logout</button></a>
<a href="test.jsp?opr=profile"><button>Profile</button></a>
<a href="add.jsp"><button>Add Student</button></a>
<a href="delete.html"><button>Delete Student By ID</button></a>
<a href=""><button>Find Student By Id</button></a>
<a href=""><button>Find Student By Name</button></a>
<a href="updatebyemail.jsp"><button>Update Student By Email</button></a>
<a href="displayAll.jsp"><button>Display All Students</button></a>
</body>
</html>
