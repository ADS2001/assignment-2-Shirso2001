import evaluation
import argparse
from pathlib import Path
from os.path import isfile, join
import re
import sqlparse

BASE_PATH = str(Path(__file__).absolute().parent.parent.absolute())
DBS_PATH = join(BASE_PATH, "tests/run_dbs/")
GT_BASE_PATH = join(BASE_PATH, "tests/ground_truth/")
PRE_RUNNER_BASE_PATH = join(BASE_PATH, "tests/prerunner/")

NEST_NOT_ALLOWED = [1, 2, 3]
NEST_KEYWORDS = [r"GROUP\s{1,}BY", r"HAVING", r"IN", r"EXISTS", r"WITH"]
NEST_FUNCTIONS = [r'COUNT', r'SUM', r'AVG', r'MIN', r'MAX']
NEED_PRE_RUNNER = [10]

# Author: Brian Lin
# Date: 2025-09-21
# Updated: 2025-10-03
#   - Added to clean query before regex check
#   - Added check for if there are multiple queries
def check_nest(raw_query_string: str) -> bool:
    '''
    Check if the query string contains any nesting, aggregation, grouping, or multiple queries.
    Return True if it does, False otherwise
    '''
    queries = sqlparse.format(raw_query_string, strip_comments=True).strip()
    queries = queries.upper()
    queries = sqlparse.split(queries)
    # Multiple queries check
    if len(queries) > 1:
        return True
    for query in queries:
        for kw in NEST_KEYWORDS:
            if re.search(r'\b' + kw + r'\b', query, re.IGNORECASE):
                return True
        for func in NEST_FUNCTIONS:
            if re.search(r'\b' + func + r'\s*\(', query, re.IGNORECASE):
                return True
        # Check for subqueries using parentheses
        if re.search(r'\(\s*SELECT\b', query, re.IGNORECASE):
            return True
    return False

def main():
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('pos_arg', type=int, help='Query number')
    args = parser.parse_args()
    q_num = args.pos_arg
    q_path = join(BASE_PATH, f"Q{q_num:02}/q{q_num:02}.sql")
    gt_path = join(GT_BASE_PATH, f"q{q_num:02}/")

    if not isfile(q_path):
        print(f"  {q_path} does not exist")
        exit(1)
    
    query = ""
    with open(q_path, 'r') as f:
        query = f.read()

    if q_num in NEST_NOT_ALLOWED and check_nest(query):
        print(f"  Aggregation, grouping, or nesting is not allowed in Q{q_num:02}")
        exit(1)

    final_res = True
    for db_path in sorted(Path(DBS_PATH).glob('*.db')):

        if q_num in NEED_PRE_RUNNER:
            import sqlite3

            with open(PRE_RUNNER_BASE_PATH + f"/q{q_num:02}/{db_path.stem}.sql") as f:
                db = sqlite3.connect(str(db_path))
                cursor = db.cursor()
                cursor.executescript(f.read())
                db.commit()
                db.close()
                    
        jsonl_path = gt_path+f"{db_path.stem}.jsonl"
        res = evaluation.evaluate(str(db_path), query, jsonl_path)
        if res:
            print (f"  Test on {db_path.stem} Passed...")
        else:
            print (f"  Test on {db_path.stem} Failed...")
        
        final_res = final_res and res
            
    if final_res:
        print("  All query tests passed")
        exit(0)
    else:
        print("  Query tests Failed")
        exit(1)

if __name__ == "__main__":
    main()
