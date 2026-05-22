<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String result = "";

    if(request.getParameter("num1") != null) {

        int num1 = Integer.parseInt(request.getParameter("num1"));
        int num2 = Integer.parseInt(request.getParameter("num2"));
        String operation = request.getParameter("operation");

        int res = 0;

        if(operation.equals("add")) {
            res = num1 + num2;
        }
        else if(operation.equals("sub")) {
            res = num1 - num2;
        }
        else if(operation.equals("mul")) {
            res = num1 * num2;
        }
        else if(operation.equals("div")) {
            res = num1 / num2;
        }

        result = "Result = " + res;
    }
%>

<html>

<head>

<title>Calculator App</title>

<style>

body{
font-family:Arial;
text-align:center;
margin-top:100px;
}

.box{
border:1px solid black;
width:300px;
padding:20px;
margin:auto;
}

input,select{
margin:10px;
padding:8px;
}

button{
padding:10px;
}

h2{
color:blue;
}

</style>

</head>

<body>

<div class="box">

<h1>Calculator</h1>

<form method="post">

<input type="number" name="num1" placeholder="First Number" required><br>

<input type="number" name="num2" placeholder="Second Number" required><br>

<select name="operation">

<option value="add">Addition</option>
<option value="sub">Subtraction</option>
<option value="mul">Multiplication</option>
<option value="div">Division</option>

</select><br>

<button type="submit">Calculate</button>

</form>

<h2><%= result %></h2>

</div>

</body>
</html>
