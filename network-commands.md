# Linux Network Commands — Quick Notes

Roz ke AIOps/DevOps kaam me network check karne ke basic commands.

## 1. IP address dekhna

```bash
ip a
```

- System ke saare network interfaces aur unke IP address dikhata hai.
- `inet` wali line me apna local IP milta hai, jaise `192.168.1.5`.

## 2. Koi host reachable hai ya nahi

```bash
ping -c 4 google.com
```

- `-c 4` matlab sirf 4 packet bhejo, phir ruk jao.
- Reply aa raha hai to network aur DNS dono kaam kar rahe hain.
- `Request timeout` aaye to host down hai ya network issue hai.

## 3. Kaunse ports open/listening hain

```bash
ss -tuln
```

- `-t` TCP, `-u` UDP, `-l` sirf listening, `-n` number format me port.
- Docker ka nginx port 8080 par chale to yahan `:8080` dikhega.

## 4. Kisi website/API ka response check karna

```bash
curl -I https://example.com
```

- `-I` sirf headers mangta hai, poora page nahi.
- Pehli line me status code dikhta hai: `200` OK, `404` not found, `500` server error.

## 5. DNS lookup

```bash
nslookup google.com
```

- Domain name ko IP address me badal kar dikhata hai.
- Ye fail ho aur ping IP par kaam kare, to problem DNS ki hai, network ki nahi.

## Yaad rakho

- Pehle `ping` se connectivity, phir `ss` se port, phir `curl` se service check karo — ye order debugging fast karta hai.
- `curl` bina `-I` ke poora page content laata hai, API test karne me kaam aata hai.
