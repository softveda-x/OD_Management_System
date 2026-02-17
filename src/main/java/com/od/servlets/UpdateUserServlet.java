package com.od.servlets;

import com.od.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Auth check: only teacher/admin allowed
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("index.jsp");
            return;
        }
        String roleSession = (String) session.getAttribute("userRole");
        if (roleSession == null || !(roleSession.equalsIgnoreCase("TEACHER") || roleSession.equalsIgnoreCase("STUDEN"))) {
            resp.sendRedirect("index.jsp");
            return;
        }

        String id = req.getParameter("id");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String role = req.getParameter("role");

        if (id == null || name == null || role == null) {
            resp.sendRedirect("manage_users.jsp?error=missing");
            return;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE users SET name=?, email=?, role=? WHERE id=?")) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, role.toUpperCase());
            ps.setInt(4, Integer.parseInt(id));
            int updated = ps.executeUpdate();
            if (updated > 0) {
                resp.sendRedirect("manage_users.jsp?updated=1");
            } else {
                resp.sendRedirect("manage_users.jsp?error=notfound");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("manage_users.jsp?error=db");
        }
    }
}
