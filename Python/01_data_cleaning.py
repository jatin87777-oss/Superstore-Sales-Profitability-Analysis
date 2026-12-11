import pandas as pd
df = pd.read_csv("Data/Superstore.csv",encoding="latin1")

import numpy as np
df["Order Date"] = pd.to_datetime(df["Order Date"])
df["Ship Date"] = pd.to_datetime(df["Ship Date"])
df["Postal Code"] = df["Postal Code"].fillna(0)

df["Order_Year"] = df["Order Date"].dt.year
df["Shipping_Days"] = (df["Ship Date"] - df["Order Date"]).dt.days
df["Profit_Margin"] = ((df["Profit"] / df["Sales"])*100).round(2)
df["Discount_Bucket"] = np.where(
    df["Discount"] == 0 ,"No Discount",
    np.where(df["Discount"] <= 0.2,"Low (1-20%)",
                                 "High (>20%)")
)

df.to_csv("Data/Superstore_cleaned.csv",index=False)
print("Clean Successfully! Shape:",df.shape)
