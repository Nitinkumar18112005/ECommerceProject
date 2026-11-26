<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<%
try {

    String id = request.getParameter("id");

    Connection con = DBConnection.getConnection();

    PreparedStatement ps =
        con.prepareStatement(
        "DELETE FROM cart WHERE id=?");

    ps.setInt(1, Integer.parseInt(id));

    ps.executeUpdate();

    response.sendRedirect("cart.jsp");

} catch(Exception e) {

    out.println("Error: " + e.getMessage());
}
%>