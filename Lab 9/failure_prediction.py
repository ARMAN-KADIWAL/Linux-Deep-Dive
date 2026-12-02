import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score

if __name__ == '__main__':
    data = pd.read_csv('historical_logs.csv')
    features = ['error_count', 'warning_count', 'info_count']
    x_train, x_test, y_train, y_test = train_test_split(data[features], data.failure_occurred,
        test_size=.25, stratify=data.failure_occurred, random_state=42)
    model = RandomForestClassifier(random_state=42).fit(x_train, y_train)
    print(f'Synthetic holdout accuracy: {accuracy_score(y_test, model.predict(x_test)):.2f}')
    example = pd.DataFrame([[10, 15, 70]], columns=features)
    print('Failure prediction:', bool(model.predict(example)[0]))
