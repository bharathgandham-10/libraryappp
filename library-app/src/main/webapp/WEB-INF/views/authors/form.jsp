<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} - Library Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; color: #333; }
        nav { background: #1a3c5e; padding: 1rem 2rem; display: flex; align-items: center; gap: 2rem; }
        nav a { color: #fff; text-decoration: none; font-weight: 500; }
        nav a:hover { color: #90cdf4; }
        nav .brand { font-size: 1.3rem; font-weight: 700; color: #90cdf4; }
        .page-header { background: white; padding: 1.5rem 2rem; border-bottom: 1px solid #e2e8f0; }
        .page-header h1 { font-size: 1.5rem; color: #1a3c5e; }
        .content { max-width: 600px; margin: 2rem auto; padding: 0 1rem; }
        .card { background: white; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); padding: 2rem; }
        .form-group { margin-bottom: 1.2rem; }
        label { display: block; font-weight: 600; margin-bottom: 0.4rem; color: #2d3748; font-size: 0.9rem; }
        input { width: 100%; padding: 0.7rem 0.9rem; border: 1px solid #cbd5e0; border-radius: 7px;
                font-size: 0.95rem; transition: border-color 0.2s; }
        input:focus { outline: none; border-color: #2d6a9f; box-shadow: 0 0 0 3px #bee3f8; }
        .error { color: #c53030; font-size: 0.82rem; margin-top: 0.3rem; }
        .alert-error { background: #fed7d7; border: 1px solid #fc8181; color: #c53030;
                       padding: 0.8rem 1.2rem; border-radius: 7px; margin-bottom: 1rem; }
        .btn-row { display: flex; gap: 1rem; margin-top: 1.5rem; }
        .btn { padding: 0.75rem 1.8rem; border-radius: 7px; font-weight: 600; font-size: 0.95rem;
               cursor: pointer; border: none; transition: all 0.2s; text-decoration: none; display: inline-block; }
        .btn-success { background: #276749; color: white; }
        .btn-success:hover { background: #1a4731; }
        .btn-secondary { background: #e2e8f0; color: #4a5568; }
        .btn-secondary:hover { background: #cbd5e0; }
    </style>
</head>
<body>
<nav>
    <span class="brand">📚 LibraryMS</span>
    <a href="/">Home</a>
    <a href="/books">Books</a>
    <a href="/authors">Authors</a>
    <a href="/books/add">Add Book</a>
    <a href="/authors/add">Add Author</a>
</nav>

<div class="page-header">
    <h1>${pageTitle}</h1>
</div>

<div class="content">
    <c:if test="${not empty errorMessage}">
        <div class="alert-error">${errorMessage}</div>
    </c:if>

    <div class="card">
        <c:set var="isEdit" value="${not empty author.id}"/>
        <c:choose>
            <c:when test="${isEdit}">
                <form:form method="post" action="/authors/edit/${author.id}" modelAttribute="author">
            </c:when>
            <c:otherwise>
                <form:form method="post" action="/authors/add" modelAttribute="author">
            </c:otherwise>
        </c:choose>

            <div class="form-group">
                <label for="name">Author Name *</label>
                <form:input path="name" id="name" placeholder="Full name"/>
                <form:errors path="name" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="nationality">Nationality</label>
                <form:input path="nationality" id="nationality" placeholder="e.g. American, British"/>
                <form:errors path="nationality" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="birthYear">Birth Year</label>
                <form:input path="birthYear" id="birthYear" type="number" placeholder="e.g. 1970"/>
                <form:errors path="birthYear" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <form:input path="email" id="email" type="email" placeholder="author@example.com"/>
                <form:errors path="email" cssClass="error"/>
            </div>

            <div class="btn-row">
                <button type="submit" class="btn btn-success">
                    ${isEdit ? 'Update Author' : 'Add Author'}
                </button>
                <a href="/authors" class="btn btn-secondary">Cancel</a>
            </div>

        </form:form>
    </div>
</div>
</body>
</html>
