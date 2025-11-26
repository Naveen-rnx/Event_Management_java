<%@ include file="db.jsp" %>

<%
    int event_id = Integer.parseInt(request.getParameter("event_id"));
    String name = request.getParameter("student_name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");

    PreparedStatement ps = con.prepareStatement(
            "INSERT INTO participants (event_id, student_name, email, phone) VALUES (?,?,?,?)"
    );

    ps.setInt(1, event_id);
    ps.setString(2, name);
    ps.setString(3, email);
    ps.setString(4, phone);

    ps.executeUpdate();
%>

<script>
    alert("Registration Successful!");
    window.location = "viewEvents.jsp";
</script>
