# Servo and bearing databases -> one markdown table per brand (used by 'make syncdoc')
# One row per model, sorted by thickness. Language: -v lang=en|fr|de
# -v part=summary prints the brand summary only, part=tables the brand tables only.

function fields(line, out) {
	sub(/^[^[]*\[/, "", line)
	sub(/\].*/, "", line)
	gsub(/ /, "", line)
	return split(line, out, ",")
}

BEGIN {
	if (lang == "fr") {
		split("aucune,2 horizontales,2 verticales,3 verticales", ears, ",")
		title = "Supports de servo %s"; anchor = "supports-de-servo-%s"
		summary = "| Marque | Modèles | Épaisseur |"
		header = "| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |"
	}
	else if (lang == "de") {
		split("keine,2 horizontal,2 vertikal,3 vertikal", ears, ",")
		title = "%s Servorahmen"; anchor = "%s-servorahmen"
		summary = "| Marke | Modelle | Dicke |"
		header = "| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |"
	}
	else {
		split("none,2 horizontal,2 vertical,3 vertical", ears, ",")
		title = "%s servo frames"; anchor = "%s-servo-frames"
		summary = "| Brand | Models | Thickness |"
		header = "| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |"
	}
	url = "https://github.com/guillaumef/wing-servo-frame/releases/latest/download/"
}

# Servos: a name comment, then the dimensions
/Servo #[0-9]+,[0-9]+/ {
	name = $0
	sub(/.*Servo #[0-9]+,[0-9]+ *- */, "", name)
	sub(/ *\*\/.*/, "", name)
	next
}
name != "" && /\[/ {
	fields($0, v)
	brand = name; sub(/ .*/, "", brand)
	zip = name; sub(/ *[\/|(*].*/, "", zip); gsub(/ /, "-", zip); gsub(/\+/, "", zip)
	if (!(brand in count)) brands[++nbrand] = brand
	nmodel = split(substr(name, length(brand) + 2), model, / *\/ */)
	for (i = 1; i <= nmodel; i++) {
		k = ++count[brand]
		thick[brand, k] = v[4] + 0
		screw[brand, k] = v[14] + 0
		head[brand, k] = sprintf("| **%s** | %s | %s | %s | %s | %s | M%s |", model[i],
			v[4]+0, v[3]+0, v[2]+0, v[7]+0, ears[v[1]+1], v[14]+0)
		link[brand, k] = sprintf("[zip](%s%s.zip) |", url, zip)
	}
	name = ""
	next
}

# Bearings: the first one matching the arm screw is used for the STLs
/^bearings_kb/ { inbearing = 1 }
inbearing && /#[0-9]+ +- / { bname = $0; sub(/.*#[0-9]+ +- */, "", bname); sub(/ .*/, "", bname); next }
inbearing && bname != "" && /\[/ {
	fields($0, v)
	if (!((v[1]+0) in bearing)) bearing[v[1]+0] = bname
	bname = ""
}

END {
	if (part == "summary") {
		print summary
		print "|---|---:|---:|"
		for (b = 1; b <= nbrand; b++) {
			brand = brands[b]; min = max = thick[brand, 1]
			for (i = 2; i <= count[brand]; i++) {
				if (thick[brand, i] < min) min = thick[brand, i]
				if (thick[brand, i] > max) max = thick[brand, i]
			}
			printf "| **[%s](#" anchor ")** | %d | %s mm |\n", brand, tolower(brand), count[brand], (min == max) ? min : min " - " max
		}
		exit
	}
	for (b = 1; b <= nbrand; b++) {
		brand = brands[b]; n = count[brand]
		printf "%s### " title "\n\n", (b > 1) ? "\n" : "", brand
		print header
		print "|---|---:|---:|---:|---:|---|---|---|---|"
		# stable insertion sort on the thickness
		for (i = 1; i <= n; i++) {
			for (j = i - 1; j > 0 && thick[brand, order[j]] > thick[brand, i]; j--) order[j+1] = order[j]
			order[j+1] = i
		}
		for (i = 1; i <= n; i++) {
			k = order[i]
			printf "%s %s | %s\n", head[brand, k], bearing[screw[brand, k]], link[brand, k]
		}
	}
}
