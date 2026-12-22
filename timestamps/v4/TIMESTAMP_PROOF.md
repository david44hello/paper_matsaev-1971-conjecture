# Cryptographic Timestamp Proof — paper_matsaev-1971-conjecture (v4)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_matsaev-1971-conjecture (v4)`
- **Proof Package Generated:** `2026-12-22 15:43:54 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `6ba1d9ef5161eeb001c6cc10e44e370d87b759196b2446c51471682342b0142e`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-22 15:43:53 UTC** (signed by DigiCert, serial `0x575D70530F4004DB3AE8E682AEB902ED`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-22 15:43 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_Matsaev_1971_conjecture_is_false_v4.pdf` | 422,488 | `119d59289e9c8266af56affb90050850396213fd19ca5ac580d0c046cfce4de2` |
| `Goel_Matsaev_1971_conjecture_is_false_v4.tex` | 60,212 | `2214465a65b0e655d8646ed057dfb3cc496a1049da108fa680bd9a4600390608` |
| `Goel_Matsaev_1971_conjecture_is_false_v4_source.zip` | 29,109 | `624a27402ced90606fd07aef19a12d7fbf58b5e2f75669a29b73836fb8e83537` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `6ba1d9ef5161eeb001c6cc10e44e370d87b759196b2446c51471682342b0142e`) at **`2026-12-22 15:43:53 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_Matsaev_1971_conjecture_is_false_v4.pdf.tsr` certifies `Goel_Matsaev_1971_conjecture_is_false_v4.pdf` (SHA-256 `119d59289e9c8266af56affb90050850396213fd19ca5ac580d0c046cfce4de2`) at **`2026-12-22 15:43:53 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `6ba1d9ef5161eeb001c6cc10e44e370d87b759196b2446c51471682342b0142e`) — **Pending Bitcoin confirmation — submitted 2026-12-22 15:43 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_Matsaev_1971_conjecture_is_false_v4.pdf.ots` certifies `Goel_Matsaev_1971_conjecture_is_false_v4.pdf` (SHA-256 `119d59289e9c8266af56affb90050850396213fd19ca5ac580d0c046cfce4de2`) — **Pending Bitcoin confirmation — submitted 2026-12-22 15:43 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25532738
- **GitHub:** https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v4
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25532738`): `rate_limited` (Best-effort ping returned HTTP 429 (non-fatal))
- **Wayback Machine** (`https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v4`): `rate_limited` (Best-effort ping returned HTTP 429 (non-fatal))
- **Software Heritage** (`https://github.com/david44hello/paper_matsaev-1971-conjecture`): `rate_limited` (Best-effort ping returned HTTP 429 (non-fatal))

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_Matsaev_1971_conjecture_is_false_v4.pdf` and `Goel_Matsaev_1971_conjecture_is_false_v4.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
