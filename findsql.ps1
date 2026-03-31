Get-ChildItem -Path "c:\Users\HUAWEI" -Filter "*.sql" -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 5 | Select-Object FullName
