from pathlib import Path

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "Logo.png"
BLACK = (0, 0, 0)


def square_logo() -> Image.Image:
    image = Image.open(SOURCE).convert("RGB")
    side = min(image.size)
    left = (image.width - side) // 2
    top = (image.height - side) // 2
    return image.crop((left, top, left + side, top + side))


def save_icon(image: Image.Image, path: Path, size: int) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    image.resize((size, size), Image.Resampling.LANCZOS).save(path)


def main() -> None:
    logo = square_logo()
    android_sizes = {
        "mipmap-mdpi": 48,
        "mipmap-hdpi": 72,
        "mipmap-xhdpi": 96,
        "mipmap-xxhdpi": 144,
        "mipmap-xxxhdpi": 192,
    }

    for folder, size in android_sizes.items():
        save_icon(logo, ROOT / "android/app/src/main/res" / folder / "ic_launcher.png", size)

    foreground_size = 432
    foreground = Image.new("RGB", (foreground_size, foreground_size), BLACK)
    mark = logo.resize((int(foreground_size * 0.72),) * 2, Image.Resampling.LANCZOS)
    foreground.paste(mark, ((foreground_size - mark.width) // 2,) * 2)
    save_icon(
        foreground,
        ROOT / "android/app/src/main/res/drawable/ic_launcher_foreground.png",
        foreground_size,
    )

    save_icon(logo, ROOT / "web/icons/Icon-192.png", 192)
    save_icon(logo, ROOT / "web/icons/Icon-512.png", 512)
    maskable = Image.new("RGB", (512, 512), BLACK)
    safe_mark = logo.resize((410, 410), Image.Resampling.LANCZOS)
    maskable.paste(safe_mark, (51, 51))
    save_icon(maskable, ROOT / "web/icons/Icon-maskable-192.png", 192)
    save_icon(maskable, ROOT / "web/icons/Icon-maskable-512.png", 512)
    save_icon(logo, ROOT / "web/favicon.png", 32)


if __name__ == "__main__":
    main()
