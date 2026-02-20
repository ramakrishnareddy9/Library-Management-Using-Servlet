<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>Books - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <h1 class="page-title">Books Inventory</h1>
                            <p style="color: var(--text-muted);">Manage your book catalog</p>
                        </div>
                        <a href="books?action=new" class="btn btn-primary">
                            <i class="ri-add-line"></i> Add Book
                        </a>
                    </div>

                    <div class="card">
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Title</th>
                                        <th>Category</th>
                                        <th>Author/ISBN</th>
                                        <th style="text-align: right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="book" items="${listBooks}">
                                        <tr>
                                            <td>
                                                <div style="font-weight: 500;">${book.title}</div>
                                                <div style="font-size: 0.8rem; color: var(--text-muted);">ID:
                                                    ${book.bookId}</div>
                                            </td>
                                            <td><span class="badge"
                                                    style="background: #f1f5f9; color: var(--text-main); font-weight: 500;">${book.category}</span>
                                            </td>
                                            <td>
                                                <div style="font-size: 0.9rem;">${book.author}</div>
                                                <div
                                                    style="font-size: 0.8rem; color: var(--text-muted); font-family: monospace;">
                                                    ${book.isbn}</div>
                                            </td>
                                            <td style="text-align: right;">
                                                <div style="display: inline-flex; gap: 0.5rem;">
                                                    <a href="books?action=history&id=${book.bookId}"
                                                        class="btn btn-secondary btn-icon-only">
                                                        <i class="ri-history-line"></i>
                                                    </a>
                                                    <a href="books?action=edit&id=${book.bookId}"
                                                        class="btn btn-secondary btn-icon-only">
                                                        <i class="ri-pencil-line"></i>
                                                    </a>
                                                    <a href="books?action=delete&id=${book.bookId}"
                                                        class="btn btn-danger btn-icon-only"
                                                        onclick="return confirm('Delete this book?')">
                                                        <i class="ri-delete-bin-line"></i>
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </main>
            </div>
        </body>

        </html>