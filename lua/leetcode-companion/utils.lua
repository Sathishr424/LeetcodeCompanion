local M = {}

function M.getHeader()
  return {
    "from typing import *",
    "from collections import defaultdict, deque, Counter",
    "from functools import lru_cache, cache",
    "from itertools import accumulate, combinations, permutations, product",
    "from bisect import bisect_left, bisect_right, insort",
    "from heapq import *",
    "from math import *",
    "from string import ascii_lowercase, ascii_uppercase",
    "from sortedcontainers import SortedList",
    "import random",
    "import re, json",
    "inf: int = 10**20",
    "",
    "def execute_test_cases(raw_input, param_count, func, limit=-1):",
    "    lines = [",
    "        line.strip()",
    "        for line in raw_input.strip().splitlines()",
    "        if line.strip()",
    "    ]",
    "",
    "    test_cases = []",
    "",
    "    for i in range(0, len(lines), param_count):",
    "        if limit != -1 and (i // param_count) == limit: break",
    "        params = [",
    "            json.loads(line)",
    "            for line in lines[i:i + param_count]",
    "        ]",
    "",
    "        print(func(*params))",
    "        test_cases.append(params)",
    "",
    "    return test_cases",
  }
end


function M.getFooter(test_cases, function_name, param_count)
  return {
    "sol = Solution()",
    'execute_test_cases("""',
    test_cases
    '""", ' .. param_count .. ', sol.'.. function_name ..')'
  }
end

return M
