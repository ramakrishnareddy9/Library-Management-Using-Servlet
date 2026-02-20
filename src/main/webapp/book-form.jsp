<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>${book != null ? 'Edit Book' : 'New Book'} - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <h1 class="page-title">${book != null ? 'Edit Book' : 'Add New Book'}</h1>
                            <p style="color: var(--text-muted);">Enter book metadata</p>
                        </div>
                    </div>

                    <div style="max-width: 800px;">
                        <div class="card">
                            <form action="books?action=${book != null ? 'update' : 'insert'}" method="post">
                                <c:if test="${book != null}">
                                    <input type="hidden" name="id" value="${book.bookId}" />
                                </c:if>

                                <div class="form-grid">
                                    <div class="form-group full-width">
                                        <label>Book Title</label>
                                        <input type="text" name="title" value="${book.title}" class="form-control"
                                            required placeholder="e.g. The Great Gatsby" />
                                    </div>

                                    <div class="form-group">
                                        <label>Author</label>
                                        <input type="text" name="author" value="${book.author}" class="form-control"
                                            required placeholder="e.g. F. Scott Fitzgerald" />
                                    </div>

                                    <div class="form-group">
                                        <label>Category</label>
                                        <input type="text" name="category" value="${book.category}" class="form-control"
                                            required placeholder="e.g. Fiction" />
                                    </div>

                                    <div class="form-group">
                                        <label>ISBN</label>
                                        <input type="text" name="isbn" value="${book.isbn}" class="form-control"
                                            required placeholder="e.g. 978-3-16-148410-0" />
                                    </div>
                                </div>

                                <div
                                    style="margin-top: 2rem; display: flex; gap: 1rem; border-top: 1px solid var(--border); padding-top: 1.5rem;">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="ri-save-line"></i> Save Book
                                    </button>
                                    <a href="books" class="btn btn-secondary">Cancel</a>
                                </div>
                            </form>
                        </div>
                    </div>
                </main>
            </div>
        </body>

        </html>