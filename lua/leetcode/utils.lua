local M = {}

function M.getDefaultImports()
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
    "import re",
  }
end

return M
