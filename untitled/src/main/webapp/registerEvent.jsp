<%
    int id = Integer.parseInt(request.getParameter("id"));
%>

<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="container p-5">
<h2>Register for Event</h2>

<form action="saveRegistration.jsp" method="post">
    <input type="hidden" name="event_id" value="<%=id%>">

    <input type="text" name="student_name" placeholder="Your Name" class="form-control mb-2" required>
    <input type="email" name="email" placeholder="Email" class="form-control mb-2" required>
    <input type="text" name="phone" placeholder="Phone Number" class="form-control mb-2" required>

    <button class="btn btn-success">Register</button>
</form>

</body>
</html>
