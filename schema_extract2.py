import re
path = r'C:\Users\danie\Downloads\LaptopFixBot\laptopfi_sistema.sql'
with open(path, 'r', encoding='utf-8', errors='ignore') as f:
    lines = f.readlines()

schema = {}
current = None
for line in lines:
    m = re.match(r"CREATE TABLE `([^`]+)` \(", line)
    if m:
        current = m.group(1)
        schema[current] = []
        continue
    if current is not None:
        s = line.strip().lstrip(',')
        if s.startswith(') ENGINE') or s.startswith(')'):
            current = None
            continue
        if not s or s.startswith('--'):
            continue
        m2 = re.match(r'`([^`]+)`\s+([^,]+)', s)
        if m2:
            schema[current].append(m2.group(1))

for t, cols in schema.items():
    print(t + ':')
    print('  ' + ', '.join(cols))
    print()
