package com.bookhub.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

public class BookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final List<Book> store = new ArrayList<>();
    private static final AtomicInteger ID = new AtomicInteger(1);

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/book/add".equals(path) || "/add".equals(path) || "/".equals(path)) {
            req.getRequestDispatcher("/addBook.jsp").forward(req, resp);
            return;
        }
        // default: list books
        req.setAttribute("books", store);
        req.getRequestDispatcher("/viewBooks.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        String author = req.getParameter("author");
        String priceStr = req.getParameter("price");
        double price = 0;
        try { price = Double.parseDouble(priceStr); } catch(Exception e){}
        int id = ID.getAndIncrement();
        Book b = new Book(id, title, author, price);
        store.add(b);
        resp.sendRedirect(req.getContextPath() + "/books");
    }
}
