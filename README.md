# Day 2 — Supply Chain Security with Cosign

This day adds **container image signing and verification** using Cosign.

## Why
Scanning vulnerabilities is not enough.
You must also **trust the image origin**.

## Flow
1. Build + scan image (Day 1)
2. Generate Cosign keys
3. Sign image
4. Verify signature before deploy

## Usage
```bash
make -f Makefile.day2 keys
make -f Makefile.day2 sign IMAGE=demo-service:day1
make -f Makefile.day2 verify IMAGE=demo-service:day1
```

If verification fails, delivery must stop.
