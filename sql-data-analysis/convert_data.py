import openpyxl
import csv

workbook = openpyxl.load_workbook(
    "data/Online_Retail.xlsx",
    read_only=True,
    data_only=True
)

sheet = workbook.active

with open("data/online_retail.csv", "w",
          newline="", encoding="utf-8") as file:
    writer = csv.writer(file)
    writer.writerows(sheet.values)

workbook.close()

print("Conversion complete!")