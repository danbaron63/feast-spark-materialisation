from feast import FeatureStore
from datetime import datetime


def main():
    fs = FeatureStore(repo_path=".")

    fs.materialize_incremental(end_date=datetime.now())


if __name__ == "__main__":
    main()
