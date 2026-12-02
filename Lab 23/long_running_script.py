import time

if __name__ == "__main__":
    for i in range(60):
        print(f"Tick {i + 1}", flush=True)
        time.sleep(1)
