# Linux Security Audit
Day 1 - Linux Terminal, File System & Permissions

Commands I learned:
pwd - pata karo main kahan hu
ls -la - saari files dekho, chhupi hui bhi
whoami - main kaun hu
uname -r - kernel version
uname -a - poora system ka biodata
name: Trivy Image Scan

on:
  push:
    branches: [ "main" ]
  pull_request:
    branches: [ "main" ]

jobs:
  trivy-scan:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout Code
        uses: actions/checkout@v4

      - name: Build Docker Image
        run: docker build -t my-app:latest .

      - name: Run Trivy Vulnerability Scanner
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: 'my-app:latest'
          format: 'table'
          exit-code: '1' # HIGH/CRITICAL milega to build FAIL hoga
          severity: 'HIGH,CRITICAL'
          ignore-unfixed: true
