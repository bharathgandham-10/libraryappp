<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Library Management System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; color: #333; }
        nav { background: #1a3c5e; padding: 1rem 2rem; display: flex; align-items: center; gap: 2rem; }
        nav a { color: #fff; text-decoration: none; font-weight: 500; font-size: 1rem; }
        nav a:hover { color: #90cdf4; }
        nav .brand { font-size: 1.3rem; font-weight: 700; color: #90cdf4; }
        .hero { background: linear-gradient(135deg, #1a3c5e 0%, #2d6a9f 100%);
                color: white; text-align: center; padding: 4rem 2rem; }
        .hero h1 { font-size: 2.5rem; margin-bottom: 0.5rem; }
        .hero p { font-size: 1.1rem; opacity: 0.85; }
        .stats { display: flex; justify-content: center; gap: 2rem; margin: 2rem auto; max-width: 800px; padding: 0 1rem; }
        .stat-card { background: white; border-radius: 12px; padding: 2rem; text-align: center;
                     flex: 1; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .stat-card .number { font-size: 3rem; font-weight: 700; color: #2d6a9f; }
        .stat-card .label { color: #666; margin-top: 0.3rem; }
        .actions { display: flex; justify-content: center; gap: 1rem; margin: 1rem auto 2rem; }
        .btn { padding: 0.75rem 1.8rem; border-radius: 8px; text-decoration: none; font-weight: 600;
               font-size: 1rem; transition: all 0.2s; }
        .btn-primary { background: #2d6a9f; color: white; }
        .btn-primary:hover { background: #1a3c5e; }
        .btn-success { background: #276749; color: white; }
        .btn-success:hover { background: #1a4731; }
        .recent { max-width: 900px; margin: 0 auto 3rem; padding: 0 1rem; }
        .recent h2 { font-size: 1.4rem; margin-bottom: 1rem; color: #1a3c5e; }
        table { width: 100%; border-collapse: collapse; background: white;
                border-radius: 10px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th { background: #1a3c5e; color: white; padding: 0.9rem 1rem; text-align: left; }
        td { padding: 0.85rem 1rem; border-bottom: 1px solid #e8edf2; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f7fafc; }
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

<div class="hero">
    <h1>Library Management System</h1>
    <p>Manage books and authors with ease</p>
</div>

<div class="stats">
    <div class="stat-card">
        <div class="number">${totalBooks}</div>
        <div class="label">Total Books</div>
    </div>
    <div class="stat-card">
        <div class="number">${totalAuthors}</div>
        <div class="label">Total Authors</div>
    </div>
</div>

<div class="actions">
    <a href="/books" class="btn btn-primary">View All Books</a>
    <a href="/authors" class="btn btn-success">View All Authors</a>
</div>

<div class="recent">
    <h2>Recently Added Books</h2>
    <table>
        <thead>
            <tr><th>Title</th><th>Author</th><th>Genre</th><th>Year</th><th>Price</th></tr>
        </thead>
        <tbody>
            <c:forEach var="b" items="${recentBooks}">
                <tr>
                    <td>${b.bookTitle}</td>
                    <td>${b.authorName}</td>
                    <td>${b.genre}</td>
                    <td>${b.publishedYear}</td>
                    <td>$${b.price}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
