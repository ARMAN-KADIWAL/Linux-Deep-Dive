import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt


def create_tool_comparison():
    columns = ['AI capability', 'Ease of use', 'Scalability', 'Community', 'Cost']
    scores = [[8, 9, 8, 8, 10], [6, 7, 9, 10, 10],
              [7, 6, 9, 9, 10], [10, 5, 7, 6, 10]]
    df = pd.DataFrame(scores, index=['Netdata', 'Ansible', 'Prometheus', 'Python'], columns=columns)
    ax = df.T.plot(marker='o', ylim=(0, 10), title='Illustrative tool scores')
    ax.figure.tight_layout()
    ax.figure.savefig('tools_comparison.png')
    plt.close(ax.figure)
    return df


if __name__ == '__main__':
    print(create_tool_comparison())
