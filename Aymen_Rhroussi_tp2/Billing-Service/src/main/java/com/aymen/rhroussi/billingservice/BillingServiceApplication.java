package com.aymen.rhroussi.billingservice;

import com.aymen.rhroussi.billingservice.entities.Bill;
import com.aymen.rhroussi.billingservice.entities.ProductItem;
import com.aymen.rhroussi.billingservice.feign.CustomerRestClient;
import com.aymen.rhroussi.billingservice.feign.ProductRestClient;
import com.aymen.rhroussi.billingservice.repository.BillRepository;
import com.aymen.rhroussi.billingservice.repository.ProductItemRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.openfeign.EnableFeignClients;
import org.springframework.context.annotation.Bean;

import java.util.Collection;
import java.util.Date;
import java.util.Random;

@SpringBootApplication
@EnableFeignClients
public class BillingServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(BillingServiceApplication.class, args);
    }

    @Bean
    CommandLineRunner start(BillRepository billRepository, ProductItemRepository productItemRepository,
                            CustomerRestClient customerRestClient, ProductRestClient productRestClient) {
        return args -> {
            // Seed data logic can be added here
        };
    }
}
