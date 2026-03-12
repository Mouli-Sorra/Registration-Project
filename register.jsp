<%@ page import="java.sql.*" %>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String gender = request.getParameter("gender");
String dob = request.getParameter("dob");

String url = "jdbc:postgresql://localhost:5432/mouli";
String dbuser = "postgres";
String dbpass = "Mouli@123";

try {
    Class.forName("org.postgresql.Driver");
    Connection con = DriverManager.getConnection(url, dbuser, dbpass);

    String sql = "INSERT INTO users(username,password,email,phone,gender,dob) VALUES(?,?,?,?,?,?)";
    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1, username);
    ps.setString(2, password);
    ps.setString(3, email);
    ps.setString(4, phone);
    ps.setString(5, gender);
    ps.setDate(6, Date.valueOf(dob));

    ps.executeUpdate();

    response.sendRedirect("success.jsp");

} catch(Exception e) {
    out.println(e);
}
%>
