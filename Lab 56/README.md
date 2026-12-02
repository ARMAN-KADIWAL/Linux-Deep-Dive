# Lab 56 — AI-Enhanced Linux Service Configuration and Automation

Source: Lab 56.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [auto_configure.py](auto_configure.py)
- [requirements.txt](requirements.txt)
- [service_usage.csv](service_usage.csv)
- [train_model.py](train_model.py)

## Run and verify

In a venv install requirements.txt. Run `python train_model.py`, then `python auto_configure.py` or pass explicit CPU/memory percentages. The source's three sample rows have been extended to 20 clearly synthetic rows so a reproducible stratified split can run. This is a demonstration, not a model that establishes whether Apache should run; observed CPU and memory alone are insufficient for that decision. Only load the locally generated trusted joblib artifact. The prediction produces a review-only recommendation rather than automatically starting/stopping Apache. The source hourly cron exercise can schedule recommendation logging in a dedicated VM after review. Four real local checks passed: training and persistence, high and low metric predictions, invalid input. No live service action or cron test. For tool comparison distinguish orchestration (Ansible) from ML frameworks (scikit-learn, PyTorch, TensorFlow).

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
