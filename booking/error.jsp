<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Hotel Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
        }
        .error-container {
            text-align: center;
            max-width: 600px;
            padding: 2rem;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.05);
        }
        .error-icon {
            font-size: 5rem;
            color: #dc3545;
            margin-bottom: 1.5rem;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">
            <i class="bi bi-exclamation-triangle-fill"></i>
        </div>
        <h1 class="h2 mb-4">Oops! Something went wrong</h1>
        
        <div class="alert alert-danger">
            <p class="mb-0">${not empty error ? error : 'An unexpected error occurred while processing your request.'}</p>
        </div>
        
        <p class="text-muted mb-4">
            We apologize for the inconvenience. Please try again later or contact support if the problem persists.
        </p>
        
        <div class="d-grid gap-2 d-md-flex justify-content-center">
            <a href="javascript:history.back()" class="btn btn-outline-primary me-md-2">
                <i class="bi bi-arrow-left"></i> Go Back
            </a>
            <a href="index.jsp" class="btn btn-primary">
                <i class="bi bi-house-door"></i> Return Home
            </a>
        </div>
        
        <!-- Only show error details in development -->
        <% if (exception != null && request.getServerName().equals("localhost")) { %>
            <div class="mt-4 text-start">
                <h5 class="h6">Error Details:</h5>
                <pre class="bg-light p-3 rounded"><code><%= exception.toString() %></code></pre>
                
                <h6 class="h6 mt-3">Stack Trace:</h6>
                <div class="bg-light p-3 rounded" style="max-height: 200px; overflow-y: auto;">
                    <pre class="mb-0"><% 
                        java.io.PrintWriter pw = new java.io.PrintWriter(out);
                        exception.printStackTrace(pw);
                    %></pre>
                </div>
            </div>
        <% } %>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
