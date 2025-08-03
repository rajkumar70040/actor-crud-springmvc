<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="frm" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <title>Actor Edit Page</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }

        table {
            margin: 0 auto;
            border-collapse: collapse;
            width: 60%;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
        }

        th {
            background-color: #f0f0f0;
            color: #555;
            font-weight: normal;
        }

        input[type="text"] {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type="submit"],
        input[type="reset"] {
            padding: 10px 20px;
            margin: 10px 5px;
            border: none;
            border-radius: 4px;
            background-color: #007bff;
            color: white;
            cursor: pointer;
            font-size: 14px;
        }

        input[type="reset"] {
            background-color: #6c757d;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        input[type="reset"]:hover {
            background-color: #5a6268;
        }

        .form-actions {
            text-align: center;
        }
    </style>
</head>
<body>
<h1>Actor Edit Page</h1>

<frm:form modelAttribute="actor" method="post" action="<c:url value='/edit' />">
    <table>
        <tr>
            <th>Actor Id:</th>
            <td>
                <frm:input path="aid" disabled="true" />
                <frm:hidden path="aid" />
            </td>
        </tr>
        <tr>
            <th>Actor Name:</th>
            <td><frm:input path="aname" /></td>
        </tr>
        <tr>
            <th>Actor Address:</th>
            <td><frm:input path="addrs" /></td>
        </tr>
        <tr>
            <th>Actor Category:</th>
            <td><frm:input path="category" /></td>
        </tr>
        <tr>
            <th>Actor Fee:</th>
            <td><frm:input path="fee" /></td>
        </tr>
        <tr>
            <td colspan="2" class="form-actions">
                <input type="submit" value="Edit Actor" />
                <input type="reset" value="Cancel" />
            </td>
        </tr>
    </table>
</frm:form>

</body>
</html>
