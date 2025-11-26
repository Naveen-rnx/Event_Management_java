<%@ include file="db.jsp" %>
<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Events</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="container p-5">
<h2>All Events</h2>

<table class="table table-bordered">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Date</th>
        <th>Venue</th>
        <th>Action</th>
    </tr>

    <%
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM events");

        while(rs.next()){
    %>

    <tr>
        <td><%=rs.getInt("event_id")%></td>
        <td><%=rs.getString("name")%></td>
        <td><%=rs.getString("date")%></td>
        <td><%=rs.getString("venue")%></td>
        <td>
            <a href="registerEvent.jsp?id=<%=rs.getInt("event_id")%>" class="btn btn-success btn-sm">Register</a>
            <a href="viewParticipants.jsp?id=<%=rs.getInt("event_id")%>" class="btn btn-info btn-sm">Participants</a>
        </td>
    </tr>

    <% } %>

</table>
</body>
</html>
