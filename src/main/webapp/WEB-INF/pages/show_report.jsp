<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Actor Report</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #fdfbfb, #ebedee);
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #d63031;
        }

        h2.message {
            color: green;
            text-align: center;
            margin-top: 20px;
        }

        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #dfe6e9;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            font-size: 15px;
            color: #2d3436;
        }

        th {
            background-color: #00b894;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f1f2f6;
        }

        tr:hover {
            background-color: #ffeaa7;
        }

        a img {
            vertical-align: middle;
            transition: transform 0.2s;
        }

        a img:hover {
            transform: scale(1.1);
        }

        .actions {
            text-align: center;
            margin-top: 40px;
        }

        .actions a {
            margin: 0 15px;
            text-decoration: none;
            font-weight: bold;
            color: #2d3436;
        }

        .actions a img {
            display: block;
            margin: 0 auto 8px;
        }

        h2.no-records {
            color: #e17055;
            text-align: center;
            margin-top: 40px;
        }
    </style>
</head>
<body>

<h1>Report Page</h1>

<c:if test="${not empty resultMsg}">
    <h2 class="message">${resultMsg}</h2>
</c:if>

<c:choose>
    <c:when test="${not empty listVo}">
        <table>
            <tr>
                <th>AID</th>
                <th>Name</th>
                <th>Address</th>
                <th>Category</th>
                <th>Fee</th>
                <th>Operations</th>
            </tr>

            <c:forEach var="vo" items="${listVo}">
                <tr>
                    <td>${vo.aid}</td>
                    <td>${vo.aname}</td>
                    <td>${vo.addrs}</td>
                    <td>${vo.category}</td>
                    <td>${vo.fee}</td>
                    <td>
                        <a href="<c:url value='/edit?no=${vo.aid}' />">
                            <img src="<c:url value='/images/edit.jpg' />" width="30" height="30" alt="Edit">
                        </a>
                        &nbsp;&nbsp;
                        <a href="<c:url value='/remove?no=${vo.aid}' />" onclick="return confirm('Do you want to delete?')">
                            <img src="<c:url value='/images/delete.jpg' />" width="30" height="30" alt="Delete">
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:when>

    <c:otherwise>
        <h2 class="no-records">Records not found</h2>
    </c:otherwise>
</c:choose>

<div class="actions">
    <a href="<c:url value='/register' />">
        <img src="<c:url value='/images/add.jpg' />" width="80" height="80" alt="Add Actor">
        Add Actor
    </a>
    <a href="<c:url value='/' />">
        <img src="<c:url value='/images/home.jpg' />" width="80" height="80" alt="Home">
        Home
    </a>
</div>

</body>
</html>
