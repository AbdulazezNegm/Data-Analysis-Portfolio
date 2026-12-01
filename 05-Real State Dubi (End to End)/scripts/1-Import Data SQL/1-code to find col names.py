import glob
import os
import pandas as pd

# 1. مسار الفولدر اللي فيه ملفات الـ CSV (في المكان التاني على جهازك)
folder_path = r"D:\My_Project\1-Data Analysis\Real State Dubi (End to End)\0-Data Set"

# 2. تحديد مسار الفولدر اللي موجود فيه ملف الكود الحالي تلقائياً
try:
    # لو مشغل الكود من ملف بايثون عادي (.py) على VS Code أو PyCharm مثلاً
    script_dir = os.path.dirname(os.path.abspath(__file__))
except NameError:
    # لو مشغل الكود من Jupyter Notebook
    script_dir = os.getcwd()

# دمج مسار الكود مع اسم ملف التيكست الجديد
output_file = os.path.join(script_dir, "2 column name.txt")

# 3. فتح الملف وحفظ النتيجة
with open(output_file, "w", encoding="utf-8") as f:
    for file_path in glob.glob(os.path.join(folder_path, "*.csv")):
        file_name = os.path.basename(file_path)
        
        print("=" * 50, file=f)
        print(f"FILE: {file_name}", file=f)
        
        df = pd.read_csv(file_path, nrows=2)
        print("COLUMNS:", list(df.columns), file=f)
        print("SAMPLE DATA:", file=f)
        print(df.to_dict(orient="records"), file=f)
        print("\n", file=f)

print(f"تم حفظ النتيجة بنجاح بجانب ملف الكود في المسار:\n{output_file}")