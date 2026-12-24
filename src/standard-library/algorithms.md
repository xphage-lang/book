# Algorithms

The `algo` module is the dedicated home for classic algorithms:
sorting, searching, selection, prefix sums, priority queues,
union-find, graphs (traversal, shortest paths, spanning trees,
strongly connected components), and string search. The small helpers stay in
`collections` (`vec_sorted`, `vec_sort_by`, `vec_binary_search`,
`vec_index_of`); `algo` builds on them rather than duplicating
them, so `~link "algo"` gives you both surfaces.

```xphage
{{#include ../../examples/65-algo.xp}}
```

## Sorting and searching

`algo_sort` returns a sorted copy by stable merge sort — equal
elements keep their input order — and `algo_sort_desc` reverses
it. `algo_is_sorted` checks order. On a sorted list,
`algo_lower_bound` and `algo_upper_bound` find where a value
would insert, and `algo_count_sorted` counts its occurrences
from the two bounds. `algo_binary_search` and
`algo_linear_search` answer an index as an `Option`.

## Selection and prefix sums

`algo_min`/`algo_max` (and the `_index` variants) work for any
ordered element type and answer `None` on an empty list.
`algo_kth_smallest` finds the k-th smallest element (0-based)
by quickselect, without sorting; `algo_median_int` is the
median of an integer list as a `float`.

`algo_prefix_sum_int` builds running totals with one extra
leading zero, so the sum of any window is a single subtraction
through `algo_range_sum_int`. `algo_prefix_sum_float` is the
float twin.

## Priority queue

A binary min-heap lives directly in a `Vec<T>`:
`heap_push`/`heap_pop`/`heap_peek`, `heapify` to build one in
place, and `heap_sort` to extract a sorted copy. The `pq_*`
names are the same operations read as a priority queue —
smallest priority first. The max-heap twin (`heap_max_push`,
`heap_max_pop`, `heap_max_peek`, `heapify_max`,
`heap_sort_desc`, `pq_max_*`) serves largest first.

## Union-find

`uf_new(n)` creates `n` disjoint sets. `uf_union` merges two
sets and reports whether they were separate; `uf_connected`
asks whether two elements share a set; `uf_components` counts
the remaining groups and `uf_size_of` sizes one group. Path
compression and union by size keep operations near-constant.

## Graphs

Graphs are adjacency lists: `adj[u]` lists the out-neighbours
of `u` (add both directions for an undirected graph).
`graph_bfs` and `graph_dfs` return visit orders from a start
node. `graph_topo_sort` orders a directed graph so every node
precedes its out-neighbours, answering `None` when the graph
has a directed cycle (`graph_has_cycle` asks directly).

For weighted graphs, each entry is a `(neighbour, weight)`
pair and `graph_dijkstra` returns the shortest distance to
every node, with `-1` for unreachable nodes. Weights must be
non-negative; a negative weight is a named panic, because
Dijkstra's algorithm would otherwise answer silently wrong.

When weights may be negative, `graph_bellman_ford` returns the
distances paired with a `reachable` table (a negative distance
is legal, so no sentinel could mean "unreachable"), or `None`
when a negative-weight cycle is reachable from the start.
`graph_floyd_warshall` does the same for every pair of nodes
at once, answering `None` if the graph contains any negative
cycle. `graph_astar` searches toward one goal: you supply a
heuristic estimate of the remaining cost for each node, and
it returns the node path — a shortest one as long as your
heuristic never overestimates — or `None` when the goal is
unreachable.

For an undirected weighted graph, `graph_kruskal` (over a list
of `(u, v, weight)` edges) and `graph_prim` (over the
adjacency list, from a start node) return the edges of a
minimum spanning tree; on a disconnected graph Kruskal
returns a minimum spanning forest. `graph_scc` partitions a
directed graph into its strongly connected components — the
groups inside which every node can reach every other — each
component sorted ascending.

## String search

`algo_kmp_search` finds every occurrence of a pattern —
including overlapping ones — as byte offsets, using the
Knuth-Morris-Pratt failure function, so the scan never backs
up. `algo_kmp_first` answers the first offset as an `Option`.
An empty pattern matches nowhere.

`algo_next_permutation_int` advances a list to its next
lexicographic permutation in place, and `algo_rotate_left`
returns a rotated copy.
