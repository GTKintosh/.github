# Security

There is no stable release yet, so no version gets security updates.

Do not report a fault that others could use in a public issue. Use "Report a vulnerability" under
Security in the repository. Where that is missing, open an issue that only asks for a contact.

These parts run as root or decide who comes in, so faults in them come first:

- the helper programs for the login screen and System Settings, with their polkit rules;
- the PAM profile for fingers;
- the driver for the fingerprint reader.
