

<%@ include file="db.jsp" %>

<%
    String name = request.getParameter("name");
    String date = request.getParameter("date");
    String venue = request.getParameter("venue");
    String desc = request.getParameter("description");

    PreparedStatement ps = con.prepareStatement(
            "INSERT INTO events (name, date, venue, description) VALUES (?,?,?,?)"
    );

    ps.setString(1, name);
    ps.setString(2, date);
    ps.setString(3, venue);
    ps.setString(4, desc);

    ps.executeUpdate();
%>

<script>
    alert("Event added successfully!");
    window.location = "adminHome.jsp";
</script>
