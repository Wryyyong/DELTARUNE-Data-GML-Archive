x += (sin(siner / sinx) * period);
y += (sin(siner / siny) * period);
siner += 1;
var fact = 0;

with (obj_mainchara) {
	if (battlemode)
		fact = 1;
}

factor = lerp(factor, fact, 0.25);
