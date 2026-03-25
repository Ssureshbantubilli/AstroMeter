from datetime import datetime, timedelta

# DISCLAIMER: This is a simple arithmetic approximation for Moon sign
# calculation, suitable for dates within ~50 years of 2000.

# Reference epoch: 2000-01-01 12:00 UT (J2000.0)
REFERENCE_DATE = datetime(2000, 1, 1, 12, 0, 0)
MOON_LONGITUDE_J2000 = 218.3161
LUNAR_DAILY_MOTION = 13.176396
AYANAMSA_AT_J2000 = 23.8634
AYANAMSA_RATE_PER_YEAR = 0.0139

RAASI_NAMES = [
    "Mesha", "Vrishabha", "Mithuna", "Karka",
    "Simha", "Kanya", "Tula", "Vrischika",
    "Dhanu", "Makara", "Kumbha", "Meena"
]

NAKSHATRA_NAMES = [
    "Ashwini", "Bharani", "Krittika", "Rohini", "Mrigashira", "Ardra",
    "Punarvasu", "Pushya", "Ashlesha", "Magha", "Purva Phalguni", "Uttara Phalguni",
    "Hasta", "Chitra", "Swati", "Vishakha", "Anuradha", "Jyeshtha",
    "Mula", "Purva Ashadha", "Uttara Ashadha", "Sravana", "Dhanishtha",
    "Shatabhisha", "Purva Bhadrapada", "Uttara Bhadrapada"
]

def get_valid_date():
    while True:
        try:
            dob_str = input("  📅 Date of Birth (YYYY-MM-DD): ").strip()
            datetime.strptime(dob_str, "%Y-%m-%d")
            return dob_str
        except ValueError:
            print("  ❌ Invalid date format! Use YYYY-MM-DD\n")

def get_valid_time():
    while True:
        try:
            tob_str = input("  🕐 Time of Birth (HH:MM, 24-hour): ").strip()
            parts = tob_str.split(":")
            if len(parts) != 2:
                raise ValueError("Need HH:MM format")
            h = int(parts[0])
            m = int(parts[1])
            if not (0 <= h <= 23 and 0 <= m <= 59):
                raise ValueError("Hours 0-23, Minutes 0-59")
            return tob_str
        except (ValueError, IndexError):
            print("  ❌ Invalid time format! Use HH:MM (24-hour)\n")

def get_valid_coordinate(coord_type):
    while True:
        try:
            val = float(input(f"  🧭 {coord_type}: ").strip())
            if coord_type == "Latitude" and not (-90 <= val <= 90):
                raise ValueError("Latitude must be -90 to 90")
            if coord_type == "Longitude" and not (-180 <= val <= 180):
                raise ValueError("Longitude must be -180 to 180")
            return val
        except ValueError as e:
            print(f"  ❌ Invalid! {e}\n")

def get_valid_timezone():
    while True:
        try:
            tz_input = input("  ⏰ Timezone offset (default 5.5 for India): ").strip()
            if not tz_input:
                return 5.5
            tz = float(tz_input)
            if not (-12 <= tz <= 14):
                raise ValueError("Timezone offset must be -12 to +14")
            return tz
        except ValueError as e:
            print(f"  ❌ Invalid! {e}\n")

print("\n" + "="*70)
print("  ✨ VEDIC ASTROLOGY CALCULATOR (Moon Sign & Nakshatra) ✨".center(70))
print("="*70)
print()

try:
    dob_str = get_valid_date()
    tob_str = get_valid_time()
    latitude = get_valid_coordinate("Latitude")
    longitude = get_valid_coordinate("Longitude")
    timezone = get_valid_timezone()

    # Parse date and time
    dob = datetime.strptime(dob_str, "%Y-%m-%d")
    tob_parts = tob_str.split(":")
    tob = dob.replace(hour=int(tob_parts[0]), minute=int(tob_parts[1]), second=0)

    # Convert to UTC
    tob_utc = tob - timedelta(hours=timezone)

    # Calculate total days since reference date
    time_diff = tob_utc - REFERENCE_DATE
    total_days = time_diff.total_seconds() / 86400.0

    # Calculate Ayanamsa for this date
    years_since_j2000 = total_days / 365.25
    ayanamsa = AYANAMSA_AT_J2000 + (AYANAMSA_RATE_PER_YEAR * years_since_j2000)

    # Moon longitude in tropical zodiac
    moon_longitude_tropical = MOON_LONGITUDE_J2000 + (LUNAR_DAILY_MOTION * total_days)
    moon_longitude_tropical = moon_longitude_tropical % 360.0

    # Convert to Sidereal (Vedic)
    moon_longitude_sidereal = moon_longitude_tropical - ayanamsa
    moon_longitude = moon_longitude_sidereal % 360.0

    # Calculate Raasi, Nakshatra, Padam
    raasi_index = int(moon_longitude / 30)
    if raasi_index > 11:
        raasi_index = 11

    nakshatra_index = int(moon_longitude / 13.3333333)
    if nakshatra_index > 25:
        nakshatra_index = 25

    moon_in_nakshatra = moon_longitude % 13.3333333
    padam = int(moon_in_nakshatra / 3.3333333) + 1
    if padam > 4:
        padam = 4

    # Output
    print("\n" + "="*70)
    print("  📊 YOUR VEDIC MOON CHART 📊".center(70))
    print("="*70)
    print()

    raasi_symbols = {
        "Mesha": "♈", "Vrishabha": "♉", "Mithuna": "♊", "Karka": "♋",
        "Simha": "♌", "Kanya": "♍", "Tula": "♎", "Vrischika": "♏",
        "Dhanu": "♐", "Makara": "♑", "Kumbha": "♒", "Meena": "♓"
    }

    raasi_name = RAASI_NAMES[raasi_index]
    nakshatra_name = NAKSHATRA_NAMES[nakshatra_index]
    raasi_symbol = raasi_symbols.get(raasi_name, "●")

    print(f"  🌙 Moon Longitude: {moon_longitude:.2f}°")
    print()
    print(f"  ★ RAASI (Moon Sign):".ljust(40) + f"{raasi_symbol}  {raasi_name}".rjust(25))
    print()
    print(f"  ⭐ NAKSHATRA (Lunar Mansion):".ljust(40) + f"{nakshatra_name}".rjust(25))
    print()
    print(f"  🔹 PADAM (Quarter):".ljust(40) + f"{padam} / 4".rjust(25))
    print()
    print("="*70)
    print()

except KeyboardInterrupt:
    print("\n\n  ⚠️  Cancelled by user.\n")
except Exception as e:
    print(f"\n  ❌ Error: {e}\n")
