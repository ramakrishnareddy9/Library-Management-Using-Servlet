<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>Overdue Books - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <h1 class="page-title">Overdue Books</h1>
                            <p style="color: var(--text-muted);">Books past their due date</p>
                        </div>
                    </div>

                    <div class="card">
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Member</th>
                                        <th>Book Details</th>
                                        <th>Issued On</th>
                                        <th>Due Date</th>
                                        <th style="text-align: right;">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="borrow" items="${overdueList}">
                                        <tr>
                                            <td>
                                                <div style="font-weight: 500;">${borrow.member.name}</div>
                                                <div style="font-size: 0.8rem; color: var(--text-muted);">
                                                    ${borrow.member.email}</div>
                                            </td>
                                            <td>
                                                <div style="font-weight: 500;">${borrow.book.title}</div>
                                                <div style="font-size: 0.8rem; color: var(--text-muted);">ID:
                                                    ${borrow.book.bookId}</div>
                                            </td>
                                            <td>${borrow.issueDate}</td>
                                            <td>
                                                <span class="badge badge-danger">
                                                    <i class="ri-error-warning-line"></i> ${borrow.dueDate}
                                                </span>
                                            </td>
                                            <td style="text-align: right;">
                                                <a href="borrow?action=return&id=${borrow.borrowId}"
                                                    class="btn btn-primary btn-sm">
                                                    <i class="ri-arrow-go-back-line"></i> Return
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty overdueList}">
                                        <tr>
                                            <td colspan="5" style="padding: 3rem; text-align: center;">
                                                <div style="font-size: 3rem; color: #cbd5e1; margin-bottom: 1rem;">
                                                    <i class="ri-checkbox-circle-line"></i>
                                                </div>
                                                <div style="color: var(--text-muted);">No overdue books found.
                                                    Everything is on time!</div>
                                            </td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </main>
            </div>
        </body>

        </html>