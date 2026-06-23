package com.ecommerce.sportscenter.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Product")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Integer id;

    @Column(name = "Name")
    private String name;

    @Column(name = "Description")
    private String description;

    // ✅ FIXED (Long → Double)
    @Column(name = "Price")
    private Double price;

    @Column(name = "PictureUrl")
    private String pictureUrl;

    // ✅ FIXED Lazy issue
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "ProductBrandId", referencedColumnName = "Id")
    @JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
    private Brand brand;

    // ✅ FIXED Lazy issue
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "ProductTypeId", referencedColumnName = "Id")
    @JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
    private Type type;
}