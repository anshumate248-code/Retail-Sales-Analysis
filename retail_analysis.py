import pandas as pd
df = pd.read_excel(
    "../Dataset/Online Retail.xlsx"
)
print("\nFirst 5 Rows:")
print(df.head())

print("\nDATASET SHAPE:")
print(df.shape)

print("\nCOLUMN NAMES:")
print(df.columns)

print("\nDATASET INFORMATION:")
df.info()

print("\nMISSING VALUES:")
print(df.isnull().sum())



# DATA QUALITY CHECKING


print("\nDUPLICATE RECORDS:")
print(df.duplicated().sum())


print("\nCANCELLED INVOICES:")
print(
    df["InvoiceNo"].astype(str)
    .str.startswith("C").sum()
)

print("\nNEGATIVE QUANTITIES:")
print((df["Quantity"] < 0).sum())


print("\nZERO OR NEGATIVE PRICES:")
print((df["UnitPrice"] <= 0).sum())


print("\nMISSING CUSTOMER IDs:")
print(df["CustomerID"].isnull().sum())




#3: DATA CLEANING

clean_df = df.copy()

clean_df = clean_df.drop_duplicates()

print("After removing duplicates:", clean_df.shape)
clean_df = clean_df[
    ~clean_df["InvoiceNo"].astype(str).str.startswith("C")
]

print("After removing cancelled invoices:", clean_df.shape)


clean_df = clean_df[clean_df["Quantity"] > 0]


clean_df = clean_df[clean_df["UnitPrice"] > 0]

print("After cleaning:", clean_df.shape)


clean_df["Revenue"] = (
    clean_df["Quantity"] * clean_df["UnitPrice"]
)

clean_df.to_csv(
    "../Dataset/cleaned_retail.csv",
    index=False
)

print("\nCLEANING COMPLETED!")
print("Final rows:", len(clean_df))
print("Total Revenue:", clean_df["Revenue"].sum())



# 4: BUSINESS KPI ANALYSIS

print("\n===== RETAIL SALES KPI ANALYSIS =====")

total_revenue = clean_df["Revenue"].sum()

total_orders = clean_df["InvoiceNo"].nunique()

total_customers = clean_df["CustomerID"].nunique()

total_products = clean_df["StockCode"].nunique()

average_order_value = total_revenue / total_orders

# Display results
print("Total Revenue: £", round(total_revenue, 2))
print("Total Orders:", total_orders)
print("Total Customers:", total_customers)
print("Total Products:", total_products)
print("Average Order Value: £", round(average_order_value, 2))

print("\n===== KPI ANALYSIS COMPLETED =====")




# DAY 5: EXPLORATORY DATA ANALYSIS (EDA)

import matplotlib.pyplot as plt

# CHART 1: MONTHLY SALES TREND

clean_df["Month"] = (
    clean_df["InvoiceDate"].dt.to_period("M").astype(str)
)

monthly_sales = (
    clean_df.groupby("Month")["Revenue"]
    .sum()
    .sort_index()
)

plt.figure(figsize=(12, 5))
plt.plot(monthly_sales.index, monthly_sales.values, marker="o")

plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Revenue (£)")
plt.xticks(rotation=45)
plt.grid(True)
plt.tight_layout()

plt.savefig("../Screenshots/monthly_sales.png")
plt.show()


# CHART 2: TOP 10 PRODUCTS BY REVENUE

top_products = (
    clean_df.groupby("Description")["Revenue"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)

plt.figure(figsize=(12, 6))
top_products.sort_values().plot(kind="barh")

plt.title("Top 10 Products by Revenue")
plt.xlabel("Revenue (£)")
plt.ylabel("Product")
plt.tight_layout()

plt.savefig("../Screenshots/top_products.png")
plt.show()


# CHART 3: COUNTRY-WISE SALES

country_sales = (
    clean_df.groupby("Country")["Revenue"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)

plt.figure(figsize=(12, 6))
country_sales.sort_values().plot(kind="barh")

plt.title("Top 10 Countries by Revenue")
plt.xlabel("Revenue (£)")
plt.ylabel("Country")
plt.tight_layout()

plt.savefig("../Screenshots/country_sales.png")
plt.show()


print("\nEDA COMPLETED SUCCESSFULLY!")
print("\nMONTHLY SALES:")
print(monthly_sales)

print("\nTOP 10 PRODUCTS:")
print(top_products)

print("\nTOP 10 COUNTRIES:")
print(country_sales)






