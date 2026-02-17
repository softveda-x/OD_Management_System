package com.od.servlets;

import com.od.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateEntryServlet")
public class UpdateEntryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null || !"TEACHER".equalsIgnoreCase((String)session.getAttribute("userRole"))) {
            resp.sendRedirect("index.jsp");
            return;
        }

        String id = req.getParameter("id");
        String name = req.getParameter("name");
        String roll = req.getParameter("roll_no");
        String reg = req.getParameter("reg_no");
        String od_date = req.getParameter("od_date");
        String od_time = req.getParameter("od_time");
        String reason = req.getParameter("reason");
        String permitted = req.getParameter("permitted");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
               "UPDATE od_entries SET name=?, roll_no=?, reg_no=?, od_date=?, od_time=?, reason=?, permitted=? WHERE id=?")) {
            ps.setString(1, name);
            ps.setString(2, roll);
            ps.setString(3, reg);
            ps.setString(4, od_date);
            ps.setString(5, od_time);
            ps.setString(6, reason);
            ps.setString(7, permitted);
            ps.setInt(8, Integer.parseInt(id));
            int u = ps.executeUpdate();
            if (u>0) resp.sendRedirect("teacher_view.jsp?updated=1");
            else resp.sendRedirect("teacher_view.jsp?error=notfound");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("teacher_view.jsp?error=db");
        }
    }
}
