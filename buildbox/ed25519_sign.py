import base64
import os
import sys
from pathlib import Path

from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding, NoEncryption, PrivateFormat, PublicFormat


def text(data):
    return base64.b64encode(data).decode("ascii")


def private(path):
    return Ed25519PrivateKey.from_private_bytes(base64.b64decode(Path(path).read_text("ascii").strip(), validate=True))


def public(key):
    return text(key.public_key().public_bytes(Encoding.Raw, PublicFormat.Raw))


def main(command, *paths):
    if command == "generate":
        key = Ed25519PrivateKey.generate()
        with os.fdopen(os.open(paths[0], os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600), "w", encoding="ascii", newline="\n") as file:
            file.write(text(key.private_bytes(Encoding.Raw, PrivateFormat.Raw, NoEncryption())) + "\n")
        print(public(key))
    elif command == "public":
        print(public(private(paths[0])))
    elif command == "sign":
        print(text(private(paths[1]).sign(Path(paths[0]).read_bytes())))
    elif command == "sign-feed":
        file = Path(paths[0])
        content = file.read_bytes()
        if b"sparkle-signatures:" in content:
            sys.exit(f"{file} is signed already")
        content += b"" if content.endswith(b"\n") else b"\n"
        signature = text(private(paths[1]).sign(content))
        file.write_bytes(content + f"<!-- sparkle-signatures:\nedSignature: {signature}\nlength: {len(content)}\n-->\n".encode("ascii"))
    else:
        sys.exit("generate <key> | public <key> | sign <archive> <key> | sign-feed <feed> <key>")


if __name__ == "__main__":
    main(*sys.argv[1:])
