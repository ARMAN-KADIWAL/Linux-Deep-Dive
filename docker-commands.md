# Docker Commands - Quick Notes

Docker container chalane, dekhne aur band karne ke roz wale commands.
Ye notes Docker Labs 1-9 ke practice se bane hain.

## Image aur container dekhna

```bash
docker images        # download/build ki hui images ki list
docker ps            # sirf running containers
docker ps -a         # band (exited) containers bhi dikhte hain
```

## Container chalana

```bash
docker run hello-world              # test image chala ke band ho jata hai
docker run -d --name web nginx      # -d = background me, --name = apna naam
docker run -d -p 8080:80 nginx      # -p host:container port mapping
```

- `8080:80` ka matlab: laptop ke port 8080 par browser kholo,
  andar container ke port 80 (nginx) tak request jayegi.

## Container ke andar jana aur logs dekhna

```bash
docker logs web              # container ke logs (error yahin dikhta hai)
docker logs -f web           # -f = live logs, Ctrl+C se bahar
docker exec -it web sh       # chalte container ke andar shell kholo
docker inspect web           # IP, port, mounts sab detail JSON me
docker stats                 # CPU / RAM live usage
```

- `exec` naya process chalata hai, isliye Ctrl+C se container band nahi hota.
- `attach` main process se judta hai, wahan Ctrl+C risky ho sakta hai.

## Band karna aur saaf karna

```bash
docker stop web      # container ko safely band karo
docker start web     # band container dobara chalao
docker rm web        # band container delete karo
docker rmi nginx     # image delete karo (pehle uske containers hatao)
```

## Yaad rakhne wali baat

- Container band hone par uske andar ki files gayab ho sakti hain,
  important data ke liye volume use karo.
- Pehle `docker ps -a` aur `docker logs` se problem dekho,
  phir hi delete/restart karo.
