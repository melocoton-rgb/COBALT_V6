import os

def replace_in_file(filepath, replacements):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    for old, new in replacements:
        content = content.replace(old, new)
        
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)

github_workflow = r'C:\Users\Enyell\Documents\3105_v2-COBALT\3105_v2-COBALT\.github\workflows\build-ipa.yml'
workflow_replacements = [
    ('COBALT_V4.1.ipa', 'COBALT_V5.1.ipa'),
    ('COBALT_V4.1-ipa', 'COBALT_V5.1-ipa')
]
replace_in_file(github_workflow, workflow_replacements)

firestore_rules = r'C:\Users\Enyell\Documents\3105_v2-COBALT\3105_v2-COBALT\firestore.rules'
firestore_replacements = [
    ('== "V4.1";', '== "V5.1";')
]
replace_in_file(firestore_rules, firestore_replacements)

print('Done!')
