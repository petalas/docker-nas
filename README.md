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

## Pirate Face rescue worker

`pirateface` runs `pf work` continuously through qBittorrent's WireGuard tunnel. It checks for `wg0` as the only IPv4 default route at startup and relies on qBittorrent's VPN firewall while running. Each job can stream up to 100 GiB at 20 MB/s. The worker saves checkpoints in `./config/pirateface` and submits torrent listings under your account.

Set `PIRATEFACE_KEY` in `.env` to the [Community torrent key](https://pirateface.co/settings). On first setup, create the checkpoint directory as UID 1000. With qBittorrent already healthy, you can manage the worker independently:

```sh
mkdir -p -m 700 ./config/pirateface
docker compose up -d --build --no-deps pirateface
docker compose logs -f pirateface
docker compose stop pirateface
```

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
