import os
import re

def process_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()

    # Look for SizedBox wrapping an ElevatedButton
    # This is a complex pattern, maybe it's easier to just match ElevatedButton and its children
    # Since regex for nested brackets is hard, I will manually replace the ones I can find, or write a simpler regex.

    # Pattern:
    # SizedBox( \n width: double.infinity, \n height: 56, \n child: ElevatedButton( \n onPressed: (.*?), \n style: .*?, \n child: const CustomText\( \n text: '(.*?)', .*?\) \n \), \n )
    
    pattern = re.compile(
        r'SizedBox\(\s*width:\s*double\.infinity,\s*height:\s*\d+,\s*child:\s*ElevatedButton\(\s*onPressed:\s*(.*?),\s*style:\s*ElevatedButton\.styleFrom\([\s\S]*?\),\s*child:\s*(?:const\s*)?CustomText\(\s*text:\s*\'(.*?)\'[\s\S]*?\),\s*\),\s*\)',
        re.MULTILINE
    )

    def replacer(match):
        on_pressed = match.group(1)
        text = match.group(2)
        return f"CustomButton(\n  onTap: {on_pressed},\n  title: '{text}',\n  fillColor: AppColors.primary,\n)"

    new_content = pattern.sub(replacer, content)

    # Some might not have SizedBox wrapper
    pattern2 = re.compile(
        r'ElevatedButton\(\s*onPressed:\s*(.*?),\s*style:\s*ElevatedButton\.styleFrom\([\s\S]*?\),\s*child:\s*(?:const\s*)?CustomText\(\s*text:\s*\'(.*?)\'[\s\S]*?\),\s*\)',
        re.MULTILINE
    )

    def replacer2(match):
        on_pressed = match.group(1)
        text = match.group(2)
        return f"CustomButton(\n  onTap: {on_pressed},\n  title: '{text}',\n  fillColor: AppColors.primary,\n)"
        
    new_content = pattern2.sub(replacer2, new_content)

    if new_content != content:
        # Add import if missing
        if "import 'package:service_market_place_app/global_widgets/custom_button/custom_button.dart';" not in new_content:
            # Add after first import
            new_content = re.sub(r'(import .*?;)', r"\1\nimport 'package:service_market_place_app/global_widgets/custom_button/custom_button.dart';", new_content, count=1)
            
        with open(filepath, 'w') as f:
            f.write(new_content)
        print(f"Updated {filepath}")

for root, _, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            process_file(os.path.join(root, file))

