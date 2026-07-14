# Onion OS boot screen quote randomizer

Replace the stock Onion OS firmware version (shown at boot) with a random quote from a custom list. Each reboot gives you a random quote from your list.

## Installation

1. **Prepare your quote file**  
   - Create `quotes.txt` in the root of your SD card. Use UTF‑8 encoding (without BOM).  
   - Write one quote per line. Keep each line under ~60–65 characters to avoid clipping on the boot screen.  
  
2. **Place the script**  
   - Copy `update_quote.sh` to `.tmp_update/startup/`.  
   - Make it executable (if needed) via Terminal (st) on Miyoo Mini: `chmod +x /mnt/SDCARD/.tmp_update/startup/update_quote.sh`.

3. **Reboot** – the next time your device starts, the version number will be replaced by a random quote.

## How It Works

On every boot, Onion OS runs all scripts in `.tmp_update/startup`.
This script reads `quotes.txt`, counts valid lines, selects one randomly, and writes it to `version.txt`.
The boot screen reads `version.txt` and displays its content as the firmware version.

Backup your original `version.txt` if you ever want to revert. This file is used to check for updates. So if you want to update your OS, temporarily specify the current version in it.
