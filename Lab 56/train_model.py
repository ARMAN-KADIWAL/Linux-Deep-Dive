from pathlib import Path
import joblib
import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score

FEATURES = ['cpu_usage', 'memory_usage']

if __name__ == '__main__':
    data = pd.read_csv('service_usage.csv')
    x_train, x_test, y_train, y_test = train_test_split(
        data[FEATURES], data['service_active'], test_size=.25,
        stratify=data['service_active'], random_state=42)
    model = RandomForestClassifier(random_state=42).fit(x_train, y_train)
    print(f'Synthetic holdout accuracy: {accuracy_score(y_test, model.predict(x_test)):.2f}')
    joblib.dump(model, Path('service_predictor.joblib'))
    print('Model trained and saved')
