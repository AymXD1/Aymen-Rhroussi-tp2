package com.aymen.rhroussi.billingservice.web;

import com.aymen.rhroussi.billingservice.entities.Bill;
import com.aymen.rhroussi.billingservice.feign.CustomerRestClient;
import com.aymen.rhroussi.billingservice.feign.ProductRestClient;
import com.aymen.rhroussi.billingservice.repository.BillRepository;
import com.aymen.rhroussi.billingservice.repository.ProductItemRepository;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class BillRestController {
    private BillRepository billRepository;
    private ProductItemRepository productItemRepository;
    private CustomerRestClient customerRestClient;
    private ProductRestClient productRestClient;

    public BillRestController(BillRepository billRepository, ProductItemRepository productItemRepository, CustomerRestClient customerRestClient, ProductRestClient productRestClient) {
        this.billRepository = billRepository;
        this.productItemRepository = productItemRepository;
        this.customerRestClient = customerRestClient;
        this.productRestClient = productRestClient;
    }

    @GetMapping("/fullBill/{id}")
    public Bill getBill(@PathVariable(name = "id") Long id) {
        Bill bill = billRepository.findById(id).orElse(null);
        if(bill != null) {
            bill.setCustomer(customerRestClient.findCustomerById(bill.getCustomerId()));
            bill.getProductItems().forEach(pi -> {
                pi.setProduct(productRestClient.findProductById(pi.getProductId()));
            });
        }
        return bill;
    }
}
