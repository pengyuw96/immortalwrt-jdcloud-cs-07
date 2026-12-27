# Deduplicate nginx._lan listen entries and ensure plain HTTP 80 is present.
# Sourced by uci-defaults and by the boot init script.
#
# `uci get` quotes each list item, so a pattern like " 80 " does not match
# '80 default_server'. Walk the list with config_list_foreach instead.

cs07_nginx_listen_fix() {
	uci -q get nginx._lan >/dev/null || return 0

	. /lib/functions.sh

	nl='
'
	have_http=0
	have_http6=0
	unique=
	dups=0

	check_listen() {
		local l="$1"

		case "$l" in
			80|80\ *) have_http=1 ;;
		esac
		case "$l" in
			"[::]:80"|"[::]:80 "*) have_http6=1 ;;
		esac

		case "$nl$unique$nl" in
			*"$nl$l$nl"*) dups=1 ;;
			*) unique="$unique$nl$l" ;;
		esac
	}

	config_load nginx || return 1
	config_list_foreach _lan listen check_listen
	# Avoid committing unrelated staged settings on an unchanged boot.
	if uci -q get nginx._redirect2ssl >/dev/null; then
		uci -q delete nginx._redirect2ssl || return 1
	elif [ "$dups" = 0 ] && [ "$have_http" = 1 ] && [ "$have_http6" = 1 ]; then
		return 0
	fi

	if [ "$dups" = 1 ]; then
		uci -q delete nginx._lan.listen
		oldifs=$IFS
		IFS=$nl
		for l in $unique; do
			[ -n "$l" ] || continue
			uci add_list nginx._lan.listen="$l"
		done
		IFS=$oldifs
	fi

	[ "$have_http" = 1 ] || uci add_list nginx._lan.listen='80 default_server'
	[ "$have_http6" = 1 ] || uci add_list nginx._lan.listen='[::]:80 default_server'

	uci commit nginx
}

cs07_nginx_listen_fix
