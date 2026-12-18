# Nick's dockerized homelab / NAS / media server


## About
I run a lot of services on my homelab servers, managing them and keeping them up to date has become significantly easier since I've decided to dockerize everything.

Having this docker-compose file also makes this setup portable. In fact I have recently moved everything to a synology box and it's been working great.

I figured I'd publish this as a good starting point for anyone who wants to run a similar setup.

![Docker containers preview](preview.png?raw=true "Docker containers preview")

## List of services:
- sonarr, radarr, lidarr: to keep track of series, movies, music and queue downloads.
- sabnzbd, deluge: to facilitate the downloads.
- plex server: to pull metadata and server all the media.
- unifi-controller: to manage my unifi access points.

I also run [pihole](https://pi-hole.net/) (DNS level adblocking) and [unbound](https://www.nlnetlabs.nl/projects/unbound/about/) (validating, recursive, caching DNS resolver) but have moved those to a raspberry pi, config [here](https://github.com/petalas/rpi).

## Pirate Face rescue workers

`pirateface` and `pirateface-2` run `pf work` as `nas-1` and `nas-2` through qBittorrent's WireGuard tunnel. Each checks for `wg0` as the only IPv4 default route at startup and relies on qBittorrent's VPN firewall while running. Keep the names distinct so each worker has its own lease and checkpoints in `./config/pirateface`.

Set `PIRATEFACE_KEY` in `.env` to the [Community torrent key](https://pirateface.co/settings). Both workers submit listings under that account. On first setup, create the checkpoint directory as UID 1000. With qBittorrent already healthy:

```sh
mkdir -p -m 700 ./config/pirateface
docker compose up -d --build --no-deps pirateface pirateface-2
docker compose logs -f pirateface pirateface-2
```

Each worker accepts jobs up to 1000 GiB and defaults to 120 MB/s. To throttle both, set `PIRATEFACE_MAX_DOWNLOAD_RATE=30` in `.env` for 30 MB/s each, then run `docker compose up -d --no-deps pirateface pirateface-2`. Changing the rate recreates the workers. They may need to download unfinished files again.

## To update all images and restart containers as needed:
```
sudo docker-compose pull
sudo docker-compose up -d
```

## If you find any of my projects useful, please consider making a small donation:
|    | Address |
-----|-----
BTC  | 3B1gtQhVQj1x5c1jzVHHzq2eGKyEqf7rQb
ETH  | 0x18Df0b2C16d3E3927Ef74e02268fE36949bb6b2c
ADA  | addr1vyqvaqs56d90ha55duh04eh59y7fcps8duplgm987nyhv9qp3n05f
USDT | 0x96A37296B30Bf19A917c34810b3f040192Be2e67
