import os

def replace_in_file(filepath, replacements):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    for old, new in replacements:
        content = content.replace(old, new)
        
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)

pbxproj = r'C:\Users\Enyell\Documents\3105_v2-COBALT\3105_v2-COBALT\ThreeOneOSFive.xcodeproj\project.pbxproj'
replacements = [
    ('MARKETING_VERSION = 4.1;', 'MARKETING_VERSION = 5.1;')
]
replace_in_file(pbxproj, replacements)

print('Done!')
