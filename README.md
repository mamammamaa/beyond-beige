# beyond-beige

# what colours really dominate our wardrobes?

An exploratory data analysis of 21,390 apparel products investigating how colour distributions vary across clothing types, genders, seasons and years.

## Tools & Skills
- SQL (DuckDB, DBeaver)
- Microsoft Excel
- Data cleaning and feature engineering
- SQL aggregations, CASE statements and window functions
- PivotTables and dashboard development

## Dashboard

![Beyond Beige Dashboard](dashboard.png)

## Methodology
1. Filtered and cleaned apparel product records.
2. Classified colours into three groups: Classic Neutrals, Warm Neutrals and Non-Neutrals.
3. Analysed colour distributions across years, genders, seasons and clothing types using SQL.
4. Developed an Excel dashboard with six visualisations.

## Colour Classification
Classic Neutrals: Black, White, Grey, Charcoal, Grey Melange, Off White and Navy Blue.
Warm Neutrals: Beige, Cream, Brown, Tan, Taupe, Nude, Skin, Khaki, Coffee Brown and Mushroom Brown.
Non-Neutrals: All remaining colours.

## Key Findings
- Neutral colours account for 49.8% of apparel listings.
- Warm neutrals represent only 6.1% of the dataset.
- Men's apparel has a higher proportion of classic neutrals than women's apparel (51.4% vs 34.9%).
- Trousers have the highest proportion of warm neutrals (31.1%) among clothing types with at least 100 products.
- No consistent increase in warm neutral representation was observed between 2010 and 2017.

## Dataset
Fashion Product Images Dataset, available on Kaggle.

## Limitations
- Historical catalogue data may not reflect current fashion trends.
- Product listings represent retail offerings rather than consumer purchases.
- Colour classifications are analyst-defined.
- Sample sizes vary across years and clothing categories.
- Malformed CSV records were skipped during import; the number skipped was not quantified.

## Project Files
- `analysis.sql` — SQL queries and analysis
- `dashboard.png` — Excel dashboard preview

## Conclusion

So is everything really becoming beige over years? I guess not quite! Warm neutrals make up only 6.1% of apparel listings, with no consistent increase over the years analysed. Colour distributions seem to depend more on what kind of clothing we're looking at than on a general shift towards beige. Of course, this is just one  dataset, so I would not dismiss the beige trend entirely. But it is interesting how data can challenge what we perceive to be true

## Data Source

[Fashion Product Images Dataset](https://www.kaggle.com/datasets/paramaggarwal/fashion-product-images-dataset) by Param Aggarwal, available on Kaggle.

This analysis uses the `styles.csv` file, filtered and cleaned to obtain 21,390 apparel listings.
