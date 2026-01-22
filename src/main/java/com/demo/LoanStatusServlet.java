package com.demo;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/loanStatus")
public class LoanStatusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        LoanDAO dao = new LoanDAO();
        List<LoanApplication> loans = dao.getLoansByUser(user.getUserID());

        request.setAttribute("loans", loans);

        try {
            request.getRequestDispatcher("loanStatus.jsp")
                   .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
