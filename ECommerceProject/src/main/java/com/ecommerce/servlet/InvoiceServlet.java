package com.ecommerce.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfWriter;

@WebServlet("/invoice")
public class InvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            response.setContentType(
                    "application/pdf");

            response.setHeader(
                    "Content-Disposition",
                    "attachment; filename=Invoice.pdf");

            Document document =
                    new Document();

            PdfWriter.getInstance(
                    document,
                    response.getOutputStream());

            document.open();

            document.add(
                    new Paragraph(
                    "E-Commerce Invoice"));

            document.add(
                    new Paragraph(
                    "---------------------------"));

            document.add(
                    new Paragraph(
                    "Thank You For Shopping"));

            document.add(
                    new Paragraph(
                    "Order Placed Successfully"));

            document.close();

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}