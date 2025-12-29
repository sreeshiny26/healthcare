-- Database Schema for Skincare Products

CREATE TABLE skincare_products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    brand VARCHAR(100),
    price DECIMAL(10, 2),
    rating DECIMAL(3, 2),
    category VARCHAR(50),
    contains_fragrance BOOLEAN
);

-- Smart Query for Skincare Recommendations
-- criteria: Moisturizer, No Fragrance, High Rating (> 4.5), Affordable (< 30)
SELECT product_name, brand, price, rating
FROM skincare_products
WHERE 
    category = 'Moisturizer' 
    AND contains_fragrance = FALSE 
    AND rating > 4.5 
    AND price < 30
ORDER BY rating DESC;
