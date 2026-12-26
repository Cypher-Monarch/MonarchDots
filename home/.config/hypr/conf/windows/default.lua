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
            active_border = { colors = { "rgba(ffb4abff)", "rgba(e0c38cff)" }, angle = 45 },
            inactive_border = "rgba(322826ff)",
        },
        layout = "scrolling",
        resize_on_border = true,
    },
})

