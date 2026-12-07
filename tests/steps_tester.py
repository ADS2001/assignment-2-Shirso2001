import argparse
from pathlib import Path
import json
import re
from os.path import isfile, join

BASE_PATH = str(Path(__file__).absolute().parent.parent.absolute())

def replace_new_line(matched_string):
    if matched_string:
        return matched_string.group(1) + re.sub(r'\n', r'\\n', matched_string.group(2))+matched_string.group(3)
    else:
        return matched_string

def custom_parser(multiline_string):
    # check if the input is bytes, if so decode it to string
    if isinstance(multiline_string, (bytes, bytearray)):
        multiline_string = multiline_string.decode()

    multiline_string = re.sub(r'\t', r' ', multiline_string)
    return re.sub(r'(\s*")(.*?)((?<!\\)")', replace_new_line, 
    multiline_string, flags=re.DOTALL)

def main():
    # Parse query number
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('pos_arg', type=int, help='Query number')
    args = parser.parse_args()
    query_num = args.pos_arg
    # Construct the path to steps.json
    # pad query_num to 2 digits with leading zeros
    steps_path = join(BASE_PATH, f"Q{query_num:02}", "steps.json")

    # Check if steps.json exists in the query folder
    if not isfile(steps_path):
        print(f"  {steps_path} does not exist")
        exit(1)
    
    steps = None

    # Try to load the steps.json file and check if it is valid json
    try:
        with open(steps_path, 'r') as f:
            input_json = custom_parser(f.read())
            steps = json.loads(input_json)
    except Exception as e:
        print("  Json File not valid: " + str(e))
        exit(1)

    root_keys = ["agent", "steps"]
    second_keys = ["thought", "observation", "action", "actionResponse"]
    
    # Check root keys
    for k in root_keys:
        if k not in steps:
            print(f"  {k} not in the json file")
            exit(1)

    if len(steps['agent']) == 0:
        print(f"  agent should be \"na\" or agent name (e.g. \"ChatGPT\")")
        exit(1)

    # Check if steps is a list
    if type(steps['steps']) not in (list,tuple):
            print(f"  steps in the file is not a list")
            exit(1)

    # Check each step
    for step in steps['steps']:
        if type(step) not in (dict, object):
            print(f"  {step} is not a correct step dict / object")
            exit(1)
        
        # Check second level keys
        for k in second_keys:
            if k not in step:
                print(f"  \"{k}\" should be a key in the step")
                exit(1)
    
    print("  All steps file tests passed")
    exit(0)

if __name__ == "__main__":
    main()
