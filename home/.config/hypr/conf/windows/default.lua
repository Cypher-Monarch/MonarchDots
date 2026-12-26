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
            active_border = { colors = { "rgba(ffb77bff)", "rgba(c4cb97ff)" }, angle = 45 },
            inactive_border = "rgba(312822ff)",
        },
        layout = "scrolling",
        resize_on_border = true,
    },
})

