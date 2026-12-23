# NileTech Solutions

Practical Attack Simulation — Phishing via SEToolkit (SET)

Cybersecurity Project — Person 3 Deliverable

## 1. Purpose and Scope

This report documents the Person 3 practical-attack activity for the NileTech Solutions cybersecurity project: setting up an isolated test lab, executing a phishing / credential-harvesting simulation with the Social-Engineer Toolkit (SEToolkit / SET), and recording and analyzing the results.

The simulation targets Scenario 1 (SET Phishing / Credential Harvesting) from the Person 2 Risk Assessment report, which rates phishing and account compromise against AST-015 (Microsoft 365) and AST-025 (Employee User Accounts) as Critical (Likelihood 3 × Impact 3 = 9). All activity below was performed on fictional accounts inside an isolated lab network with no internet access; no real NileTech systems, employees, or credentials were involved.

## 2. Lab Environment Setup

| Component | Configuration |
| --- | --- |
| Attacker machine | Kali Linux 2025.4, VirtualBox VM |
| Network adapter | Host-only Adapter (VirtualBox Host-Only Ethernet Adapter), no internet access |
| Attacker IP | 192.168.56.101 |
| "Victim" machine | The host computer's own browser, connected to the same host-only network |
| Attack tool | SEToolkit (SET), pre-installed on Kali |

The host-only network keeps the attacker VM reachable only from the physical host machine and isolates the simulation from both the internet and any real company network. The host machine's own browser was used as the "victim" client instead of a second virtual machine. This keeps the lab lighter and preserves network isolation from the internet, but it is a limitation of the setup: a separate victim VM on the same host-only network would model an employee workstation more faithfully, and is the recommended setup if the exercise is repeated.

## 3. Attack Methodology

The simulation used SEToolkit's built-in Credential Harvester module. Menu path followed:

sudo setoolkit

Social-Engineering Attacks

Website Attack Vectors

Credential Harvester Attack Method

Web Templates (a built-in, offline login-page template; the live Site Cloner option was tried first but failed because the lab has no internet access — this is expected and documented in Section 5)

Template selected: Google. SET's built-in templates do not include a Microsoft 365 or company-portal page, so the Google template is used here as a representative trusted sign-in page. The technique demonstrated — a cloned login form harvesting submitted credentials — is identical to an attack against a NileTech employee portal or Microsoft 365 sign-in; only the page branding differs. Repeating the exercise with a custom fictional NileTech portal page (SET's Import Website option) would match the company scenario even more closely.

POST-back IP supplied: 192.168.56.101

Once launched, SET served the cloned login page on port 80 of the attacker's IP and logged every submitted form field to the terminal in real time. Scope note: this exercise demonstrates the credential-harvesting page itself. The victim client opened the lab link directly, so delivering the lure (a simulated phishing email or internal message containing the link) was outside the scope of this run and should be added, with a screenshot of the message, in the final recorded demonstration.

## 4. Execution Steps and Evidence

Step 1 — Network isolation. The Kali VM's network adapter was set to Host-only Adapter in VirtualBox, disconnecting it from the internet while keeping it reachable from the host.

![Evidence](../evidence/original/03/01-original.png)

Step 2 — Confirming the attacker IP. ip a inside Kali showed the host-only interface address 192.168.56.101/24, confirmed reachable from the host via ping.

![Evidence](../evidence/original/03/02-original.png)

Step 3 — Launching the Credential Harvester. SEToolkit's Web Templates option was used with the built-in Google template, POST-back IP 192.168.56.101. SET confirmed the harvester was running on port 80.

![Evidence](../evidence/original/03/03-original.png)

Step 4 — The cloned page, as seen by the "victim". From the host browser, http://192.168.56.101 loaded a cloned Google sign-in page rather than the real google.com — the address bar shows the attacker's own IP and a "Not secure" warning, both are the detection cues a real user should notice. In the company scenario the same cues would apply to a cloned NileTech portal or Microsoft 365 page: the domain would not be the company's real domain and the connection would not be a valid HTTPS session.

