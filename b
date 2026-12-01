general {
    output_format = "i3bar"
    colors = true
    color_good = "#9ece6a"
    color_degraded = "#e0af68"
    color_bad = "#f7768e"
    interval = 5
}

order += "wireless wlan0"
order += "ethernet em0"
order += "battery 0"
order += "cpu_temperature 0"
order += "memory"
order += "volume master"
order += "tztime local"

wireless wlan0 {
    format_up = " %essid (%quality)"
    format_down = "   down"
}

ethernet em0 {
    format_up = "   %ip"
    format_down = ""
}

battery 0 {
    format = "%status %percentage %remaining"
    format_down = "No battery"
    status_chr = "  "
    status_bat = "  "
    status_unk = "  "
    status_full = "  "
    path = "/dev/acpi"
    low_threshold = 15
    threshold_type = "percentage"
}

cpu_temperature 0 {
    format = " %degrees°C"
}

memory {
    format = " %used / %total"
    threshold_degraded = "10%"
    format_degraded = "MEMORY: %free"
}

volume master {
    format = " %volume"
    format_muted = "   muted"
    device = "default"
    mixer = "vol"
}

tztime local {
    format = "   %Y-%m-%d %H:%M"
}
