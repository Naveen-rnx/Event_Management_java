<%@ include file="db.jsp" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
%>

<html>
<head>
    <title>Participants</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="container p-5">
<h2>Participants</h2>

<table class="table table-bordered">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Phone</th>
    </tr>

    <%
        PreparedStatement ps = con.prepareStatement("SELECT * FROM participants WHERE event_id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        while(rs.next()){
    %>

    <tr>
        <td><%=rs.getInt("p_id")%></td>
        <td><%=rs.getString("student_name")%></td>
        <td><%=rs.getString("email")%></td>
        <td><%=rs.getString("phone")%></td>
    </tr>

    <% } %>
</table>

</body>
</html>
