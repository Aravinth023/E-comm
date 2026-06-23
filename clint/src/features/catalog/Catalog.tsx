import { useEffect, useState } from "react";
import type { Product } from "../../app/models/product";

function Catalog() {
  const [products, setProducts] = useState<Product[]>([]);

  useEffect(() => {
    const fetchData = async () => {
      try {
        const response = await fetch("http://localhost:8081/api/products");

        if (!response.ok) {
          throw new Error("Failed to fetch the data");
        }

        const data = await response.json();
        setProducts(data.content || data);
      } catch (error) {
        console.error(error);
      }
    };

    fetchData();
  }, []);

  return (
    <div>
      <h2>Catalog</h2>
      {products.map((p) => (
        <div key={p.id}>{p.name}</div>
      ))}
    </div>
  );
}

export default Catalog;