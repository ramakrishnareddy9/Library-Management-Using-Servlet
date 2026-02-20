<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>Book History - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <div style="display: flex; align-items: center; gap: 1rem;">
                                <a href="books" class="btn btn-secondary btn-icon-only"><i
                                        class="ri-arrow-left-line"></i></a>
                                <h1 class="page-title">Book Details</h1>
                            </div>
                        </div>
                    </div>

                    <div class="form-grid">
                        <div>
                            <div class="card">
                                <div style="margin-bottom: 2rem;">
                                    <div
                                        style="width: 60px; height: 80px; background: #e2e8f0; border-radius: 4px; display: flex; align-items: center; justify-content: center; margin-bottom: 1rem;">
                                        <i class="ri-book-2-line" style="font-size: 2rem; color: #94a3b8;"></i>
                                    </div>
                                    <h2 style="font-size: 1.5rem; margin-bottom: 0.25rem;">${book.title}</h2>
                                    <div style="font-size: 1.1rem; color: var(--text-muted);">by ${book.author}</div>
                                </div>

                                <div class="form-group">
                                    <label>ISBN</label>
                                    <div style="font-family: monospace; font-size: 1.1rem;">${book.isbn}</div>
                                </div>
                                <div class="form-group">
                                    <label>Category</label>
                                    <span class="badge"
                                        style="background: #f1f5f9; color: var(--text-main); font-size: 0.9rem;">${book.category}</span>
                                </div>
                            </div>
                        </div>

                        <div>
                            <div class="card">
                                <h3 style="font-size: 1.25rem; margin-bottom: 1.5rem;">Circulation History</h3>
                                <div class="table-container">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Member</th>
                                                <th>Dates</th>
                                                <th>Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="borrow" items="${borrowHistory}">
                                                <tr>
                                                    <td>
                                                        <div style="font-weight: 500;">${borrow.member.name}</div>
                                                    </td>
                                                    <td style="font-size: 0.85rem;">
                                                        <div>Out: ${borrow.issueDate}</div>
                                                        <div style="color: var(--text-muted);">Due: ${borrow.dueDate}
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <span
                                                            class="badge ${borrow.status == 'ISSUED' ? 'badge-warning' : 'badge-success'}">
                                                            ${borrow.status}
                                                        </span>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty borrowHistory}">
                                                <tr>
                                                    <td colspan="3"
                                                        style="text-align: center; padding: 2rem; color: var(--text-muted);">
                                                        No circulation history available.
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </body>

        </html>