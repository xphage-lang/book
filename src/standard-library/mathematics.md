# Mathematics

The `math` module has three layers. The elementary functions —
`sqrt`, `pow`, `exp`, `log`, `sin`, `cos`, `floor`, `ceil` and their
relatives — are the platform C library's libm, reached through
`extern "C"`, so they are the same correctly rounded functions every
backend already links. Around them sits a layer of XPhage helpers:
integer arithmetic, interpolation, bit operations and statistics.
The third layer is geometry: `Vec2` and `Vec3` values with the
operations games and graphics code reach for. Constants `PI`, `E`,
`TAU` and `PHI` are ordinary bindings you can read anywhere.

```xphage
{{#include ../../examples/13-math.xp}}
```

## Integers and floats

`min`, `max` and `clamp` work on `int`; `minf`, `maxf` and `clampf`
are the `float` forms. `abs` and `sign` handle floats, `fract` takes
the fractional part, and `to_rad`/`to_deg` convert angles. For
integers, `gcd` and `lcm` take absolute values first (so `gcd(0, 0)`
is `0`), `math_isqrt` returns the integer square root as an `Option`
— a negative input has no answer — and `gcd_all` folds `gcd` over a
whole list. `float_is_nan`, `float_is_infinite` and
`float_is_finite` classify a float, and `hypot` computes
`sqrt(a*a + b*b)` without overflow.

## Interpolation and easing

Animation and UI code gets `lerp` (and `lerp_clamp`, which pins the
parameter to `0..1`), `smoothstep` and `smootherstep` for easing,
`map_range` for rescaling a value from one interval to another, and
`bezier3`/`bezier4` for quadratic and cubic Bézier curves.

## Statistics

Statistics helpers take a `ref Vec<float>` and return
`Option<float>`: the mean of no values is absence, not zero.
`stat_sum`, `stat_mean`, `stat_min`, `stat_max`, `stat_median`,
`stat_variance` and `stat_stddev` cover the usual summaries;
variance and standard deviation are population statistics (they
divide by *n*).

## Randomness with explicit state

Randomness is a value, not a hidden global. `rng_new(seed)` creates
an `Rng`; each draw takes it as `mut_ref` and advances it, so the
same seed always produces the same sequence on every backend — tests
stay reproducible, and two generators never interfere.

```xphage
{{#include ../../examples/27-math-rng.xp}}
```

Draw with `rng_int` (inclusive bounds), `rng_float`, `rng_float_range`,
`rng_bool`, `rng_gaussian` for a normal distribution, or
`rng_next_u64` for raw bits. When you need unpredictability rather
than reproducibility — keys, tokens, session ids — use the `crypt`
module's `crypt_rand_bytes` and `crypt_rand_token` instead
([Cryptography](cryptography.md)).

## Bits and vectors

`bit_count`, `bit_leading_zeros`, `bit_trailing_zeros`,
`bit_reverse`, `is_power_of_two` and `next_power_of_two` cover the
bit-level chores. `Vec2` and `Vec3` are forges with `x`, `y` (and
`z`) fields; the `vec2_*` and `vec3_*` pulses add, subtract, scale,
dot, measure, normalise, interpolate and — for `Vec3` — cross,
reflect and refract. Normalising the zero vector returns the zero
vector, a documented convention that keeps NaNs out of geometry code.

```xphage
{{#include ../../examples/40-math-more.xp}}
```

```text
mean 4
median 4
lerp halfway: 5, smoothstep: 0.5
map_range: 0.25
bits in 255: 8, power of two? true
next power of two after 100: 128
vec2 length 5, dot with itself 25
cross z 1, hypot(3, 4) 5
isqrt(144) = 12
```

## Reference

| Group | Pulses |
|---|---|
| Constants | `PI`, `E`, `TAU`, `PHI` |
| libm | `sqrt`, `cbrt`, `pow`, `exp`, `exp2`, `log`, `log2`, `log10`, `fabs`, `floor`, `ceil`, `round`, `trunc`, `sin`, `cos`, `tan`, `asin`, `acos`, `atan`, `atan2`, `sinh`, `cosh`, `tanh` |
| Float helpers | `abs`, `sign`, `fract`, `to_rad`, `to_deg`, `minf`, `maxf`, `clampf`, `hypot`, `float_is_nan`, `float_is_infinite`, `float_is_finite` |
| Integer helpers | `min`, `max`, `clamp`, `gcd`, `lcm`, `gcd_all`, `math_isqrt` |
| Interpolation | `lerp`, `lerp_clamp`, `smoothstep`, `smootherstep`, `map_range`, `bezier3`, `bezier4` |
| Statistics | `stat_sum`, `stat_mean`, `stat_min`, `stat_max`, `stat_median`, `stat_variance`, `stat_stddev` |
| Random | `rng_new`, `rng_next_u64`, `rng_int`, `rng_float`, `rng_float_range`, `rng_bool`, `rng_gaussian` |
| Bits | `bit_count`, `bit_leading_zeros`, `bit_trailing_zeros`, `bit_reverse`, `is_power_of_two`, `next_power_of_two` |
| Vectors | `vec2_add`, `vec2_sub`, `vec2_scale`, `vec2_dot`, `vec2_length`, `vec2_length_sq`, `vec2_normalize`, `vec2_lerp`, `vec2_distance`, `vec2_perp`, `vec2_angle`, `vec3_add`, `vec3_sub`, `vec3_scale`, `vec3_dot`, `vec3_cross`, `vec3_length`, `vec3_normalize`, `vec3_lerp`, `vec3_distance`, `vec3_reflect`, `vec3_refract` |
