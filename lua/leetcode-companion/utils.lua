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
    "def execute_test_cases(raw_input, param_count, func, index=-1):",
    "    lines = [",
    "        line.strip()",
    "        for line in raw_input.strip().splitlines()",
    "        if line.strip()",
    "    ]",
    "",
    "    test_cases = []",
    "    if index != -1:",
    "        params = [",
    "            json.loads(line)",
    "            for line in lines[index * param_count:index * param_count + param_count]",
    "        ]",
    "",
    "        print(func(*params))",
    "        test_cases.append(params)",
    "        return test_cases",
    "",
    "    for i in range(0, len(lines), param_count):",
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
  local lines = { "sol = Solution()", 'execute_test_cases("""' }
  vim.list_extend(lines, vim.split(test_cases, "\n"))
  table.insert(lines, '""", ' .. param_count .. ", sol." .. function_name .. ")")
  return lines
end

return M
