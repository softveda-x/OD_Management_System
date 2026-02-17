package com.od.servlets;

import com.od.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/DeleteEntryServlet")
public class DeleteEntryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("index.jsp");
            return;
        }
        String role = (String) session.getAttribute("userRole");
        if (role == null || !role.equalsIgnoreCase("TEACHER")) {
            resp.sendRedirect("index.jsp");
            return;
        }

        String idStr = req.getParameter("id");
        if (idStr == null) {
            resp.sendRedirect("teacher_view.jsp?error=missingid");
            return;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM od_entries WHERE id = ?")) {
            ps.setInt(1, Integer.parseInt(idStr));
            int affected = ps.executeUpdate();
            if (affected > 0) resp.sendRedirect("teacher_view.jsp?deleted=1");
            else resp.sendRedirect("teacher_view.jsp?error=notfound");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("teacher_view.jsp?error=db");
        }
    }
}
