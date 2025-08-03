<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="frm" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <title>Actor Registration</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #e0eafc, #cfdef3);
            margin: 0;
            padding: 0;
        }

        h1 {
            color: #d63031;
            text-align: center;
            margin-top: 30px;
        }

        form {
            background-color: #ffffff;
            width: 500px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.15);
        }

        table {
            width: 100%;
        }

        th {
            text-align: left;
            padding: 12px 10px;
            font-size: 16px;
            color: #2d3436;
        }

        td {
            padding: 12px 10px;
        }

        input[type="text"] {
            width: 95%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
        }

        input[type="submit"], input[type="reset"] {
            background-color: #0984e3;
            color: white;
            padding: 10px 20px;
            margin-top: 15px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        input[type="reset"] {
            background-color: #636e72;
            margin-left: 10px;
        }

        input[type="submit"]:hover {
            background-color: #74b9ff;
        }

        input[type="reset"]:hover {
            background-color: #b2bec3;
        }

        .form-actions {
            text-align: center;
        }
    </style>
</head>
<body>

<h1>Actor Registration Page</h1>

<frm:form action="register" method="POST" modelAttribute="actor">
    <table>
        <tr>
            <th>Actor Name:</th>
            <td><frm:input path="aname"/></td>
        </tr>

        <tr>
            <th>Actor Address:</th>
            <td><frm:input path="addrs"/></td>
        </tr>

        <tr>
            <th>Actor Category:</th>
            <td><frm:input path="category"/></td>
        </tr>

        <tr>
            <th>Actor Fee:</th>
            <td><frm:input path="fee"/></td>
        </tr>

        <tr>
            <td colspan="2" class="form-actions">
                <input type="submit" value="Register">
                <input type="reset" value="Cancel">
            </td>
        </tr>
    </table>
</frm:form>

</body>
</html>
