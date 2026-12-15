# docker-debian-squid

Squid Docker image based on Debian.

https://www.squid-cache.org

Squid is Debian's `squid` package, the GnuTLS build, at `/usr/sbin/squid`.
Its version follows the Debian release in the tag: `debian-trixie` carries
Squid 6.13.

```
docker run -d -p 3128:3128 --ulimit nofile=65536 ghcr.io/zinrai/docker-debian-squid:debian-trixie
```

The configuration is Debian's, at `/etc/squid/squid.conf`.

## Running it

- Squid sizes its file descriptor table from the `nofile` limit at start. Under
  a container runtime's default limit it runs out of memory and is killed. Set
  `max_filedescriptors` in the configuration, or a lower `nofile` limit.
- Squid starts as root and switches to `proxy` (uid 13). To start it as uid 13
  instead, point `pid_filename` to a directory that uid 13 can write; the
  default, `/run/squid.pid`, is writable by root only.
- Logs go to `/var/log/squid`. For the container's output, set
  `access_log stdio:/dev/stdout` and `cache_log /dev/stderr`.

## License

This project is licensed under the [MIT License](./LICENSE).
