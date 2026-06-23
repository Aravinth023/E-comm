package com.ecommerce.sportscenter.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ProductResponse {

    private Integer id;
    private String name;
    private String description;

    // ✅ FIX 1
    private Double price;

    private String pictureUrl;

    // ✅ FIX 2 (Object instead of String)
    private BrandResponse productBrand;

    // ✅ FIX 3 (Object instead of String)
    private TypeResponse productType;
}