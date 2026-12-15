# Read-only layout validation. Does not write GPT, partitions or boot environment.
cs07_12m_validate_ranges() {
	local value
	[ "$#" -eq 4 ] || return 1
	for value in "$@"; do
		case "$value" in ''|*[!0-9]*) return 1 ;; esac
	done
	[ "$2" -ge 24576 ] && [ "$4" -gt 0 ] || return 1
	[ "$(($1 + $2))" -le "$3" ] || [ "$(($3 + $4))" -le "$1" ]
}

cs07_12m_check_layout() {
	local cfg slot klabel rlabel kdev rdev ks kn rs rn
	cfg="$(find_mmc_part '0:BOOTCONFIG')"
	[ -b "$cfg" ] || { echo '12MiB layout: missing BOOTCONFIG partition' >&2; return 1; }
	slot="$(dd if="$cfg" bs=1 skip=148 count=1 2>/dev/null | hexdump -v -e '1/1 "%u"')"
	case "$slot" in
		0) klabel='0:HLOS'; rlabel='rootfs' ;;
		1) klabel='0:HLOS_1'; rlabel='rootfs_1' ;;
		*) echo '12MiB layout: invalid active slot' >&2; return 1 ;;
	esac
	kdev="$(find_mmc_part "$klabel")"; rdev="$(find_mmc_part "$rlabel")"
	[ -b "$kdev" ] && [ -b "$rdev" ] || { echo '12MiB layout: missing active kernel/rootfs partition' >&2; return 1; }
	ks="$(cat "/sys/class/block/${kdev##*/}/start")"; kn="$(cat "/sys/class/block/${kdev##*/}/size")"
	rs="$(cat "/sys/class/block/${rdev##*/}/start")"; rn="$(cat "/sys/class/block/${rdev##*/}/size")"
	cs07_12m_validate_ranges "$ks" "$kn" "$rs" "$rn" || {
		echo '12MiB layout required: active HLOS must already be >=12582912 bytes and must not overlap rootfs. Refusing; no repartitioning is performed.' >&2
		return 1
	}
}
