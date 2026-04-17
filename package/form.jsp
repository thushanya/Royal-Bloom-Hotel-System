<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% 
    boolean isEdit = request.getParameter("id") != null && !request.getParameter("id").isEmpty();
    String title = isEdit ? "Edit Package" : "Add New Package";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= title %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .form-container { max-width: 700px; margin: 20px auto; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card form-container">
                    <div class="card-header">
                        <h4><%= title %></h4>
                    </div>
                    <div class="card-body">
                        <form action="packages" method="post">
                            <input type="hidden" name="action" value="<%= isEdit ? "update" : "create" %>">
                            <c:if test="${not empty pkg}">
                                <input type="hidden" name="id" value="${pkg.id}">
                            </c:if>
                            
                            <div class="mb-3">
                                <label for="name" class="form-label">Package Name</label>
                                <input type="text" class="form-control" id="name" name="name" 
                                       value="${pkg.name}" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="description" class="form-label">Description</label>
                                <textarea class="form-control" id="description" name="description" 
                                          rows="3" required>${pkg.description}</textarea>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="price" class="form-label">Price ($)</label>
                                    <input type="number" step="0.01" class="form-control" id="price" 
                                           name="price" value="${pkg.price}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="duration" class="form-label">Duration (Days)</label>
                                    <input type="number" class="form-control" id="duration" 
                                           name="duration" value="${pkg.duration}" required>
                                </div>
                            </div>
                            
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="isActive" 
                                       name="isActive" ${pkg.isActive ? 'checked' : ''}>
                                <label class="form-check-label" for="isActive">
                                    Active Package
                                </label>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="packages" class="btn btn-secondary me-md-2">Cancel</a>
                                <button type="submit" class="btn btn-primary">
                                    <%= isEdit ? "Update Package" : "Create Package" %>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
