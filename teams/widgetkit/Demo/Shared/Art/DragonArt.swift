/// The dragon, taken from Dungeons & Deadlines.
enum DragonArt {
    /// Painted on first use (static lets are lazy and thread-safe).
    static let dragon = paintDragon()

    /// Angry eyes: white, a glowing iris, a slanted brow.
    private static func angryEyes(_ p: inout PixelPainter, x: Int, y: Int, size: Int = 4) {
        let white = p.flat(Palette.white), eye = p.eye(), ink = p.flat(Palette.black)
        p.rect(x, y, x + size, y + size - 1, white, mirror: true)
        p.rect(x + size / 2, y + 1, x + size - 1, y + size - 1, eye, mirror: true)
        for i in 0...size { p.pixel(x - 1 + i, y - 2 - (size - i) / 2, ink, mirror: true) }
    }

    private static func fangs(_ p: inout PixelPainter, from x0: Int, to x1: Int, y: Int, every: Int = 3) {
        let tooth = p.flat(0xFFFBEA)
        var x = x0
        while x <= x1 {
            p.pixel(x, y, tooth)
            p.pixel(x, y + 1, tooth)
            x += every
        }
    }

    private static func paintDragon() -> PixelArt {
        var p = PixelPainter()
        _ = p.eye() // registers the glowing eye color
        let wing = p.material(Palette.ember), body = p.material(Palette.moss)
        let belly = p.material(Palette.bone), horn = p.material(Palette.gold)
        p.polygon([(4, 12), (20, 26), (16, 44), (8, 40), (2, 30)], wing, mirror: true)
        p.ellipse(32, 54, 15, 10, body)
        p.ellipse(32, 56, 8, 7, belly)
        p.ellipse(32, 28, 17, 15, body)
        p.polygon([(18, 18), (14, 2), (24, 14)], horn, mirror: true)
        p.ellipse(32, 38, 12, 7, belly)
        let mouth = p.flat(Palette.mouth)
        p.rect(24, 39, 39, 41, mouth)
        fangs(&p, from: 25, to: 38, y: 39)
        angryEyes(&p, x: 21, y: 25)
        let nostril = p.flat(Palette.black)
        p.pixel(29, 34, nostril, mirror: true)
        return p.render()
    }
}
