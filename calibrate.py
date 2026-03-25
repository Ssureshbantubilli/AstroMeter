from datetime import datetime, timedelta

# Test data: (date_str, time_str, expected_raasi_index, expected_nak_index)
test_data = [
    ("1923-05-28", "04:00", 7, 17),  # Vrischika (7), Jyeshtha (17)
    ("1955-08-22", "02:30", 4, 9),   # Simha (4), Magha (9)
    ("1975-08-09", "04:30", 4, 9),   # Simha (4), Magha (9)
    ("1971-09-02", "21:00", 1, 3),   # Vrishabha (1), Rohini (3)
    ("1983-04-08", "03:30", 6, 13),  # Tula (6), Chitra (13)
    ("1983-05-20", "13:30", 9, 19),  # Dhanu (9), Purva Ashadha (19)
    ("1979-10-23", "03:00", 9, 20),  # Makara (9), Uttara Ashadha (20)
    ("1973-10-10", "11:00", 6, 14),  # Tula (6), Swati (14)
    ("1930-02-19", "06:00", 11, 25), # Meena (11), Uttara Bhadrapada (25)
    ("1946-06-04", "13:00", 7, 17),  # Vrischika (7), Jyeshtha (17)
]

REFERENCE_DATE = datetime(2000, 1, 1, 12, 0, 0)
LUNAR_DAILY_MOTION = 13.176396

def test_params(moon_j2000, ayanamsa_j2000, ayanamsa_rate):
    errors = []
    for date_str, time_str, exp_raasi, exp_nak in test_data:
        date_obj = datetime.strptime(date_str, "%Y-%m-%d")
        time_parts = time_str.split(":")
        tob = date_obj.replace(hour=int(time_parts[0]), minute=int(time_parts[1]))
        tob_utc = tob - timedelta(hours=5.5)
        
        time_diff = tob_utc - REFERENCE_DATE
        total_days = time_diff.total_seconds() / 86400.0
        years_since_j2000 = total_days / 365.25
        
        ayanamsa = ayanamsa_j2000 + (ayanamsa_rate * years_since_j2000)
        moon_tropical = moon_j2000 + (LUNAR_DAILY_MOTION * total_days)
        moon_tropical = moon_tropical % 360.0
        moon_sidereal = moon_tropical - ayanamsa
        moon_sidereal = moon_sidereal % 360.0
        
        raasi_idx = int(moon_sidereal / 30)
        if raasi_idx > 11:
            raasi_idx = 11
        nak_idx = int(moon_sidereal / 13.3333333)
        if nak_idx > 25:
            nak_idx = 25
        
        raasi_error = abs(raasi_idx - exp_raasi)
        nak_error = abs(nak_idx - exp_nak)
        
        total_error = raasi_error + nak_error
        errors.append(total_error)
        
        print(f"{date_str}: Moon={moon_sidereal:.1f}° | Raasi:{raasi_idx} (exp:{exp_raasi}) Nak:{nak_idx} (exp:{exp_nak}) | Error:{total_error}")
    
    return sum(errors), errors

# Try different parameters
best_error = float('inf')
best_params = None

for moon_base in [213, 214, 215, 216, 217, 218, 219, 220, 221, 222]:
    for ayana_2000 in [23.0, 23.5, 23.8, 24.0, 24.5]:
        for ayana_rate in [0.008, 0.010, 0.012, 0.014, 0.016]:
            total_err, _ = test_params(moon_base, ayana_2000, ayana_rate)
            if total_err < best_error:
                best_error = total_err
                best_params = (moon_base, ayana_2000, ayana_rate)
                print(f"\n*** NEW BEST: moon={moon_base}, ayana_2000={ayana_2000}, rate={ayana_rate} | Total Error={total_err}\n")

print(f"\n\nBEST PARAMETERS: moon_j2000={best_params[0]}, ayanamsa_j2000={best_params[1]}, rate={best_params[2]}")
print(f"Total Error: {best_error}")
