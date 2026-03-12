<%@ page import="java.sql.*" %>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");

String url = "jdbc:postgresql://localhost:5432/mouli";
String dbuser = "postgres";
String dbpass = "Mouli@123";

try {
    Class.forName("org.postgresql.Driver");
    Connection con = DriverManager.getConnection(url, dbuser, dbpass);

    String sql = "SELECT * FROM users WHERE username=? AND password=?";
    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1, username);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if(rs.next()) {
%>

<h2>Welcome <%= rs.getString("username") %></h2>
Email: <%= rs.getString("email") %><br>
Phone: <%= rs.getString("phone") %><br>
Gender: <%= rs.getString("gender") %><br>
DOB: <%= rs.getDate("dob") %><br>

<%
    } else {
        out.println("Invalid Username or Password ❌");
    }

} catch(Exception e) {
    out.println(e);
}
%>
