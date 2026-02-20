<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>Member Details - LibraryWeb</title>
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
                                <a href="members" class="btn btn-secondary btn-icon-only"><i
                                        class="ri-arrow-left-line"></i></a>
                                <h1 class="page-title">Member Profile</h1>
                            </div>
                        </div>
                    </div>

                    <div class="form-grid">
                        <div>
                            <div class="card">
                                <div style="display: flex; align-items: center; gap: 1.5rem; margin-bottom: 2rem;">
                                    <div
                                        style="width: 80px; height: 80px; background: var(--bg-body); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2.5rem; color: var(--text-muted);">
                                        <i class="ri-user-line"></i>
                                    </div>
                                    <div>
                                        <h2 style="font-size: 1.5rem; margin-bottom: 0.25rem;">${member.name}</h2>
                                        <span class="badge badge-success">Active Member</span>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label>Email Address</label>
                                    <div style="font-size: 1.1rem;">${member.email}</div>
                                </div>
                                <div class="form-group">
                                    <label>Phone Number</label>
                                    <div style="font-size: 1.1rem;">${member.phone}</div>
                                </div>
                                <div class="form-group">
                                    <label>Age</label>
                                    <div style="font-size: 1.1rem;">${member.age} years old</div>
                                </div>

                                <div
                                    style="margin-top: 2rem; padding-top: 1.5rem; border-top: 1px solid var(--border);">
                                    <a href="members?action=edit&id=${member.memberId}" class="btn btn-primary"
                                        style="width: 100%; justify-content: center;">
                                        <i class="ri-pencil-line"></i> Edit Profile
                                    </a>
                                </div>
                            </div>
                        </div>

                        <div>
                            <div class="card">
                                <div
                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                                    <h3 style="font-size: 1.25rem;">Borrowing History</h3>
                                    <div style="display: flex; gap: 0.5rem;">
                                        <a href="members?action=view&id=${member.memberId}&status=ISSUED"
                                            class="btn ${filterStatus == 'ISSUED' ? 'btn-primary' : 'btn-secondary'} btn-sm">Active</a>
                                        <a href="members?action=view&id=${member.memberId}&status=RETURNED"
                                            class="btn ${filterStatus == 'RETURNED' ? 'btn-primary' : 'btn-secondary'} btn-sm">Returned</a>
                                        <a href="members?action=view&id=${member.memberId}"
                                            class="btn ${filterStatus == 'all' ? 'btn-primary' : 'btn-secondary'} btn-sm">All</a>
                                    </div>
                                </div>

                                <div class="table-container">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Book</th>
                                                <th>Dates</th>
                                                <th>Status</th>
                                                <th></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="borrow" items="${borrowedBooks}">
                                                <tr>
                                                    <td>
                                                        <div style="font-weight: 500;">${borrow.book.title}</div>
                                                    </td>
                                                    <td style="font-size: 0.85rem;">
                                                        <div>Issue: ${borrow.issueDate}</div>
                                                        <div style="color: var(--text-muted);">Due: ${borrow.dueDate}
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <span
                                                            class="badge ${borrow.status == 'ISSUED' ? 'badge-warning' : 'badge-success'}">
                                                            ${borrow.status}
                                                        </span>
                                                    </td>
                                                    <td style="text-align: right;">
                                                        <c:if test="${borrow.status == 'ISSUED'}">
                                                            <a href="borrow?action=return&id=${borrow.borrowId}&memberId=${member.memberId}"
                                                                class="btn btn-primary btn-sm">Return</a>
                                                        </c:if>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty borrowedBooks}">
                                                <tr>
                                                    <td colspan="4"
                                                        style="text-align: center; padding: 2rem; color: var(--text-muted);">
                                                        No records found for this filter.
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