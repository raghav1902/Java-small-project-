<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bookhub.servlet.Book" %>
<html><head><link rel='stylesheet' href='assets/css/styles.css'/><title>Books</title></head><body>
<div class='header'>Raghav BookHub</div>
<div class='container'>
<h2>Available Books</h2>
<p><a href="${pageContext.request.contextPath}/book/add">Add New Book</a></p>
<table border="1" cellpadding="6">
<tr><th>ID</th><th>Title</th><th>Author</th><th>Price</th></tr>
<%
  List<Book> books = (List<Book>) request.getAttribute("books");
  if (books != null) {
    for (Book b : books) {
%>
<tr>
  <td><%=b.getId()%></td>
  <td><%=b.getTitle()%></td>
  <td><%=b.getAuthor()%></td>
  <td><%=b.getPrice()%></td>
</tr>
<%
    }
  }
%>
</table>
</div></body></html>