![Evidence](../evidence/original/03/04-original.png)

Step 5 — Capturing submitted credentials. Fictional credentials (test.victim@gmail.com / a fictional password) were submitted on the cloned page. SET captured and logged both fields in real time on the attacker terminal.

![Evidence](../evidence/original/03/05-original.png)

Step 6 — Closing the session and generating SET's own report. The harvester was stopped with Ctrl+C, which triggered SET to export its own XML activity report inside the Kali VM at /root/.set/reports/2026-12-11 05:26:49.203998.xml.

![Evidence](../evidence/original/03/06-original.png)

## 5. Results and Analysis

The simulation successfully demonstrated the credential-harvesting stage of the attack chain: serving a cloned trusted login page and capturing submitted credentials in plaintext in real time. Building the page required no custom tooling; the remaining step in a real attack, delivering the link to the victim through a phishing message, was outside this run's scope as noted in Section 3.

| Observation | Detail |
| --- | --- |
| Captured "username" field | test.victim@gmail.com (fictional) |
| Captured "password" field | fictional value, logged in plaintext |
| Time to capture | Immediate on form submission |
| Detection cues present | Non-company IP in address bar; browser "Not secure" warning; no valid TLS certificate |
| Live Site Cloner attempt | Failed ("Unable to clone this specific site. Check your internet connection") because the lab is intentionally offline — confirms the isolation was effective and did not allow any traffic out to the real internet |
| Template used | SET built-in Google template, standing in for a trusted company/Microsoft 365 sign-in page (see Section 3) |

This result directly supports the Person 2 Risk Assessment, which scored Phishing / Account Compromise against AST-015 (Microsoft 365) and AST-025 (Employee User Accounts) at Likelihood 3 × Impact 3 = 9 (Critical) for each asset. The practical demonstration shows that a convincing clone requires no advanced skill or custom tooling to build, and that the only real defense points are the ones a trained, alert employee could catch: the URL/domain shown in the address bar and the browser's security warning. Without security-awareness training, these cues are easy to miss, which supports treating this threat as Critical rather than a lower band.

## 6. Recommended Controls

Consistent with the Person 2 Risk Assessment's control recommendations for phishing and account compromise:

Security awareness training so employees recognize mismatched domains, missing HTTPS, and unsolicited login prompts.

Multi-factor authentication (MFA) on email and Microsoft 365 accounts, so a captured password alone is not enough to compromise an account.

Email filtering to catch phishing messages before they reach a user's inbox.

A simple reporting process so employees can flag suspicious links quickly.

Verification of unusual requests (password resets, urgent logins) through a second channel before acting on them.

## 7. Conclusion

The practical SEToolkit demonstration confirms, in a controlled and fully isolated lab, how easily a credential-harvesting phishing page can be built and used to capture login data from an unsuspecting user. The exercise validates the Critical risk rating assigned by Person 2 to phishing attacks against NileTech's Microsoft 365 (AST-015) and employee accounts (AST-025), and reinforces that technical controls (MFA, email filtering) must be paired with ongoing employee security-awareness training, since the page itself required no advanced skill to produce.

Practical demonstration video: [INSERT DRIVE LINK BEFORE SUBMISSION — the project requirements ask for the practical part to be recorded, uploaded to Drive, and linked in the documentation.]

## 8. Scope Confirmation and Limitations

This document covers only Person 3's practical attack simulation (lab setup, SEToolkit execution, evidence, and analysis). It does not cover company profiling, asset inventory, criticality classification, or the full risk register — those are documented in the Task 1 and Person 2 deliverables respectively. Known limitations of this run: the Google template stands in for a company/Microsoft 365 sign-in page, the lure message was not simulated, and the victim client was the host browser rather than a separate victim VM. None of these affect the core finding — submitted credentials were captured in plaintext — but addressing them would make the final recorded demonstration match the company scenario end to end.
