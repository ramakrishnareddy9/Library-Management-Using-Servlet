<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Library Dashboard</title>
        <link rel="stylesheet" href="css/style.css">
        <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    </head>

    <body>
        <div class="app-container">
            <jsp:include page="sidebar.jsp" />

            <main class="main-content">
                <div class="page-header">
                    <div>
                        <h1 class="page-title">Dashboard</h1>
                        <p style="color: var(--text-muted); margin-top: 0.25rem;">Overview of library operations</p>
                    </div>
                    <a href="borrow?action=issue" class="btn btn-primary">
                        <i class="ri-add-line"></i> Issue Book
                    </a>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-header">
                            <div>
                                <div class="stat-value">Member</div>
                                <div class="stat-label">Management</div>
                            </div>
                            <div class="stat-icon">
                                <i class="ri-team-line"></i>
                            </div>
                        </div>
                        <a href="members" class="btn btn-secondary btn-sm"
                            style="margin-top: auto; justify-content: center;">View All</a>
                    </div>

                    <div class="stat-card">
                        <div class="stat-header">
                            <div>
                                <div class="stat-value">Book</div>
                                <div class="stat-label">Catalog</div>
                            </div>
                            <div class="stat-icon">
                                <i class="ri-book-read-line"></i>
                            </div>
                        </div>
                        <a href="books" class="btn btn-secondary btn-sm"
                            style="margin-top: auto; justify-content: center;">View All</a>
                    </div>

                    <div class="stat-card">
                        <div class="stat-header">
                            <div>
                                <div class="stat-value" style="color: var(--warning);">Action</div>
                                <div class="stat-label">Required</div>
                            </div>
                            <div class="stat-icon" style="background: #fffbeb; color: var(--warning);">
                                <i class="ri-alarm-warning-fill"></i>
                            </div>
                        </div>
                        <a href="borrow?action=overdue" class="btn btn-secondary btn-sm"
                            style="margin-top: auto; justify-content: center;">Check Overdue</a>
                    </div>
                </div>

                <div class="card">
                    <div
                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                        <h3>Quick Actions</h3>
                    </div>
                    <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                        <a href="members?action=new" class="btn btn-secondary">
                            <i class="ri-user-add-line"></i> Add Member
                        </a>
                        <a href="books?action=new" class="btn btn-secondary">
                            <i class="ri-book-add-line"></i> Add Book
                        </a>
                        <a href="borrow?action=issue" class="btn btn-secondary">
                            <i class="ri-exchange-box-line"></i> Issue Book
                        </a>
                        <a href="borrow?action=overdue" class="btn btn-secondary">
                            <i class="ri-file-list-3-line"></i> Reports
                        </a>
                    </div>
                </div>
            </main>
        </div>
    </body>

    </html>