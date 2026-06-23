package com.ecommerce.sportscenter.service;

import com.ecommerce.sportscenter.entity.Product;
import com.ecommerce.sportscenter.model.BrandResponse;
import com.ecommerce.sportscenter.model.ProductResponse;
import com.ecommerce.sportscenter.model.TypeResponse;
import com.ecommerce.sportscenter.repository.ProductRepository;
import lombok.extern.log4j.Log4j2;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Log4j2
public class ProductServiceImpl implements ProductService {

    private final ProductRepository productRepository;

    public ProductServiceImpl(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    // ======================
    // GET PRODUCT BY ID
    // ======================
    @Override
    public ProductResponse getProductById(Integer productId) {

        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new RuntimeException("Product not found"));

        return convertToResponse(product);
    }

    // ======================
    // GET ALL PRODUCTS
    // ======================
    @Override
    @Transactional
    public Page<ProductResponse> getProducts(Pageable pageable,
                                             Integer brandId,
                                             Integer typeId,
                                             String keyword) {

        Specification<Product> spec = Specification.where(null);

        // Filter by Brand
        if (brandId != null) {
            spec = spec.and((root, query, cb) ->
                    cb.equal(root.get("brand").get("id"), brandId));
        }

        // Filter by Type
        if (typeId != null) {
            spec = spec.and((root, query, cb) ->
                    cb.equal(root.get("type").get("id"), typeId));
        }

        // Search by Keyword
        if (keyword != null && !keyword.isEmpty()) {
            spec = spec.and((root, query, cb) ->
                    cb.like(
                            cb.lower(root.get("name")),
                            "%" + keyword.toLowerCase() + "%"
                    ));
        }

        return productRepository.findAll(spec, pageable)
                .map(this::convertToResponse);
    }

    // ======================
    // ENTITY → RESPONSE
    // ======================
    private ProductResponse convertToResponse(Product product) {

        return ProductResponse.builder()
                .id(product.getId())
                .name(product.getName())
                .description(product.getDescription())
                .price(product.getPrice())
                .pictureUrl(product.getPictureUrl())

                // ✅ Brand Mapping
                .productBrand(
                        product.getBrand() != null
                                ? new BrandResponse(
                                product.getBrand().getId(),
                                product.getBrand().getName()
                        )
                                : null
                )

                // ✅ Type Mapping
                .productType(
                        product.getType() != null
                                ? new TypeResponse(
                                product.getType().getId(),
                                product.getType().getName()
                        )
                                : null
                )

                .build();
    }
}