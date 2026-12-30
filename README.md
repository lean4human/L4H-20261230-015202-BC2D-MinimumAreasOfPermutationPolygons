# Minimum areas of permutation polygons through twenty-three vertices

## Original statement

Choose a cyclic list of $n$ lattice points. Both coordinate lists must independently permute $1,\ldots,n$. Connect consecutive points, including the last to the first, to make a simple polygon. Require all distinct edges to be nonparallel. For $n=3,\ldots,23$ respectively, the reported minima of twice the area are $$3,2,3,8,9,7,9,8,11,12,12,13,14,14,15,16,17,18,19,20,21.$$ Each of the nineteen diagram placements in Pfoertner’s June 9 catalogue is admissible and attains the listed value for its order. The third and fourth placements are the same pentagon. The nine-sided polygon linked by Sigg is admissible and has twice-area $9$.

## Source or original work

Finite data from Hugo Pfoertner’s OEIS entry and the linked June catalogue and Sigg example, at the verified fifteenth revision.

## Definitions and assumptions

Orders are between three and twenty-three for the minima. Only the explicitly listed drawings and linked nine-vertex example are checked in the additional clauses.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Minimum area of permutation polygons with pairwise nonparallel sides

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A288/A288247.seq

Paper 6b3406c4391538f9adf71fcb / 7 / root

SHA-256: b0c04bb2858f1de40e7e43052621419a495fced4f35f51db63c180b0c5e5c368

OEIS A288247, revision fifteen, lines two and three and the illustrations and example linked on lines seven and eight

%S A288247 3,2,3,8,9,7,9,8,11,12,12,13,14,14,15,16,17,18,19,20,21
%N A288247 2 * smallest possible area of a simple n-sided lattice polygon whose vertex coordinates x and y are both independent permutations of the integers 1 ... n, subject to the condition that none of its edges are mutually parallel.
%H A288247 Hugo Pfoertner, <a href="/A288247/a288247.pdf">Minimum Area Lattice Polygons</a>, Illustrations for n = 3 ... 11.
%H A288247 Markus Sigg, <a href="http://antiton.de/PolygonalAreas/index.html?(1,1),(6,5),(9,7),(7,6),(3,3),(4,4),(8,9),(2,2),(5,8)">JavaScript visualization of lattice polygons</a>. Example showing the minimal 9-sided polygon.
