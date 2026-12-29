
import pandas as pd

# Load original dataset
df = pd.read_csv("dataset/superstore.csv")

print("Original dataset shape:", df.shape)

# 1. Convert date columns
df["Order Date"] = pd.to_datetime(
    df["Order Date"],
    errors="coerce"
)

df["Ship Date"] = pd.to_datetime(
    df["Ship Date"],
    errors="coerce"
)

# 2. Handle missing postal codes
# Keep missing values rather than deleting records
df["Postal Code"] = df["Postal Code"].astype("Int64")

# 3. Check duplicate records
print("\nDuplicate records:", df.duplicated().sum())

# 4. Check missing values
print("\nMissing values:")
print(df.isnull().sum())

# 5. Save cleaned dataset
df.to_csv("dataset/superstore_cleaned.csv", index=False)

print("\nData cleaning completed!")
print("Cleaned dataset shape:", df.shape)
