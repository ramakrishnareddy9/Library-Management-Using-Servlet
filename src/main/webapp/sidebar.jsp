<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <div class="sidebar">
        <a href="index.jsp" class="brand">
            <i class="ri-book-open-line"></i>
            <span>Library<span style="color: var(--text-muted); font-weight: 400;">Web</span></span>
        </a>

        <nav class="nav-links">
            <a href="index.jsp"
                class="nav-item ${pageContext.request.requestURI.endsWith('index.jsp') ? 'active' : ''}">
                <i class="ri-dashboard-line"></i>
                <span>Dashboard</span>
            </a>
            <a href="members" class="nav-item ${pageContext.request.requestURI.contains('member') ? 'active' : ''}">
                <i class="ri-user-smile-line"></i>
                <span>Members</span>
            </a>
            <a href="books"
                class="nav-item ${pageContext.request.requestURI.contains('book') && !pageContext.request.requestURI.contains('issue') ? 'active' : ''}">
                <i class="ri-book-2-line"></i>
                <span>Books</span>
            </a>
            <a href="borrow?action=issue"
                class="nav-item ${pageContext.request.requestURI.contains('issue') ? 'active' : ''}">
                <i class="ri-exchange-line"></i>
                <span>Circulation</span>
            </a>
            <a href="borrow?action=overdue"
                class="nav-item ${pageContext.request.requestURI.contains('overdue') ? 'active' : ''}">
                <i class="ri-alarm-warning-line"></i>
                <span>Overdue</span>
            </a>
        </nav>

        <div style="margin-top: auto; padding-top: 1rem; border-top: 1px solid var(--border);">
            <div style="display: flex; align-items: center; gap: 0.75rem;">
                <div
                    style="width: 32px; height: 32px; background: var(--primary); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: 600;">
                    A
                </div>
                <div>
                    <div style="font-weight: 500; font-size: 0.9rem;">Admin User</div>
                    <div style="font-size: 0.8rem; color: var(--text-muted);">Librarian</div>
                </div>
            </div>
        </div>
    </div>