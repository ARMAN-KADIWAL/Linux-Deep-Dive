import numpy as np
from tensorflow.keras.preprocessing.text import Tokenizer
from tensorflow.keras.preprocessing.sequence import pad_sequences
from tensorflow.keras.models import Sequential
from tensorflow.keras.layers import Input, Dense

if __name__ == '__main__':
    logs = ['ERROR: Disk full', 'INFO: Backup completed', 'ERROR: Permission denied']
    labels = np.array([1, 0, 1])
    tokenizer = Tokenizer(num_words=100, oov_token='<OOV>')
    tokenizer.fit_on_texts(logs)
    # Binary bag of words gives a fixed feature dimension for both train and inference.
    x = tokenizer.texts_to_matrix(logs, mode='binary')
    model = Sequential([Input(shape=(100,)), Dense(10, activation='relu'), Dense(1, activation='sigmoid')])
    model.compile(optimizer='adam', loss='binary_crossentropy')
    model.fit(x, labels, epochs=5, verbose=0)
    prediction = model.predict(tokenizer.texts_to_matrix(['ERROR: Connection failed'], mode='binary'), verbose=0)
    print('Demonstration prediction:', prediction)
