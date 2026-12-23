NileTech Solutions

Practical Attack Simulation — Weak Password Risks (Hydra Dictionary Attack)

Cybersecurity Project — Person 4 Deliverable

# 1. Purpose and Scope

This report documents the Person 4 practical-attack activity for the NileTech Solutions cybersecurity project: setting up an isolated test lab, simulating the risk of weak/common passwords against a test account using the Hydra dictionary-attack tool over SSH, applying a protective control, and comparing the results before and after protection. The asset at risk is AST-025 (Employee User Accounts), which the Person 2 Risk Assessment rated Critical (Likelihood 3 × Impact 3 = 9) for phishing and weak-password credential compromise; the same weakness would also endanger AST-026 (Privileged/Admin Accounts) if an administrator chose such a password.

This activity complements the Person 2 Risk Assessment and the Person 3 phishing simulation by demonstrating a second major attack vector enabled by weak credentials: direct password guessing against a login service. All activity below was performed on a fictional, locally-created test account inside an isolated lab with no internet access; no real NileTech systems, employees, or credentials were involved.

# 2. Lab Environment Setup

| Attacker / Target machine | Kali Linux 2025.4, VirtualBox VM (same lab image used for the Person 3 simulation) |
| --- | --- |
| Network adapter | Host-only Adapter (VirtualBox Host-Only Ethernet Adapter), no internet access |
| Machine IP | 192.168.56.101 |
| Target service | OpenSSH server (sshd), enabled locally for this exercise |
| Test account | testuser — created locally with the deliberately weak password "123456" |
| Attack tool | Hydra v9.6 (THC-Hydra), pre-installed on Kali |
| Protection tool | iptables (built-in Linux firewall) — connection rate-limiting on port 22 |

The host-only network keeps the lab isolated from both the internet and any real company network, consistent with the Person 3 lab setup. Limitation: attacker and target were the same Kali VM, with Hydra connecting to SSH on 127.0.0.1 (localhost), so no network-exposed service was actually attacked and the host-only IP played no part in the attack itself. A separate attacker VM targeting a victim VM over the host-only network would model the company scenario more faithfully and is the recommended setup if the exercise is repeated. Because the lab is intentionally offline, fail2ban could not be installed; iptables connection rate-limiting was used instead since it ships pre-installed with Kali. Note that rate-limiting counts new connections, whereas fail2ban reacts to failed login attempts in service logs, so the two controls are related but not identical.

# 3. Attack Methodology

The exercise simulated an attacker guessing a weak account password against an SSH login service, then measured the effect of a basic rate-limiting defence on the same attack. This is a dictionary attack — trying passwords from a prepared wordlist — rather than an exhaustive brute-force search of every possible combination.

Enable the SSH service on the target machine and confirm it is listening.

Create a test account (testuser) with a common, weak password (123456).

Build a small wordlist of 9 common/weak passwords, with the correct one (123456) as the first entry.

Run Hydra against the SSH service using the wordlist and record the time to success.

Apply an iptables rule that drops a source IP after 4 new SSH connection attempts within 60 seconds.

Re-run the identical Hydra attack and record the new result for comparison.

# 4. Execution Steps and Evidence

## Step 1 — Enabling SSH and confirming the service

The SSH service was enabled and started (sudo systemctl enable --now ssh). The status command confirmed the service was active (running) and listening on port 22.

![Evidence](../assets/04/51bc377585b7eaa92b97ef5a4d6662875041d609.png)

Figure 1 — SSH service confirmed active (running) on the Kali VM

![Evidence](../assets/04/ae1672c581b88c128d3c479bd49349d154dbba3f.png)

Figure 2 — Confirming the machine's IP address (192.168.56.101) on the isolated host-only network

## Step 2 — Creating the weak-password test account

A local test account, testuser, was created with sudo useradd -m testuser, and a deliberately weak password (123456) was assigned with sudo passwd testuser.

![Evidence](../assets/04/8937c2acbb2a2146615b0040de0a34e5d6fa9281.png)

Figure 3 — Weak password (123456) set for the test account

![Evidence](../assets/04/edf1f322f8120d787a134945c33e7225d1b9808b.png)

Figure 4 — Manual SSH login confirming the account and password work as expected

## Step 3 — Preparing the weak-password wordlist

A small wordlist (weak_passwords.txt) of 9 common/weak passwords was created, with the correct password (123456) as the first entry, to simulate a dictionary attack. Because the correct entry is first and Hydra runs its guesses in parallel tasks, success in this run was effectively guaranteed; a larger wordlist with the password deeper in the list, plus a strong-passphrase account for comparison, would measure the protection more realistically.

![Evidence](../assets/04/6734424e88cd52a4f45318ca08e560970f807baa.png)

Figure 5 — Weak-password wordlist used by Hydra

## Step 4 — Dictionary attack before protection

Hydra was run against the SSH service with the command: hydra -l testuser -P weak_passwords.txt ssh://127.0.0.1. The correct password was recovered successfully and immediately.

![Evidence](../assets/04/40f088f891274ddded1d9e3942405dd7e78064cb.png)

Figure 6 — Hydra successfully recovers the password "123456" in approximately 5 seconds (no protection in place)

## Step 5 — Applying protection (iptables rate-limiting)

Two iptables rules were added to the INPUT chain on port 22: the first rule logs each new connection attempt per source IP; the second rule drops any source IP that makes 4 or more new connection attempts within a 60-second window.

