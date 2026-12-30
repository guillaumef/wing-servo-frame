# Servo database -> markdown tables (used by 'make syncdoc')
BEGIN {
	split("no ears,2 horizontal,2 vertical,3 vertical", ears, ",")
	url = "https://github.com/guillaumef/wing-servo-frame/releases/latest/download/"
}
/Servo #[0-9]+,[0-9]+/ {
	name = $0
	sub(/.*Servo #[0-9]+,[0-9]+ *- */, "", name)
	sub(/ *\*\/.*/, "", name)
	next
}
name != "" && /\[/ {
	row = $0
	sub(/^[^[]*\[/, "", row)
	gsub(/[] ]/, "", row)
	split(row, v, ",")
	brand = name; sub(/ .*/, "", brand)
	model = name; sub(/^[^ ]* /, "", model)
	zip = name; sub(/ *[\/|(*].*/, "", zip); gsub(/ /, "-", zip); gsub(/\+/, "", zip)
	if (brand != last) {
		printf "\n#### %s servo frames\n\n", brand
		print "| Servo | Width x thickness x height (mm) | Mounting ears | Arm screw | STL |"
		print "|---|---|---|---|---|"
		last = brand
	}
	printf "| %s %s | %s x %s x %s | %s | M%s | [zip](%s%s.zip) |\n", brand, model, v[3]+0, v[4]+0, v[2]+0, ears[v[1]+1], v[14]+0, url, zip
	name = ""
}
