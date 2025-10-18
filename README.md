# Dynamic DNS on desec.io

A barebone servive to realize dyndns functionalities on normal DNS records of deSEC.

The idea is to update the records of a domain in a _dyndns_ fashion, but without relying on the dyndns functionalities of deSEC.
Instead, we want to update the regulare A and AAAA records of subdomains.

The service has been tested on Ubuntu 24.04, but should work in any modern systemd-based distribution.

# How to

First, obtain a token from desec.io, which should be scoped to the subdomain only (for security solation reasons).

Then copy `EXAMPLE.config.sh`  to `config.sh`, and fill in your details.

Finally, `bash  install.sh` will copy the folder to `/opt` and install the service.

Check the status with `sudo systemctl status dyndesec.service`


# License

The scripts in this repository are distributed under the GNU GPL v3 license.

(C) 2025 Massimo Girondi GNU GPL v3

See [LICENSE](LICENSE).
