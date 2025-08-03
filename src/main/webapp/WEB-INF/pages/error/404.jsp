<%@ page isELIgnored="false" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Page Not Found</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        .error-container {
            max-width: 800px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 10px;
            background-color: #fff;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        .error-header {
            color: #dc3545;
            text-align: center;
            margin-bottom: 30px;
        }
        .error-icon {
            font-size: 4rem;
            margin-bottom: 20px;
        }
        .error-table {
            width: 100%;
            margin-bottom: 30px;
        }
        .error-table th {
            width: 30%;
            background-color: #f8f9fa;
            padding: 12px 15px;
        }
        .error-table td {
            padding: 12px 15px;
            word-break: break-all;
        }
        .home-btn {
            min-width: 200px;
            padding: 10px 20px;
        }
        .trace-content {
            max-height: 200px;
            overflow-y: auto;
            background-color: #f8f9fa;
            padding: 10px;
            border-radius: 5px;
            font-family: monospace;
            white-space: pre-wrap;
        }
    </style>
</head>
<body class="bg-light">
    <div class="container">
        <div class="error-container">
            <div class="error-header">
                <i class="bi bi-exclamation-octagon-fill error-icon"></i>
                <h1>404 - Page Not Found</h1>
                <p class="lead">The requested resource could not be found</p>
            </div>
            
            <div class="alert alert-warning">
                <i class="bi bi-exclamation-triangle-fill"></i> 
                The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
            </div>
            
            <table class="table table-bordered error-table">
                <tr>
                    <th>Error Message</th>
                    <td>${not empty message ? message : 'No specific error message available'}</td>
                </tr>
                <tr>
                    <th>HTTP Status</th>
                    <td>${status}</td>
                </tr>
                <tr>
                    <th>Requested Path</th>
                    <td>${path}</td>
                </tr>
                <tr>
                    <th>Timestamp</th>
                    <td><fmt:formatDate value="${timestamp}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                </tr>
                <c:if test="${not empty trace}">
                    <tr>
                        <th>Stack Trace</th>
                        <td>
                            <div class="trace-content">${trace}</div>
                        </td>
                    </tr>
                </c:if>
            </table>
            
            <div class="text-center">
                <a href="${pageContext.request.contextPath}/" class="btn btn-primary home-btn">
                    <i class="bi bi-house-door-fill"></i> Return to Home Page
                </a>
            </div>
            
            <div class="text-center mt-3">
                <small class="text-muted">
                    If this error persists, please contact support with the above details.
                </small>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>