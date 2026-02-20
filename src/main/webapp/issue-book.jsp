<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>Issue Book - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <h1 class="page-title">Issue Book</h1>
                            <p style="color: var(--text-muted);">Create new borrowing record</p>
                        </div>
                    </div>

                    <div style="max-width: 600px;">
                        <div class="card">
                            <form action="borrow?action=saveIssue" method="post">
                                <div class="form-group">
                                    <label>Select Member</label>
                                    <select name="memberId" class="form-control" required style="height: auto;">
                                        <option value="">Select a member...</option>
                                        <c:forEach var="member" items="${members}">
                                            <option value="${member.memberId}">${member.name} (ID: ${member.memberId})
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label>Select Book</label>
                                    <select name="bookId" class="form-control" required style="height: auto;">
                                        <option value="">Select a book...</option>
                                        <c:forEach var="book" items="${books}">
                                            <option value="${book.bookId}">${book.title} - ${book.author}</option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label>Due Date</label>
                                    <input type="date" name="dueDate" class="form-control" required />
                                </div>

                                <div style="margin-top: 2rem; display: flex; gap: 1rem;">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="ri-check-line"></i> Confirm Issue
                                    </button>
                                    <a href="index.jsp" class="btn btn-secondary">Cancel</a>
                                </div>
                            </form>
                        </div>
                    </div>
                </main>
            </div>
        </body>

        </html>