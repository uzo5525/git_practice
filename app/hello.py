def greet(name: str, excited: bool = False) -> str:
    """Return a friendly greeting.

    If excited=True, add an exclamation mark. Trim spaces in name.
    """
    name = (name or "").strip() or "World"
    base = f"Hello, {name}"
    return base + ("!" if excited else ".")

if __name__ == "__main__":
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument("name", nargs="?", default="World")
    p.add_argument("--excited", action="store_true")
    args = p.parse_args()
    print(greet(args.name, args.excited))
