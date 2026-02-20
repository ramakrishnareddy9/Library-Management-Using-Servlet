package com.library.controller;

import com.library.dao.BookDAO;
import com.library.dao.BookDAOImpl;
import com.library.dao.BorrowDAO;
import com.library.dao.BorrowDAOImpl;
import com.library.dao.MemberDAO;
import com.library.dao.MemberDAOImpl;
import com.library.model.Book;
import com.library.model.Borrow;
import com.library.model.Member;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/borrow")
public class BorrowServlet extends HttpServlet {
    private BorrowDAO borrowDAO;
    private MemberDAO memberDAO;
    private BookDAO bookDAO;

    public void init() {
        borrowDAO = new BorrowDAOImpl();
        memberDAO = new MemberDAOImpl();
        bookDAO = new BookDAOImpl();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null)
            action = "list";

        try {
            switch (action) {
                case "issue":
                    showIssueForm(request, response);
                    break;
                case "saveIssue":
                    saveIssue(request, response);
                    break;
                case "return":
                    returnBook(request, response);
                    break;
                case "overdue":
                    listOverdue(request, response);
                    break;
                default:
                    // list active borrows or redirect home
                    response.sendRedirect("index.jsp");
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void showIssueForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Member> members = memberDAO.getAllMembers();
        List<Book> books = bookDAO.getAllBooks();
        request.setAttribute("members", members);
        request.setAttribute("books", books);
        RequestDispatcher dispatcher = request.getRequestDispatcher("issue-book.jsp");
        dispatcher.forward(request, response);
    }

    private void saveIssue(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Long memberId = Long.parseLong(request.getParameter("memberId"));
        Long bookId = Long.parseLong(request.getParameter("bookId"));
        String dueDateStr = request.getParameter("dueDate");
        LocalDate dueDate = LocalDate.parse(dueDateStr);
        LocalDate issueDate = LocalDate.now();

        Member member = memberDAO.getMemberById(memberId);
        Book book = bookDAO.getBookById(bookId);

        Borrow borrow = new Borrow(member, book, issueDate, dueDate, "ISSUED");
        borrowDAO.issueBook(borrow);
        response.sendRedirect("members?action=view&id=" + memberId);
    }

    private void returnBook(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Long borrowId = Long.parseLong(request.getParameter("id"));
        borrowDAO.returnBook(borrowId);
        // Redirect back to where? Maybe referrer or member view.
        String memberId = request.getParameter("memberId");
        if (memberId != null) {
            response.sendRedirect("members?action=view&id=" + memberId);
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    private void listOverdue(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Borrow> overdueList = borrowDAO.getOverdueBooks();
        request.setAttribute("overdueList", overdueList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("overdue-list.jsp");
        dispatcher.forward(request, response);
    }
}
