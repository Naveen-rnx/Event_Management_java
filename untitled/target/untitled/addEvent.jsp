
<html>
<head>
    <title>Add Event</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="container p-5">
<h2>Add New Event</h2>

<form action="insertEvent.jsp" method="post">
    <input type="text" name="name" placeholder="Event Name" class="form-control mb-2" required>
    <input type="text" name="date" placeholder="Date" class="form-control mb-2" required>
    <input type="text" name="venue" placeholder="Venue" class="form-control mb-2" required>
    <textarea name="description" placeholder="Event Description"
              class="form-control mb-2"></textarea>
    <button class="btn btn-success">Add Event</button>
</form>

</body>
</html>
