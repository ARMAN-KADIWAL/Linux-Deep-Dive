# Lab 81 — AI-Driven High Availability Configuration

Source: Lab 81.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [traffic_simulator.py](traffic_simulator.py)
- [train_model.py](train_model.py)
- [adjust_network.py](adjust_network.py)
- [requirements.txt](requirements.txt)

## Run and verify

Create a virtual environment and install requirements.txt. From this folder run `python traffic_simulator.py`, `python train_model.py`, and `python adjust_network.py --samples 2 --interval 0`. The simulator creates 1000 synthetic samples and a plot; the source's signed signal is not actual bandwidth. The model uses the known sinusoidal phase as features and an ordered 80/20 holdout instead of random splitting. This is specific to the synthetic generator, not a validated network forecast. Only load the locally generated trusted pickle. The adjustment script prints finite simulated recommendations; low traffic does not justify disabling redundancy. No bond or route changes are made. Four local tests passed, including actual model training, serialization, inference and input rejection.

## Validation

4/4 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
