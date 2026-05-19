# recon-automation-fany

## Description

Recon Automation Tool is a Bash-based automation script for reconnaissance activities in cyber security.

This project automates:
- Subdomain enumeration using subfinder
- Duplicate removal using anew
- Live host checking using httpx
- Logging and error handling

The script processes multiple domains from an input file and generates structured outputs for recon activities.

---

## Tools Used

- Bash
- subfinder
- httpx
- anew
- tee
- git

---

## Project Structure

```bash
recon-automation-fany/
├── input/
│   └── domains.txt
├── output/
│   ├── all-subdomains.txt
│   └── live.txt
├── scripts/
│   └── recon-auto.sh
├── logs/
│   ├── progress.log
│   └── errors.log
├── screenshots/
└── README.md
```

---

## Installation

### Install Golang

```bash
sudo apt update
sudo apt install golang-go -y
```

### Install PDTM

```bash
go install -v github.com/projectdiscovery/pdtm/cmd/pdtm@latest
```

### Add Go Binary Path

```bash
echo 'export PATH=$PATH:~/go/bin' >> ~/.bashrc
source ~/.bashrc
```

### Install Recon Tools

```bash
pdtm -install subfinder
pdtm -install httpx
```

### Install anew

```bash
go install -v github.com/tomnomnom/anew@latest
```

---

## Usage

Move to scripts directory:

```bash
cd scripts
```

Run the script:

```bash
./recon-auto.sh
```

---

## Input Example

File: `input/domains.txt`

```txt
uinsa.ac.id
its.ac.id
pens.ac.id
gresikkab.go.id
jatimprov.go.id
```

---

## Output Example

File: `output/live.txt`

```txt
http://0068345806.it.student.pens.ac.id [200] [Index of /]
https://20.pens.ac.id [403] [403 Forbidden]
https://209.pens.ac.id [200] [Mail Server Sign In]
https://abah.jatimprov.go.id [200] [Abah Jatim | App Hibah Pemerintah Provinsi Jawa Timur]
```

---

## Features

- Automated recon pipeline
- Fast live host probing
- Duplicate filtering using anew
- Timestamped logging
- Error handling
- Organized output files

---

## Logging

### Progress Log

Stored in:

```bash
logs/progress.log
```

Contains:
- Enumeration progress
- Live host checking status
- Final statistics

### Error Log

Stored in:

```bash
logs/errors.log
```

Contains:
- Tool errors
- Runtime issues

---

## Screenshots

### Script Execution

![Run Result](screenshots/run_result.png)

### Folder Structure

![Tree Structure](screenshots/tree_structure.png)

### Live Hosts Output

![Live Hosts](screenshots/live_txt.png)

---

## Author

Ahmad Fany Rizqiyanto