![Evidence](../assets/04/34419c1fb2c702b3acac15ef522c035b1c78ddfc.png)

Figure 7 — iptables rules confirmed in the INPUT chain (SET / DROP after 4 attempts in 60s)

## Step 6 — Dictionary attack after protection

The identical Hydra command was run again against the same account. The attack still eventually recovered the password — expected here, since the correct entry was first in the 9-entry wordlist, Hydra guesses in parallel, and a small number of connections are always allowed before the rate-limit threshold is reached — but took roughly 6 times longer than the unprotected attempt: 33 seconds versus 5 seconds.

![Evidence](../assets/04/fb69ba0ab49bebe78fdeada8816ffcbaf4557a4c.png)

Figure 8 — Hydra re-run after protection: same result, but ~33 seconds instead of ~5 seconds

Checking the iptables packet counters confirms the firewall actively dropped traffic during the second attack: 63 packets matched the DROP rule, out of 66 new-connection packets recorded by the SET rule. These are packet counts, inflated by Hydra's connection retries, not counts of login attempts.

![Evidence](../assets/04/1e3e74af0efe95433c07df7361fb7742a884225d.png)

Figure 9 — iptables counters show 63 packets dropped by the rate-limiting rule during the second attack

# 5. Results and Analysis

| Target account | testuser (fictional, local test account) |
| --- | --- |
| Weak password used | 123456 |
| Time to crack — before protection | ~5 seconds (06:58:26 → 06:58:31) |
| Time to crack — after protection | ~33 seconds (07:20:55 → 07:21:28) |
| Speed reduction from protection | ~6x slower |
| Packets dropped by firewall (2nd attack) | 63 packets matched the DROP rule (66 new-connection packets recorded by the SET rule; packet counts include Hydra retries, not login attempts) |
| Protection effectiveness | Slowed the attack roughly 6x; did not prevent success because the correct password was the first of only 9 wordlist entries, Hydra guesses in parallel, and the first few connections are always allowed before the threshold |
| Wordlist | 9 common passwords, correct entry (123456) first |
| Asset at risk | AST-025 Employee User Accounts — Critical risk 3 × 3 = 9 (Person 2) |

This result demonstrates two complementary points. First, a weak, common password (123456) offers essentially no real protection on its own — it was guessed almost instantly by an automated tool with no advanced techniques. Second, a simple, free, built-in control (connection rate-limiting) meaningfully raises the cost and time required for an attacker, even though it is not a complete solution by itself and cannot save a password that is guessed within the first few attempts. In a real environment, rate-limiting of this kind is typically combined with strong password policies, account lockout, and multi-factor authentication (MFA) so that even a correctly-guessed password is not enough to gain access. At NileTech, the password policy and account-lockout parts of this defence are exactly what the upcoming Active Directory stage will implement for AST-025 employee accounts.

This finding is consistent with, and reinforces, the Person 2 Risk Assessment — which rated weak-password compromise of AST-025 (Employee User Accounts) Critical at 3 × 3 = 9 — and the Person 3 phishing simulation: weak or reused credentials remain one of the fastest and easiest paths to account compromise at NileTech, and layered technical controls combined with user awareness are needed to meaningfully reduce this risk.

# 6. Recommended Controls

Enforce a strong password policy (minimum length, complexity, and a check against common/breached password lists) so passwords like "123456" cannot be set in the first place.

Enable account lockout or connection rate-limiting (as demonstrated) on all externally-reachable authentication services, not only SSH. Tune thresholds carefully so legitimate users behind a shared NAT address are not locked out together.

Deploy multi-factor authentication (MFA) so a guessed or leaked password alone is not sufficient to log in.

Disable direct password authentication where possible in favour of key-based or certificate-based authentication for administrative services such as SSH.

Monitor and alert on repeated failed login attempts so an ongoing brute-force attempt can be detected and investigated quickly.

# 7. Conclusion

The practical Hydra demonstration confirms, in a controlled and fully isolated lab, how quickly a weak and commonly-used password can be guessed by an automated tool with minimal effort or skill. It further shows that a simple, free, built-in rate-limiting control meaningfully slows such an attack, even though it cannot fully compensate for a weak password on its own. The exercise reinforces the Critical risk rating assigned by Person 2 to credential-based threats against AST-025 at NileTech, and supports the recommendation that strong password policies, rate-limiting/lockout, and MFA be deployed together as layered defences, with the password policy and lockout delivered through Active Directory in the next project stage.

Practical demonstration video: [INSERT DRIVE LINK BEFORE SUBMISSION — the project requirements ask for the practical part to be recorded, uploaded to Drive, and linked in the documentation.]

# 8. Scope Confirmation and Limitations

This document covers only Person 4's practical attack simulation (lab setup, weak-password dictionary attack with Hydra, protection testing with iptables, before/after comparison, and analysis). It does not cover company profiling, asset inventory, criticality classification, the full risk register, or the phishing simulation — those are documented in the Task 1, Person 2, and Person 3 deliverables respectively. Known limitations of this run: attacker and target were the same VM over localhost rather than separate machines, the wordlist held only 9 entries with the correct password first, and no strong-password comparison account was tested. None of these change the core finding — the weak password fell in seconds and rate-limiting slowed the attack roughly sixfold — but addressing them would make the final recorded demonstration match the company scenario end to end. Cleanup after the exercise should disable the SSH service, delete the testuser account, and remove the iptables rules, since the test password is known and published in this report.
