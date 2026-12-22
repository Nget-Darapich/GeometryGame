from __future__ import annotations

import math


def sha256_output_space_bits() -> int:
    return 256


def digest_to_integer(hex_digest: str) -> int:
    return int(hex_digest, 16)


def hamming_weight_of_xor(a: bytes, b: bytes) -> int:
    if len(a) != len(b):
        raise ValueError("length mismatch")
    diff = int.from_bytes(a, "big") ^ int.from_bytes(b, "big")
    return diff.bit_count()


def birthday_collision_probability(num_items: int, digest_bits: int = 256) -> float:
    # P(at least one collision) ~ 1 - exp(-n(n-1)/(2*2^b))
    if num_items < 2:
        return 0.0
    space = 2**digest_bits
    exponent = -(num_items * (num_items - 1)) / (2.0 * space)
    return 1.0 - math.exp(exponent)


def information_theoretic_min_bits_for_identity(num_distinct_releases: int) -> float:
    if num_distinct_releases < 1:
        raise ValueError("need at least one release")
    return math.log2(num_distinct_releases)


def mod_pow(base: int, exponent: int, modulus: int) -> int:
    return pow(base, exponent, modulus)


def extended_gcd(a: int, b: int) -> tuple[int, int, int]:
    if b == 0:
        return a, 1, 0
    g, x1, y1 = extended_gcd(b, a % b)
    return g, y1, x1 - (a // b) * y1


def mod_inverse(a: int, m: int) -> int:
    g, x, _ = extended_gcd(a % m, m)
    if g != 1:
        raise ValueError(f"{a} has no inverse mod {m}")
    return x % m


def gf256_mul(a: int, b: int) -> int:
    a &= 0xFF
    b &= 0xFF
    product = 0
    for _ in range(8):
        if b & 1:
            product ^= a
        carry = a & 0x80
        a = (a << 1) & 0xFF
        if carry:
            a ^= 0x1B
        b >>= 1
    return product


def merkle_damgard_step(state: bytes, block: bytes, mix_fn) -> bytes:
    if len(state) != len(block):
        raise ValueError("toy state and block must match length")
    mixed = mix_fn(state, block)
    if len(mixed) != len(state):
        raise ValueError("mix must preserve state width")
    return mixed


def toy_mix_256(state: bytes, block: bytes) -> bytes:
    return bytes(s ^ b ^ ((s + b) % 256) for s, b in zip(state, block))


def toy_rsa_digest_binding(message_int: int, primes: tuple[int, int]) -> dict[str, int]:
    # Toy sizes only — real APK signing uses the Android keystore.
    p, q = primes
    n = p * q
    phi = (p - 1) * (q - 1)
    e = 65537 if phi > 65537 and math.gcd(65537, phi) == 1 else 3
    while math.gcd(e, phi) != 1:
        e += 2
    d = mod_inverse(e, phi)
    m = message_int % n
    sigma = mod_pow(m, d, n)
    check = mod_pow(sigma, e, n)
    return {"n": n, "e": e, "d": d, "m": m, "sigma": sigma, "verified": int(check == m)}


def summarize_hash_strength(hex_digest: str, file_size_bytes: int) -> dict[str, float | int | str]:
    digest_bits = len(hex_digest) * 4
    return {
        "digest_bits": digest_bits,
        "file_bytes": file_size_bytes,
        "digest_hex": hex_digest,
        "collision_if_we_tracked_1e6_builds": birthday_collision_probability(1_000_000, digest_bits),
        "releases_identifiable_min_bits_log2N_for_1000": information_theoretic_min_bits_for_identity(1000),
    }