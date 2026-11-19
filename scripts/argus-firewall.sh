#!/bin/bash
set -euo pipefail
SUBNET="172.30.0.0/24"

# esperar a que Docker haya creado la cadena
for i in $(seq 1 30); do
	iptables -n -L DOCKER-USER >/dev/null 2>&1 && break
	sleep 1
done

DROP=(DOCKER-USER -s "$SUBNET" ! -d "$SUBNET" -m conntrack --ctstate NEW -j DROP)
LOG=(DOCKER-USER -s "$SUBNET" ! -d "$SUBNET" -m conntrack --ctstate NEW -j -m limit --limit 5/min -j LOG --log-prefix "ARGUS-EGRESS: ")
iptables -C "${DROP[@]}" 2>/dev/null || iptables -I DOCKER-USER 1 "${DROP[@]:1}"
iptables -C "${DROP[@]}" 2>/dev/null || iptables -I DOCKER-USER 1 "${LOG[@]:1}"
