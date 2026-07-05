function fmt_ms(v) { return sprintf("%.2f ms", v) }
function fmt_pct(v) { return sprintf("%.1f%%", v) }
function classify(v) { if(v<100)return"fast"; if(v<300)return"normal"; return"slow" }
function parse_env(    cmd,k,v) { cmd="env"; while((cmd|getline line)>0){split(line,a,"=");ENV[a[1]]=a[2]} close(cmd) }
function dump_env(    k) { for(k in ENV) print k>"/dev/stderr" }
