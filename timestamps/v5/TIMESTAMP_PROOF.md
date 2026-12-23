# Cryptographic Timestamp Proof — paper_matsaev-1971-conjecture (v5)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_matsaev-1971-conjecture (v5)`
- **Proof Package Generated:** `2026-12-23 05:59:24 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `620603582d0afb4183e5c9dbae7493dab7d5238e5f8ac1eee93599ada0b8beb2`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-23 05:59:22 UTC** (signed by DigiCert, serial `0x91A7660247AC159A1A064E42ED01AC37`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-23 05:59 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf` | 416,165 | `b5fcd184269a681701a240c3657c98fbd2fd40ed339ca9d1b4e92e1d039a0123` |
| `Goel_Matsaev_1971_conjecture_fully_settled_v5.tex` | 58,799 | `26a07526fd36ab15bb1c620552fd9503542786f40a7c5d872654c3f5f9f0bb17` |
| `Goel_Matsaev_1971_conjecture_fully_settled_v5_source.zip` | 29,086 | `da655a57ab489572ce5ba49c47af8c5e8c8341a3fd953c210326a6f533667274` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `620603582d0afb4183e5c9dbae7493dab7d5238e5f8ac1eee93599ada0b8beb2`) at **`2026-12-23 05:59:22 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf.tsr` certifies `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf` (SHA-256 `b5fcd184269a681701a240c3657c98fbd2fd40ed339ca9d1b4e92e1d039a0123`) at **`2026-12-23 05:59:22 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `620603582d0afb4183e5c9dbae7493dab7d5238e5f8ac1eee93599ada0b8beb2`) — **Pending Bitcoin confirmation — submitted 2026-12-23 05:59 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf.ots` certifies `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf` (SHA-256 `b5fcd184269a681701a240c3657c98fbd2fd40ed339ca9d1b4e92e1d039a0123`) — **Pending Bitcoin confirmation — submitted 2026-12-23 05:59 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25554002
- **GitHub:** https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v5
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25554002`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Wayback Machine** (`https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v5`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Software Heritage** (`https://github.com/david44hello/paper_matsaev-1971-conjecture`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_matsaev-1971-conjecture (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf` and `Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
