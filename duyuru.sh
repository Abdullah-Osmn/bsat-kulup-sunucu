#!/bin/bash

# Duyuruları okuyup kulüp sayfasını oluşturur
KAYNAK="$HOME/kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"

SAYI=$(cat "$KAYNAK" | wc -l)
ZAMAN=$(date "+%d.%m.%Y %H:%M")

echo "<html><head>
<meta charset='utf-8'>
<meta name='viewport' content='width=device-width, initial-scale=1'>
<title>Kampüs Arena</title>
<style>
body {
    background: #16151d;
    color: #eeeeee;
    font-family: Arial, sans-serif;
    max-width: 750px;
    margin: 50px auto;
    padding: 20px;
}
h1 {
    color: #b49aff;
    margin-bottom: 8px;
}
h2 {
    margin-top: 35px;
    font-size: 21px;
}
p {
    color: #b5b3c2;
    font-size: 14px;
}
ul {
    padding: 0;
    list-style: none;
}
li {
    background: #24232e;
    padding: 18px;
    margin-bottom: 12px;
    border-left: 4px solid #9472e8;
    border-radius: 5px;
    line-height: 1.5;
}
footer {
    margin-top: 35px;
    color: #aaa7b8;
    font-size: 13px;
    text-align: center;
}
</style>
</head><body>" > "$SAYFA"

echo "<h1>Kampüs Arena</h1>" >> "$SAYFA"
echo "<p>E-Spor ve Oyun Geliştirme Topluluğu</p>" >> "$SAYFA"
echo "<h2>Bilişim Kulübü Duyuruları</h2>" >> "$SAYFA"
echo "<p>Son güncelleme: $ZAMAN · $SAYI duyuru</p><ul>" >> "$SAYFA"

while read -r SATIR; do
    echo "<li>$SATIR</li>" >> "$SAYFA"
done < "$KAYNAK"

echo "</ul>" >> "$SAYFA"
echo "<footer>Sakarya Üniversitesi | Kampüs Arena</footer>" >> "$SAYFA"
echo "</body></html>" >> "$SAYFA"
