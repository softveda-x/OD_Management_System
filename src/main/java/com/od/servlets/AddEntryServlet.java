package com.od.servlets;

import com.od.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddEntryServlet")
public class AddEntryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("index.jsp");
            return;
        }
        int studentId = (int) session.getAttribute("userId");

        String name = req.getParameter("name");
        String roll = req.getParameter("roll_no");
        String reg = req.getParameter("reg_no");
        String date = req.getParameter("od_date"); // yyyy-mm-dd
        String time = req.getParameter("od_time");
        String reason = req.getParameter("reason");

        String sql = "INSERT INTO od_entries (student_id,name,roll_no,reg_no,od_date,od_time,reason,permitted) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setString(2, name);
            ps.setString(3, roll);
            ps.setString(4, reg);
            if (date != null && !date.isEmpty())
                ps.setDate(5, java.sql.Date.valueOf(date));
            else
                ps.setNull(5, java.sql.Types.DATE);
            ps.setString(6, time);
            ps.setString(7, reason);
            ps.setString(8, "Pending");
            ps.executeUpdate();
            resp.sendRedirect("student_entries.jsp?added=1");
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Error adding entry: " + e.getMessage());
        }
    }
}
