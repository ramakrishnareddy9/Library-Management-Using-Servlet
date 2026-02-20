package com.library.controller;

import com.library.dao.MemberDAO;
import com.library.dao.MemberDAOImpl;
import com.library.model.Member;
import com.library.model.Borrow;
import com.library.dao.BorrowDAO;
import com.library.dao.BorrowDAOImpl;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/members")
public class MemberServlet extends HttpServlet {
    private MemberDAO memberDAO;
    private BorrowDAO borrowDAO;

    public void init() {
        memberDAO = new MemberDAOImpl();
        borrowDAO = new BorrowDAOImpl();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "insert":
                    insertMember(request, response);
                    break;
                case "delete":
                    deleteMember(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updateMember(request, response);
                    break;
                case "view":
                    viewMember(request, response);
                    break;
                default:
                    listMembers(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void listMembers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Member> listMembers = memberDAO.getAllMembers();
        request.setAttribute("listMembers", listMembers);
        RequestDispatcher dispatcher = request.getRequestDispatcher("member-list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("member-form.jsp");
        dispatcher.forward(request, response);
    }

    private void insertMember(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        Member newMember = new Member(name, age, phone, email);
        memberDAO.saveMember(newMember);
        response.sendRedirect("members");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        Member existingMember = memberDAO.getMemberById(id);
        request.setAttribute("member", existingMember);
        RequestDispatcher dispatcher = request.getRequestDispatcher("member-form.jsp");
        dispatcher.forward(request, response);
    }

    private void updateMember(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");

        Member member = new Member(name, age, phone, email);
        member.setMemberId(id);
        memberDAO.updateMember(member);
        response.sendRedirect("members");
    }

    private void deleteMember(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        memberDAO.deleteMember(id);
        response.sendRedirect("members");
    }

    private void viewMember(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        String status = request.getParameter("status");
        Member member = memberDAO.getMemberById(id);
        request.setAttribute("member", member);

        List<Borrow> borrows;
        if (status != null && !status.isEmpty()) {
            borrows = borrowDAO.getBorrowsByMemberAndStatus(id, status);
            request.setAttribute("filterStatus", status);
        } else {
            borrows = borrowDAO.getBorrowsByMember(id);
            request.setAttribute("filterStatus", "all");
        }
        request.setAttribute("borrowedBooks", borrows);
        RequestDispatcher dispatcher = request.getRequestDispatcher("member-view.jsp");
        dispatcher.forward(request, response);
    }
}
