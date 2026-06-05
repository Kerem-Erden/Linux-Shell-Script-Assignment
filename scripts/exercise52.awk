BEGIN {
	printf "Exercise 52\n"
}
{
	ortalama = ( ($3 + $4 + $5) / 3 )
	if ( ortalama <= 100 || ortalama >= 90) {
	harf='A'
	}
	else if ( ortalama <=89 || ortamala >=80 ) {
	harf='B'
	}
	else if ( ortalama <=79 || ortamala >=70 ) {
        harf='C'
        }
	else if ( ortalama <=69 || ortamala >=60 ) {
        harf='D'
        }
	else {
	harf='F'
	}
	printf "%s %s %c average: %d\n", $1, $2,harf, ortalama
	genelOrt += ortalama 

	if ( NF > 0) {
		i++
	}
}
END {
	printf "\n"
	genelOrt = ( genelOrt / i )
	if ( genelOrt <= 100 || genelOrt >= 90) {
        harf='A'
        }
        else if ( genelOrt <=89 || genelOrt >=80 ) {
        harf='B'
        }
        else if ( genelOrt <=79 || genelOrt >=70 ) {
        harf='C'
        }
        else if ( genelOrt <=69 || genelOrt >=60 ) {
        harf='D'
        }
        else {
        harf='F'
        }
	printf "%c Avarage: %d\n", genelOrt
}
