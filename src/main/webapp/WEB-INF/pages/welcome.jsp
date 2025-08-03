<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome - Spring Boot MVC</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #dfe9f3, #ffffff);
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: #d63031;
            margin-top: 50px;
            font-size: 32px;
        }

        h2 {
            text-align: center;
            margin-top: 40px;
        }

        a {
            text-decoration: none;
            color: #2d3436;
            font-size: 22px;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            padding: 12px 24px;
            background-color: #74b9ff;
            border-radius: 10px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
            transition: background-color 0.3s, transform 0.2s;
        }

        a:hover {
            background-color: #0984e3;
            color: white;
            transform: scale(1.05);
        }

        a img {
            vertical-align: middle;
        }
    </style>
</head>
<body>

    <h1>Spring Boot MVC Mini Project</h1>

    <h2>
        <a href="<c:url value='/report' />">
            <img src="<c:url value='/images/report.jpg' />" width="50" height="50" alt="Report">
            Show Report
        </a>
    </h2>

</body>
</html>
