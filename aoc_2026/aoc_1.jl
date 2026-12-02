### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ eb5dfdae-3215-492f-82e8-d6fc5ba1f1cf
file = open("input_01.txt")

# ╔═╡ 6f83834f-ef42-4684-a973-c330847896b9
stub = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"""

# ╔═╡ 359ae566-3aa1-4fdf-95ee-45f6bf48fb6e
lines = Iterators.map(l -> parse(Int, l),
          Iterators.filter(!isempty,
            Iterators.map(strip, eachline(file))))

# ╔═╡ 29288046-7cc7-4a0a-982e-9e6590b19883
counts = foldl(lines; init = Dict{Int,Int}()) do d, n
    d[n] = get(d, n, 0) + 1
    d
end

# ╔═╡ 3f39a4da-1db3-4dcc-9449-f1fe0d57b14e
top3 = first(sort(collect(counts), by = last, rev = true), 3)

# ╔═╡ a483eb78-16d3-471f-a2d6-e5955df23bf9
first.(top3) |> prod

# ╔═╡ 13c68bff-342e-4820-97df-d60364084b1f
last3 = first(sort(collect(counts), by = last, rev = false), 3)

# ╔═╡ 1cdbce13-fb5f-4aff-b1ab-9e86e136b381
first.(last3) |> prod

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.4"
manifest_format = "2.1"
project_hash = "71853c6197a6a7f222db0f1978c7cb232b87c5ee"

[deps]
"""

# ╔═╡ Cell order:
# ╠═eb5dfdae-3215-492f-82e8-d6fc5ba1f1cf
# ╠═6f83834f-ef42-4684-a973-c330847896b9
# ╠═359ae566-3aa1-4fdf-95ee-45f6bf48fb6e
# ╠═29288046-7cc7-4a0a-982e-9e6590b19883
# ╠═3f39a4da-1db3-4dcc-9449-f1fe0d57b14e
# ╠═a483eb78-16d3-471f-a2d6-e5955df23bf9
# ╠═13c68bff-342e-4820-97df-d60364084b1f
# ╠═1cdbce13-fb5f-4aff-b1ab-9e86e136b381
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
