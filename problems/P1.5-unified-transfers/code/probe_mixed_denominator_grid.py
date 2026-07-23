"""Exact certificates for A044's mixed-radix denominator escape."""

from __future__ import annotations

from math import ceil, isqrt

from probe_multifeature_galois_span import rational_rank


def cyclotomic_power_coefficients(
    subgroup_order: int,
    exponent: int,
) -> tuple[int, ...]:
    """Represent zeta**exponent in the power basis through zeta**(r - 2)."""

    if subgroup_order < 3:
        raise ValueError("subgroup_order must be at least three")
    reduced = exponent % subgroup_order
    degree = subgroup_order - 1
    if reduced < degree:
        return tuple(int(index == reduced) for index in range(degree))
    return (-1,) * degree


def coefficient_columns(
    rows: tuple[tuple[int, ...], ...],
) -> tuple[tuple[int, ...], ...]:
    """Transpose coefficient rows and discard identically zero columns."""

    if not rows:
        return ()
    width = len(rows[0])
    if any(len(row) != width for row in rows):
        raise ValueError("coefficient rows must have equal length")
    columns = tuple(
        tuple(row[column] for row in rows) for column in range(width)
    )
    return tuple(column for column in columns if any(column))


def mixed_radix_exponent_pair(
    subgroup_order: int,
    block_size: int,
) -> tuple[tuple[int, ...], tuple[int, ...]]:
    """Return exponents u_j and v_j with v_j - u_j = j modulo r."""

    if subgroup_order < 5:
        raise ValueError("subgroup_order must be at least five")
    if block_size <= 1 or block_size >= subgroup_order:
        raise ValueError("block_size must lie strictly between one and r")
    denominator_exponents = []
    numerator_exponents = []
    for index in range(subgroup_order):
        block, remainder = divmod(index, block_size)
        denominator_exponents.append((-remainder) % subgroup_order)
        numerator_exponents.append((block * block_size) % subgroup_order)
    return tuple(denominator_exponents), tuple(numerator_exponents)


def mixed_radix_code_ranks(
    subgroup_order: int,
    block_size: int,
) -> tuple[int, int, int]:
    """Return denominator, numerator, and common rational-envelope ranks."""

    denominator_exponents, numerator_exponents = mixed_radix_exponent_pair(
        subgroup_order, block_size
    )
    denominator_rows = tuple(
        cyclotomic_power_coefficients(subgroup_order, exponent)
        for exponent in denominator_exponents
    )
    numerator_rows = tuple(
        cyclotomic_power_coefficients(subgroup_order, exponent)
        for exponent in numerator_exponents
    )
    denominator_columns = coefficient_columns(denominator_rows)
    numerator_columns = coefficient_columns(numerator_rows)
    denominator_rank = rational_rank(denominator_columns)
    numerator_rank = rational_rank(numerator_columns)
    common_rank = rational_rank(denominator_columns + numerator_columns)
    return denominator_rank, numerator_rank, common_rank


def projective_denominator_orbit_size(
    subgroup_order: int,
    denominator_exponents: tuple[int, ...],
) -> int:
    """Compute the Galois orbit size of a pure-root denominator shape."""

    if len(denominator_exponents) != subgroup_order:
        raise ValueError("the denominator must be indexed by all of C_r")
    base = denominator_exponents[0] % subgroup_order
    stabilizer_size = 0
    for multiplier in range(1, subgroup_order):
        scalar_exponent = (
            multiplier * base - base
        ) % subgroup_order
        if all(
            (multiplier * exponent - exponent) % subgroup_order
            == scalar_exponent
            for exponent in denominator_exponents
        ):
            stabilizer_size += 1
    return (subgroup_order - 1) // stabilizer_size


def monomial_graph_envelope_dimension(
    subgroup_order: int,
    denominator_exponents: tuple[int, ...],
    numerator_exponents: tuple[int, ...],
    frequency: int = 1,
) -> int:
    """Return the exact common code dimension from the incidence graph."""

    if len(denominator_exponents) != len(numerator_exponents):
        raise ValueError("the exponent lists must have equal length")
    if not denominator_exponents:
        raise ValueError("the exponent lists must be nonempty")
    if not 0 < frequency < subgroup_order:
        raise ValueError("frequency must be nonzero modulo r")
    for index, (left, right) in enumerate(
        zip(denominator_exponents, numerator_exponents, strict=True)
    ):
        if (right - left - frequency * index) % subgroup_order:
            raise ValueError("the quotient exponents do not form a character")

    left_vertices = sorted(set(denominator_exponents))
    right_vertices = sorted(set(numerator_exponents))
    adjacency: dict[tuple[str, int], set[tuple[str, int]]] = {}
    for left, right in zip(
        denominator_exponents, numerator_exponents, strict=True
    ):
        left_vertex = ("left", left)
        right_vertex = ("right", right)
        adjacency.setdefault(left_vertex, set()).add(right_vertex)
        adjacency.setdefault(right_vertex, set()).add(left_vertex)

    component_count = 0
    unseen = set(adjacency)
    while unseen:
        component_count += 1
        stack = [unseen.pop()]
        while stack:
            vertex = stack.pop()
            for neighbor in adjacency[vertex]:
                if neighbor in unseen:
                    unseen.remove(neighbor)
                    stack.append(neighbor)
    return len(left_vertices) + len(right_vertices) - component_count


def monomial_envelope_lower_bound(point_count: int) -> int:
    """Return min M with floor((M + 1)^2 / 4) at least point_count."""

    if point_count <= 0:
        raise ValueError("point_count must be positive")
    candidate = max(1, 2 * isqrt(point_count) - 1)
    while ((candidate + 1) ** 2) // 4 < point_count:
        candidate += 1
    return candidate


def balanced_mixed_radix_parameters(subgroup_order: int) -> tuple[int, int]:
    """Return block size and exact common rank for the balanced construction."""

    block_size = isqrt(subgroup_order)
    if block_size * block_size < subgroup_order:
        block_size += 1
    block_count = ceil(subgroup_order / block_size)
    return block_size, block_size + block_count - 1


def main() -> None:
    subgroup_order = 11
    block_size = 3
    denominator_exponents, numerator_exponents = mixed_radix_exponent_pair(
        subgroup_order, block_size
    )
    ranks = mixed_radix_code_ranks(subgroup_order, block_size)
    graph_rank = monomial_graph_envelope_dimension(
        subgroup_order,
        denominator_exponents,
        numerator_exponents,
    )
    orbit_size = projective_denominator_orbit_size(
        subgroup_order, denominator_exponents
    )
    print(
        f"r={subgroup_order}, block_size={block_size}, "
        f"ranks_q_p_common={ranks}, graph_rank={graph_rank}, "
        f"projective_orbit={orbit_size}, "
        f"monomial_lower_bound="
        f"{monomial_envelope_lower_bound(subgroup_order)}"
    )


if __name__ == "__main__":
    main()
