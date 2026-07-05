# formatter.awk - Output formatting utilities
function fmt_ms(v) { return sprintf("%.2f ms", v) }
function fmt_pct(v) { return sprintf("%.1f%%", v) }
function classify(v) { if(v<100)return"fast"; if(v<300)return"normal"; return"slow" }
BEGIN { FS="," }
