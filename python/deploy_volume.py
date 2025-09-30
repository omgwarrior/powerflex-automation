import argparse

def deploy_volume(size_gb, pool_id, name):
    print(f"Creating volume {name} of size {size_gb}GB in pool {pool_id}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--size-gb", type=int, required=True)
    parser.add_argument("--pool-id", type=str, required=True)
    parser.add_argument("--name", type=str, required=True)
    args = parser.parse_args()
    deploy_volume(args.size_gb, args.pool_id, args.name)
