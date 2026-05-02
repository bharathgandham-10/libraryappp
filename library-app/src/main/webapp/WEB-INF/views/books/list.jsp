<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Books - Library Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; color: #333; }
        nav { background: #1a3c5e; padding: 1rem 2rem; display: flex; align-items: center; gap: 2rem; }
        nav a { color: #fff; text-decoration: none; font-weight: 500; }
        nav a:hover { color: #90cdf4; }
        nav .brand { font-size: 1.3rem; font-weight: 700; color: #90cdf4; }
        .page-header { background: white; padding: 1.5rem 2rem; border-bottom: 1px solid #e2e8f0;
                       display: flex; justify-content: space-between; align-items: center; }
        .page-header h1 { font-size: 1.6rem; color: #1a3c5e; }
        .btn { padding: 0.65rem 1.4rem; border-radius: 7px; text-decoration: none; font-weight: 600;
               font-size: 0.9rem; transition: all 0.2s; display: inline-block; border: none; cursor: pointer; }
        .btn-primary { background: #2d6a9f; color: white; }
        .btn-primary:hover { background: #1a3c5e; }
        .btn-warning { background: #c05621; color: white; font-size: 0.8rem; padding: 0.4rem 0.8rem; }
        .btn-warning:hover { background: #9c4221; }
        .content { max-width: 1100px; margin: 2rem auto; padding: 0 1rem; }
        .alert-success { background: #c6f6d5; border: 1px solid #68d391; color: #276749;
                         padding: 0.8rem 1.2rem; border-radius: 7px; margin-bottom: 1rem; }
        .alert-error { background: #fed7d7; border: 1px solid #fc8181; color: #c53030;
                       padding: 0.8rem 1.2rem; border-radius: 7px; margin-bottom: 1rem; }
        .card { background: white; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); overflow: hidden; }
        .card-header { background: #1a3c5e; color: white; padding: 1rem 1.5rem; font-weight: 600; font-size: 1rem; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #ebf4ff; color: #1a3c5e; padding: 0.9rem 1rem; text-align: left;
             font-size: 0.85rem; text-transform: uppercase; letter-spacing: 0.04em; }
        td { padding: 0.85rem 1rem; border-bottom: 1px solid #e8edf2; font-size: 0.95rem; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f7fafc; }
        .genre-badge { background: #bee3f8; color: #2c5282; padding: 0.2rem 0.6rem;
                       border-radius: 12px; font-size: 0.8rem; font-weight: 500; }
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
    <h1>📖 All Books</h1>
    <a href="/books/add" class="btn btn-primary">+ Add New Book</a>
</div>

<div class="content">
    <c:if test="${not empty successMessage}">
        <div class="alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert-error">${errorMessage}</div>
    </c:if>

    <div class="card">
        <div class="card-header">Books with Author Details (INNER JOIN Result)</div>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Nationality</th>
                    <th>Genre</th>
                    <th>Year</th>
                    <th>ISBN</th>
                    <th>Price</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="b" items="${booksWithAuthors}" varStatus="i">
                    <tr>
                        <td>${i.count}</td>
                        <td><strong>${b.bookTitle}</strong></td>
                        <td>${b.authorName}</td>
                        <td>${b.nationality}</td>
                        <td><span class="genre-badge">${b.genre}</span></td>
                        <td>${b.publishedYear}</td>
                        <td style="font-size:0.8rem;color:#666">${b.isbn}</td>
                        <td>$<fmt:formatNumber value="${b.price}" pattern="#,##0.00"/></td>
                        <td>
                            <a href="/books/edit/${b.bookId}" class="btn btn-warning">Edit</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty booksWithAuthors}">
                    <tr><td colspan="9" style="text-align:center;padding:2rem;color:#666">No books found.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
