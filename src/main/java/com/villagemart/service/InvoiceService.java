package com.villagemart.service;

import java.io.FileOutputStream;

import org.springframework.stereotype.Service;

import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;
import com.villagemart.model.Orders;

@Service
public class InvoiceService {

    public void generateInvoice(Orders order, String path) throws Exception {

        Document document = new Document();   // ✅ THIS NOW WORKS

        PdfWriter.getInstance(document, new FileOutputStream(path));

        document.open();

        document.add(new Paragraph("========= Village Mart Invoice ========="));
        document.add(new Paragraph("Order ID: " + order.getOrderId()));
        document.add(new Paragraph("Customer: " + order.getUser().getName()));
        document.add(new Paragraph("Total Amount: ₹" + order.getTotalAmount()));
        document.add(new Paragraph("Status: " + order.getStatus()));
        document.add(new Paragraph("======================================="));

        document.close();
    }
}
