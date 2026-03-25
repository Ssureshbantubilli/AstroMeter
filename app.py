from flask import Flask, render_template, request, jsonify
from datetime import datetime, timedelta

app = Flask(__name__)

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

RAASI_SYMBOLS = {
    "Mesha": "♈", "Vrishabha": "♉", "Mithuna": "♊", "Karka": "♋",
    "Simha": "♌", "Kanya": "♍", "Tula": "♎", "Vrischika": "♏",
    "Dhanu": "♐", "Makara": "♑", "Kumbha": "♒", "Meena": "♓"
}

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/calculate', methods=['POST'])
def calculate():
    try:
        data = request.json
        dob_str = data.get('dob')
        tob_str = data.get('time')
        latitude = float(data.get('latitude'))
        longitude = float(data.get('longitude'))
        timezone = float(data.get('timezone', 5.5))

        # Parse date and time
        dob = datetime.strptime(dob_str, "%Y-%m-%d")
        tob_parts = tob_str.split(":")
        tob = dob.replace(hour=int(tob_parts[0]), minute=int(tob_parts[1]), second=0)

        # Convert to UTC
        tob_utc = tob - timedelta(hours=timezone)

        # Calculate days since reference
        time_diff = tob_utc - REFERENCE_DATE
        total_days = time_diff.total_seconds() / 86400.0

        # Calculate Ayanamsa
        years_since_j2000 = total_days / 365.25
        ayanamsa = AYANAMSA_AT_J2000 + (AYANAMSA_RATE_PER_YEAR * years_since_j2000)

        # Moon longitude
        moon_tropical = MOON_LONGITUDE_J2000 + (LUNAR_DAILY_MOTION * total_days)
        moon_tropical = moon_tropical % 360.0
        moon_sidereal = moon_tropical - ayanamsa
        moon_longitude = moon_sidereal % 360.0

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

        raasi_name = RAASI_NAMES[raasi_index]
        nakshatra_name = NAKSHATRA_NAMES[nakshatra_index]
        raasi_symbol = RAASI_SYMBOLS.get(raasi_name, "●")

        return jsonify({
            'success': True,
            'moonLongitude': round(moon_longitude, 2),
            'raasi': raasi_name,
            'rasiSymbol': raasi_symbol,
            'nakshatra': nakshatra_name,
            'padam': padam
        })
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 400

if __name__ == '__main__':
    app.run(debug=True, port=5000)
