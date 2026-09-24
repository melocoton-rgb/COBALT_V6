import os

filepath = r'C:\Users\Enyell\Documents\3105_v2-COBALT\3105_v2-COBALT\.github\workflows\build-ipa.yml'
with open(filepath, 'r', encoding='utf-8') as f:
    content = f.read()

target = '''          if [ -d "Parches_Incluidos" ]; then
            echo "Injecting Parches_Incluidos into the app bundle..."
            cp -R "Parches_Incluidos" "/Parches_Incluidos"
          fi'''

replacement = '''          if [ -d "Parches_Incluidos" ]; then
            echo "Encrypting Parches_Incluidos..."
            python3 -c '
import os, glob
key = b"COBALT_V5_1_SECURE_PATCH_XOR_KEY"
files = glob.glob("Parches_Incluidos/*.3105") + glob.glob("Parches_Incluidos/*.zip") + glob.glob("Parches_Incluidos/*.patch")
for f in files:
    with open(f, "rb") as file: data = bytearray(file.read())
    for i in range(len(data)): data[i] ^= key[i % len(key)]
    new_name = os.path.splitext(f)[0] + ".bin"
    with open(new_name, "wb") as file: file.write(data)
    os.remove(f)
            '
            echo "Injecting encrypted Parches_Incluidos into the app bundle..."
            cp -R "Parches_Incluidos" "/Parches_Incluidos"
          fi'''

if target in content:
    content = content.replace(target, replacement)
    with open(filepath, 'w', encoding='utf-8', newline='\n') as f:
        f.write(content)
    print('Updated build-ipa.yml')
else:
    print('Target not found')
