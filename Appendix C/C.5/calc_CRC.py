# CRC calculation algorithm in Python
def crc_remainder(m, g):
    # Append r zero bits to the message
    r = len(g) - 1
    M = m + [0] * r

    # Perform binary division
    for i in range(len(m)):
        if M[i] == 1:  # Only divide if the leading bit is 1
            for j in range(len(g)):
                M[i + j] ^= g[j]  # XOR with the generator polynomial

    # CRC remainder is the last r bits
    crc = M[-r:]
    return crc

# Example usage:
m = [1, 0, 1, 1]            # Message vector
g = [1, 1, 0, 1]            # Generator polynomial vector (e.g., g(x) = x^3 + x^2 + 1)
crc_bits = crc_remainder(m, g)
print("CRC bits:", crc_bits)