-- -----------------------------------------------------
-- General window layout and colors
-- name: "Default"
-- -----------------------------------------------------


hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 5,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba({{colors.primary.dark.hex_stripped}}ff)", "rgba({{colors.tertiary.dark.hex_stripped}}ff)" }, angle = 45 },
            inactive_border = "rgba({{colors.surface_container_high.dark.hex_stripped}}ff)",
        },
        layout = "scrolling",
        resize_on_border = true,
    },
})

