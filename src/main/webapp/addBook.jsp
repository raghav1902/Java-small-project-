<%@ page contentType="text/html; charset=UTF-8" %>
<html><head><link rel='stylesheet' href='assets/css/styles.css'/><title>Add Book</title></head><body>
<div class='header'>Raghav BookHub</div>
<div class='container'>
<h2>Add New Book</h2>
<form action="${pageContext.request.contextPath}/book/add" method="post">
  Title: <input type="text" name="title" required/><br/>
  Author: <input type="text" name="author" required/><br/>
  Price: <input type="number" step="0.01" name="price" required/><br/>
  <button type="submit">Add Book</button>
</form>
<p><a href="${pageContext.request.contextPath}/books">View Books</a></p>
</div></body></html>
