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
        input, select { width: 100%; padding: 0.7rem 0.9rem; border: 1px solid #cbd5e0; border-radius: 7px;
                        font-size: 0.95rem; transition: border-color 0.2s; }
        input:focus, select:focus { outline: none; border-color: #2d6a9f; box-shadow: 0 0 0 3px #bee3f8; }
        .error { color: #c53030; font-size: 0.82rem; margin-top: 0.3rem; }
        .alert-error { background: #fed7d7; border: 1px solid #fc8181; color: #c53030;
                       padding: 0.8rem 1.2rem; border-radius: 7px; margin-bottom: 1rem; }
        .btn-row { display: flex; gap: 1rem; margin-top: 1.5rem; }
        .btn { padding: 0.75rem 1.8rem; border-radius: 7px; font-weight: 600; font-size: 0.95rem;
               cursor: pointer; border: none; transition: all 0.2s; text-decoration: none; display: inline-block; }
        .btn-primary { background: #2d6a9f; color: white; }
        .btn-primary:hover { background: #1a3c5e; }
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
        <c:set var="isEdit" value="${not empty book.id}"/>
        <c:choose>
            <c:when test="${isEdit}">
                <form:form method="post" action="/books/edit/${book.id}" modelAttribute="book">
            </c:when>
            <c:otherwise>
                <form:form method="post" action="/books/add" modelAttribute="book">
            </c:otherwise>
        </c:choose>

            <div class="form-group">
                <label for="title">Book Title *</label>
                <form:input path="title" id="title" placeholder="Enter book title"/>
                <form:errors path="title" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="isbn">ISBN</label>
                <form:input path="isbn" id="isbn" placeholder="e.g. 978-0000000000"/>
                <form:errors path="isbn" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="genre">Genre</label>
                <form:input path="genre" id="genre" placeholder="e.g. Fiction, Mystery"/>
                <form:errors path="genre" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="publishedYear">Published Year</label>
                <form:input path="publishedYear" id="publishedYear" type="number" placeholder="e.g. 2023"/>
                <form:errors path="publishedYear" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="price">Price ($)</label>
                <form:input path="price" id="price" type="number" step="0.01" placeholder="e.g. 14.99"/>
                <form:errors path="price" cssClass="error"/>
            </div>

            <div class="form-group">
                <label for="authorId">Author *</label>
                <select name="authorId" id="authorId" required>
                    <option value="">-- Select Author --</option>
                    <c:forEach var="author" items="${authors}">
                        <option value="${author.id}"
                            <c:if test="${author.id == selectedAuthorId}">selected</c:if>>
                            ${author.name} (${author.nationality})
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="btn-row">
                <button type="submit" class="btn btn-primary">
                    ${isEdit ? 'Update Book' : 'Add Book'}
                </button>
                <a href="/books" class="btn btn-secondary">Cancel</a>
            </div>

        </form:form>
    </div>
</div>
</body>
</html>
