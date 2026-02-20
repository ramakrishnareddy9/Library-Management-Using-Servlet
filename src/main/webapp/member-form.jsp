<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <title>${member != null ? 'Edit Member' : 'New Member'} - LibraryWeb</title>
            <link rel="stylesheet" href="css/style.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <div class="app-container">
                <jsp:include page="sidebar.jsp" />

                <main class="main-content">
                    <div class="page-header">
                        <div>
                            <h1 class="page-title">${member != null ? 'Edit Profile' : 'New Registration'}</h1>
                            <p style="color: var(--text-muted);">Enter member details below</p>
                        </div>
                    </div>

                    <div style="max-width: 800px;">
                        <div class="card">
                            <form action="members?action=${member != null ? 'update' : 'insert'}" method="post">
                                <c:if test="${member != null}">
                                    <input type="hidden" name="id" value="${member.memberId}" />
                                </c:if>

                                <div class="form-grid">
                                    <div class="form-group full-width">
                                        <label>Full Name</label>
                                        <input type="text" name="name" value="${member.name}" class="form-control"
                                            required placeholder="e.g. John Doe" />
                                    </div>

                                    <div class="form-group">
                                        <label>Email Address</label>
                                        <input type="email" name="email" value="${member.email}" class="form-control"
                                            required placeholder="john@example.com" />
                                    </div>

                                    <div class="form-group">
                                        <label>Phone Number</label>
                                        <input type="text" name="phone" value="${member.phone}" class="form-control"
                                            required placeholder="+1 234 567 890" />
                                    </div>

                                    <div class="form-group">
                                        <label>Age</label>
                                        <input type="number" name="age" value="${member.age}" class="form-control"
                                            required style="width: 100px;" />
                                    </div>
                                </div>

                                <div
                                    style="margin-top: 2rem; display: flex; gap: 1rem; border-top: 1px solid var(--border); padding-top: 1.5rem;">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="ri-save-line"></i> Save Changes
                                    </button>
                                    <a href="members" class="btn btn-secondary">Cancel</a>
                                </div>
                            </form>
                        </div>
                    </div>
                </main>
            </div>
        </body>

        </html>