<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>Members - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <h1 class="page-title">Members</h1>
                            <p style="color: var(--text-muted);">Manage library members</p>
                        </div>
                        <a href="members?action=new" class="btn btn-primary">
                            <i class="ri-user-add-line"></i> New Member
                        </a>
                    </div>

                    <div class="card">
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Name</th>
                                        <th>Contact Info</th>
                                        <th style="text-align: right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="member" items="${listMembers}">
                                        <tr>
                                            <td>
                                                <div style="font-weight: 500;">${member.name}</div>
                                                <div style="font-size: 0.8rem; color: var(--text-muted);">ID:
                                                    ${member.memberId}</div>
                                            </td>
                                            <td>
                                                <div
                                                    style="display: flex; align-items: center; gap: 0.5rem; margin-bottom: 0.2rem;">
                                                    <i class="ri-mail-line" style="color: var(--text-muted);"></i>
                                                    ${member.email}
                                                </div>
                                                <div style="display: flex; align-items: center; gap: 0.5rem;">
                                                    <i class="ri-phone-line" style="color: var(--text-muted);"></i>
                                                    ${member.phone}
                                                </div>
                                            </td>
                                            <td style="text-align: right;">
                                                <div style="display: inline-flex; gap: 0.5rem;">
                                                    <a href="members?action=view&id=${member.memberId}"
                                                        class="btn btn-secondary btn-icon-only">
                                                        <i class="ri-eye-line"></i>
                                                    </a>
                                                    <a href="members?action=edit&id=${member.memberId}"
                                                        class="btn btn-secondary btn-icon-only">
                                                        <i class="ri-pencil-line"></i>
                                                    </a>
                                                    <a href="members?action=delete&id=${member.memberId}"
                                                        class="btn btn-danger btn-icon-only"
                                                        onclick="return confirm('Delete this member?')">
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