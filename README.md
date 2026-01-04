## Restocking Analysis Results

| Product Name             | Category        | Warehouse Location | Current Stock | Avg Daily Sales | Days Remaining | Potential Revenue Loss ($) | Restock Rank |
|--------------------------|-----------------|--------------------|---------------|-----------------|----------------|----------------------------|--------------|
| Python Programming Book  | Books           | Dallas, TX         | 150           | 0.13            | 1200           | 39.99                      | 1            |
| Coffee Maker             | Home & Kitchen  | Los Angeles, CA    | 200           | 0.25            | 800            | 159.98                     | 2            |
| Bluetooth Speaker        | Electronics     | Seattle, WA        | 250           | 0.38            | 666.7          | 179.97                     | 3            |
| Laptop Stand             | Electronics     | Seattle, WA        | 300           | 0.25            | 1200           | 91.98                      | 4            |
| Desk Lamp                | Home & Kitchen  | Los Angeles, CA    | 400           | 0.13            | 3200           | 34.99                      | 5            |
s

## Summary (EN)

The analysis identifies products with the highest restocking priority based on
current stock levels and average daily sales.

Products with lower stock and higher sales velocity are ranked higher, as they
pose a greater risk of stockout and potential revenue loss.

---

## Database Improvement Suggestions (EN)

- Add indexes on `order_items.product_id` to improve query performance.
- Store pre-aggregated daily sales to reduce repeated calculations.
- Track product lead time to improve restocking accuracy.

---

## Підсумок (UA)

Проведений аналіз визначає товари з найвищим пріоритетом поповнення запасів
на основі поточного рівня запасів та середніх щоденних продажів.

Товари з нижчим рівнем запасів і вищою швидкістю продажів отримують вищий ранг,
оскільки вони мають більший ризик вичерпання запасів та потенційної втрати доходу.

---

## Пропозиції щодо покращення бази даних (UA)

- Додати індекси для `order_items.product_id` з метою підвищення продуктивності запитів.
- Зберігати попередньо агреговані щоденні продажі, щоб зменшити кількість повторних обчислень.
- Відстежувати час постачання товарів (lead time) для підвищення точності планування поповнення запасів.


